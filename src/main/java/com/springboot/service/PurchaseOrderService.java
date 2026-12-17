package com.springboot.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.springboot.dto.PurchaseOrderForm;
import com.springboot.model.CycleRegister;
import com.springboot.model.PurchaseOrder;
import com.springboot.repository.CycleRegisterRepository;
import com.springboot.repository.PurchaseOrderRepository;

@Service
public class PurchaseOrderService {

    private final PurchaseOrderRepository
            purchaseOrderRepository;

    private final CycleRegisterRepository
            cycleRegisterRepository;


    public PurchaseOrderService(
            PurchaseOrderRepository purchaseOrderRepository,
            CycleRegisterRepository cycleRegisterRepository) {

        this.purchaseOrderRepository =
                purchaseOrderRepository;

        this.cycleRegisterRepository =
                cycleRegisterRepository;
    }


    /* =====================================================
       CHECK ว่าสามารถบันทึกรับซื้อได้หรือยัง
    ===================================================== */

    public boolean canAddPurchase(
            CycleRegister register) {

        if (register == null
                || register.getCycle() == null) {

            return false;
        }


        if (!"APPROVED".equalsIgnoreCase(
                register.getRegStatus())) {

            return false;
        }


        if (!"PROGRESS".equalsIgnoreCase(
                register.getCycle()
                        .getStatus())) {

            return false;
        }


        if (register.getScheduledHarvestDate()
                == null) {

            return false;
        }


        LocalDate today =
                LocalDate.now();


        /*
         * ต้องถึงวันเก็บเกี่ยวก่อน
         */

        if (today.isBefore(
                register
                    .getScheduledHarvestDate())) {

            return false;
        }


        return true;
    }


    /* =====================================================
       CREATE PURCHASE
    ===================================================== */

    @Transactional
    public PurchaseOrder createPurchase(
            PurchaseOrderForm form) {


        CycleRegister register =
                cycleRegisterRepository
                    .findById(
                        form.getRegisterId()
                    )
                    .orElseThrow(() ->
                        new IllegalArgumentException(
                            "ไม่พบข้อมูลการลงทะเบียน"
                        )
                    );


        /*
         * ตรวจสถานะ
         */

        if (!canAddPurchase(register)) {

            throw new IllegalArgumentException(
                "ยังไม่สามารถบันทึกการรับซื้อผลผลิตได้"
            );
        }


        /*
         * วันที่
         */

        if (form.getPurchaseDate()
                == null) {

            throw new IllegalArgumentException(
                "กรุณาระบุวันที่รับซื้อ"
            );
        }


        /*
         * ห้ามก่อนวันเก็บเกี่ยว
         */

        if (form.getPurchaseDate()
                .isBefore(
                    register
                        .getScheduledHarvestDate()
                )) {

            throw new IllegalArgumentException(
                "วันที่รับซื้อต้องไม่ก่อนวันเก็บเกี่ยวที่กำหนด"
            );
        }


        /*
         * ห้ามอนาคต
         */

        if (form.getPurchaseDate()
                .isAfter(LocalDate.now())) {

            throw new IllegalArgumentException(
                "วันที่รับซื้อไม่สามารถเป็นวันที่ในอนาคตได้"
            );
        }


        /*
         * จำนวน
         */

        if (form.getQuantity() == null
                ||
                form.getQuantity()
                    .compareTo(
                        BigDecimal.ZERO
                    ) <= 0) {

            throw new IllegalArgumentException(
                "ปริมาณผลผลิตต้องมากกว่า 0 กิโลกรัม"
            );
        }
        
        BigDecimal wasteQuantity =
                form.getWasteQuantity() == null
                    ? BigDecimal.ZERO
                    : form.getWasteQuantity();


        if (wasteQuantity.compareTo(
                BigDecimal.ZERO) < 0) {

            throw new IllegalArgumentException(
                "ปริมาณของเสียต้องไม่ติดลบ"
            );
        }


        if (wasteQuantity.compareTo(
                form.getQuantity()) > 0) {

            throw new IllegalArgumentException(
                "ปริมาณของเสียต้องไม่มากกว่าปริมาณผลผลิตทั้งหมด"
            );
        }
        
        
        BigDecimal netQuantity =
                form.getQuantity()
                    .subtract(
                        wasteQuantity
                    )
                    .setScale(
                        2,
                        RoundingMode.HALF_UP
                    );


        if (netQuantity.compareTo(
                BigDecimal.ZERO) <= 0) {

            throw new IllegalArgumentException(
                "ปริมาณสุทธิที่รับซื้อต้องมากกว่า 0 กิโลกรัม"
            );
        }

        BigDecimal purchasePrice =
                register
                    .getCycle()
                    .getPurchasePrice();


        if (purchasePrice == null
                ||
                purchasePrice.compareTo(
                    BigDecimal.ZERO
                ) <= 0) {

            throw new IllegalArgumentException(
                "รอบเพาะปลูกยังไม่มีราคารับซื้อ"
            );
        }


        /*
         * total
         */

        BigDecimal totalPrice =
                netQuantity
                    .multiply(
                        purchasePrice
                    )
                    .setScale(
                        2,
                        RoundingMode.HALF_UP
                    );


        /*
         * CREATE
         */

        PurchaseOrder purchase =
                new PurchaseOrder();
        
        purchase.setCycle(
                register
        );

        
        purchase.setPurchaseDate(
                form.getPurchaseDate()
        );
        
        purchase.setQuantity(
                form.getQuantity()
                    .setScale(
                        2,
                        RoundingMode.HALF_UP
                    )
        );

        purchase.setWasteQuantity(
                wasteQuantity
                    .setScale(
                        2,
                        RoundingMode.HALF_UP
                    )
        );

        purchase.setNetQuantity(
                netQuantity
        );

        purchase.setTotalPrice(
                totalPrice
        );


        return purchaseOrderRepository
                .save(purchase);
    }


    /* =====================================================
       LIST
    ===================================================== */

    public List<PurchaseOrder>
            getPurchasesByRegisterId(
                    int registerId) {

        return purchaseOrderRepository
                .findByCycle_RegisterIdOrderByPurchaseDateDesc(
                        registerId
                );
    }


    /* =====================================================
       TOTAL QUANTITY
    ===================================================== */

    public BigDecimal calculateTotalQuantity(
            List<PurchaseOrder> purchases) {

        if (purchases == null) {
            return BigDecimal.ZERO;
        }

        return purchases
                .stream()
                .map(
                    PurchaseOrder::getQuantity
                )
                .filter(
                    value -> value != null
                )
                .reduce(
                    BigDecimal.ZERO,
                    BigDecimal::add
                );
    }


    /* =====================================================
       TOTAL REVENUE
    ===================================================== */

    public BigDecimal calculateTotalRevenue(
            List<PurchaseOrder> purchases) {

        if (purchases == null
                || purchases.isEmpty()) {

            return BigDecimal.ZERO;
        }


        return purchases
                .stream()
                .map(
                    PurchaseOrder::getTotalPrice
                )
                .filter(
                    value -> value != null
                )
                .reduce(
                    BigDecimal.ZERO,
                    BigDecimal::add
                );
    }
    
    public BigDecimal calculateTotalNetQuantity(
            List<PurchaseOrder> purchases) {

        if (purchases == null
                || purchases.isEmpty()) {

            return BigDecimal.ZERO;
        }


        return purchases
                .stream()
                .map(
                    PurchaseOrder::getNetQuantity
                )
                .filter(
                    value -> value != null
                )
                .reduce(
                    BigDecimal.ZERO,
                    BigDecimal::add
                );
    }
    
    @Transactional(readOnly = true)
    public List<PurchaseOrder> findByRegisterId(int registerId) {

        return purchaseOrderRepository
                .findByCycleRegisterIdOrderByPurchaseDateAsc(
                        registerId
                );
    }
}