package com.springboot.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Objects;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.springboot.dto.FarmerCycleHistoryDetailDTO;
import com.springboot.model.CycleRegister;
import com.springboot.model.ItemRequisition;
import com.springboot.model.ItemRequisitionDetail;
import com.springboot.model.PurchaseOrder;
import com.springboot.repository.ItemRequisitionRepository;
import com.springboot.repository.PurchaseOrderRepository;

@Service
public class FarmerCycleHistoryDetailService {

    private final PurchaseOrderRepository purchaseOrderRepository;
    private final ItemRequisitionRepository itemRequisitionRepository;

    public FarmerCycleHistoryDetailService(
            PurchaseOrderRepository purchaseOrderRepository,
            ItemRequisitionRepository itemRequisitionRepository) {

        this.purchaseOrderRepository =
                purchaseOrderRepository;

        this.itemRequisitionRepository =
                itemRequisitionRepository;
    }

    @Transactional(readOnly = true)
    public FarmerCycleHistoryDetailDTO buildDetail(
            CycleRegister register) {

        FarmerCycleHistoryDetailDTO dto =
                new FarmerCycleHistoryDetailDTO();

        dto.setRegister(register);


        /*
         * =====================================================
         * PURCHASES
         * =====================================================
         */

        List<PurchaseOrder> purchases =
                purchaseOrderRepository
                    .findByCycleRegisterIdOrderByPurchaseDateAsc(
                        register.getRegisterId()
                    );

        dto.setPurchases(purchases);


        /*
         * =====================================================
         * TOTAL GROSS QUANTITY
         * ผลผลิตทั้งหมดที่นำมาส่ง
         * =====================================================
         */

        BigDecimal totalGrossQuantity =
                purchases.stream()
                    .map(PurchaseOrder::getQuantity)
                    .filter(Objects::nonNull)
                    .reduce(
                        BigDecimal.ZERO,
                        BigDecimal::add
                    );


        /*
         * =====================================================
         * TOTAL WASTE
         * ของเสีย / คัดทิ้ง
         * =====================================================
         */

        BigDecimal totalWasteQuantity =
                purchases.stream()
                    .map(PurchaseOrder::getWasteQuantity)
                    .filter(Objects::nonNull)
                    .reduce(
                        BigDecimal.ZERO,
                        BigDecimal::add
                    );


        /*
         * =====================================================
         * TOTAL NET
         * ปริมาณที่รับซื้อจริง
         * =====================================================
         */

        BigDecimal totalNetQuantity =
                purchases.stream()
                    .map(PurchaseOrder::getNetQuantity)
                    .filter(Objects::nonNull)
                    .reduce(
                        BigDecimal.ZERO,
                        BigDecimal::add
                    );


        /*
         * =====================================================
         * TOTAL REVENUE
         * =====================================================
         */

        BigDecimal totalRevenue =
                purchases.stream()
                    .map(PurchaseOrder::getTotalPrice)
                    .filter(Objects::nonNull)
                    .reduce(
                        BigDecimal.ZERO,
                        BigDecimal::add
                    );


        dto.setTotalGrossQuantity(
            totalGrossQuantity
        );

        dto.setTotalWasteQuantity(
            totalWasteQuantity
        );

        dto.setTotalNetQuantity(
            totalNetQuantity
        );

        /*
         * totalQuantity เดิม
         * ให้หมายถึงผลผลิตที่ขายจริงหลังหักของเสีย
         */
        dto.setTotalQuantity(
            totalNetQuantity
        );

        dto.setTotalRevenue(
            totalRevenue
        );


        /*
         * =====================================================
         * REQUISITIONS / COST
         * =====================================================
         */

        List<ItemRequisition> requisitions =
        		itemRequisitionRepository
                    .findApprovedWithDetailsByRegisterId(
                        register.getRegisterId()
                    );

        dto.setRequisitions(
            requisitions
        );


        BigDecimal totalCost =
                BigDecimal.ZERO;


        for (ItemRequisition requisition
                : requisitions) {

            if (requisition.getDetails() == null) {
                continue;
            }


            for (ItemRequisitionDetail detail
                    : requisition.getDetails()) {

                BigDecimal unitPrice =
                        detail.getUnitPrice() == null
                            ? BigDecimal.ZERO
                            : detail.getUnitPrice();


                BigDecimal detailCost =
                        unitPrice.multiply(
                            BigDecimal.valueOf(
                                detail.getQty()
                            )
                        );


                totalCost =
                        totalCost.add(
                            detailCost
                        );
            }
        }


        dto.setTotalCost(
            totalCost
        );


        /*
         * =====================================================
         * NET INCOME
         * =====================================================
         */

        dto.setNetIncome(
            totalRevenue.subtract(
                totalCost
            )
        );


        return dto;
    }
}