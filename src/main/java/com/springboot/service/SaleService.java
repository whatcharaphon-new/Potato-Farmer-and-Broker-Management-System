
package com.springboot.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.springboot.dto.SaleForm;
import com.springboot.model.CropCycle;
import com.springboot.model.CycleRegister;
import com.springboot.model.PurchaseOrder;
import com.springboot.model.Sale;
import com.springboot.repository.CropCycleRepository;
import com.springboot.repository.SaleRepository;

@Service
public class SaleService {

    private final SaleRepository saleRepository;
    private final CropCycleRepository cropCycleRepository;
    private final CycleRegisterService cycleRegisterService;
    private final PurchaseOrderService purchaseOrderService;

    public SaleService(
            SaleRepository saleRepository,
            CropCycleRepository cropCycleRepository,
            CycleRegisterService cycleRegisterService,
            PurchaseOrderService purchaseOrderService) {

        this.saleRepository = saleRepository;
        this.cropCycleRepository = cropCycleRepository;
        this.cycleRegisterService = cycleRegisterService;
        this.purchaseOrderService = purchaseOrderService;
    }


    @Transactional(readOnly = true)
    public Optional<Sale> findByCycleId(int cycleId) {

        return saleRepository
                .findFirstByCycleCyleIdOrderBySaleDateDescSaleIdDesc(
                        cycleId
                );
    }


    @Transactional(readOnly = true)
    public List<Sale> findAllByCycleId(int cycleId) {

        return saleRepository
                .findAllByCycleCyleIdOrderBySaleDateDescSaleIdDesc(
                        cycleId
                );
    }

 
    @Transactional(readOnly = true)
    public BigDecimal getTotalSoldQuantity(int cycleId) {

        return findAllByCycleId(cycleId)
                .stream()
                .map(Sale::getQty)
                .filter(qty -> qty != null)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }


    @Transactional(readOnly = true)
    public BigDecimal getTotalSaleRevenue(int cycleId) {

        return findAllByCycleId(cycleId)
                .stream()
                .map(Sale::getRevenue)
                .filter(revenue -> revenue != null)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }


    @Transactional
    public Sale createSale(SaleForm form) {

        if (form == null || form.getCycleId() <= 0) {
            throw new IllegalArgumentException(
                    "กรุณาระบุรอบเพาะปลูกที่ต้องการขาย"
            );
        }


        CropCycle cycle = cropCycleRepository
                .findForSaleUpdate(form.getCycleId())
                .orElseThrow(() ->
                        new IllegalArgumentException(
                                "ไม่พบข้อมูลรอบเพาะปลูก"
                        )
                );

        if (!"CLOSE".equalsIgnoreCase(cycle.getStatus())) {

            throw new IllegalArgumentException(
                    "ต้องปิดรอบเพาะปลูกก่อนจึงจะสามารถขายผลผลิตได้"
            );
        }



        if (form.getQty() == null
                || form.getQty().compareTo(BigDecimal.ZERO) <= 0) {

            throw new IllegalArgumentException(
                    "กรุณาระบุจำนวนผลผลิตที่ต้องการขายมากกว่า 0 กิโลกรัม"
            );
        }

        BigDecimal saleQty;

        try {

            saleQty = form.getQty().setScale(
                    2,
                    RoundingMode.UNNECESSARY
            );

        } catch (ArithmeticException e) {

            throw new IllegalArgumentException(
                    "จำนวนผลผลิตต้องมีทศนิยมไม่เกิน 2 ตำแหน่ง"
            );
        }


        if (form.getSalePrice() == null
                || form.getSalePrice().compareTo(BigDecimal.ZERO) <= 0) {

            throw new IllegalArgumentException(
                    "ราคาขายต้องมากกว่า 0 บาท"
            );
        }

        BigDecimal salePrice = form.getSalePrice()
                .setScale(2, RoundingMode.HALF_UP);

        if (cycle.getPurchasePrice() != null
                && salePrice.compareTo(cycle.getPurchasePrice()) < 0) {

            throw new IllegalArgumentException(
                    "ราคาขายต้องไม่ต่ำกว่าราคารับซื้อประกัน"
            );
        }


        LocalDate saleDate = form.getSaleDate() == null
                ? LocalDate.now()
                : form.getSaleDate();

        if (saleDate.isAfter(LocalDate.now())) {

            throw new IllegalArgumentException(
                    "วันที่ขายต้องไม่เกินวันที่ปัจจุบัน"
            );
        }


        List<CycleRegister> registers =
                cycleRegisterService.findByCycleIdAndStatus(
                        cycle.getCyleId(),
                        "APPROVED"
                );

        if (registers == null || registers.isEmpty()) {

            throw new IllegalArgumentException(
                    "ไม่มีเกษตรกรที่ได้รับอนุมัติในรอบนี้"
            );
        }

        BigDecimal totalNetQuantity = BigDecimal.ZERO;

        int farmerWithPurchase = 0;

        for (CycleRegister register : registers) {

            List<PurchaseOrder> purchases =
                    purchaseOrderService.findByRegisterId(
                            register.getRegisterId()
                    );

            if (purchases == null || purchases.isEmpty()) {
                continue;
            }

            farmerWithPurchase++;

            for (PurchaseOrder purchase : purchases) {

                if (purchase == null
                        || purchase.getNetQuantity() == null) {
                    continue;
                }

                totalNetQuantity = totalNetQuantity.add(
                        purchase.getNetQuantity()
                );
            }
        }

        if (farmerWithPurchase < registers.size()) {

            throw new IllegalArgumentException(
                    "ยังมีเกษตรกรบางรายที่ไม่มีข้อมูลรับซื้อผลผลิต "
                    + "กรุณาบันทึกข้อมูลให้ครบก่อนขาย"
            );
        }

        if (totalNetQuantity.compareTo(BigDecimal.ZERO) <= 0) {

            throw new IllegalArgumentException(
                    "ไม่พบผลผลิตสุทธิสำหรับขาย"
            );
        }



        List<Sale> previousSales =
                saleRepository
                    .findAllByCycleCyleIdOrderBySaleDateDescSaleIdDesc(
                            cycle.getCyleId()
                    );

        BigDecimal totalSoldQuantity = BigDecimal.ZERO;

        for (Sale previousSale : previousSales) {

            if (previousSale.getQty() != null) {

                totalSoldQuantity = totalSoldQuantity.add(
                        previousSale.getQty()
                );
            }
        }



        BigDecimal remainingQuantity =
                totalNetQuantity.subtract(totalSoldQuantity);

        if (remainingQuantity.compareTo(BigDecimal.ZERO) <= 0) {

            throw new IllegalArgumentException(
                    "ผลผลิตสุทธิของรอบนี้ถูกขายครบแล้ว "
                    + "ไม่สามารถบันทึกการขายเพิ่มเติมได้"
            );
        }



        if (saleQty.compareTo(remainingQuantity) > 0) {

            throw new IllegalArgumentException(
                    "จำนวนที่ต้องการขายเกินผลผลิตคงเหลือ "
                    + "ปัจจุบันเหลือ "
                    + remainingQuantity.stripTrailingZeros()
                            .toPlainString()
                    + " กิโลกรัม"
            );
        }



        BigDecimal revenue = saleQty
                .multiply(salePrice)
                .setScale(2, RoundingMode.HALF_UP);


        Sale sale = new Sale();

        sale.setCycle(cycle);

        sale.setSaleDate(saleDate);

        sale.setQty(saleQty);

        sale.setSalePrice(salePrice);

        sale.setRevenue(revenue);

        return saleRepository.save(sale);
    }
}
