package com.springboot.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.springboot.dto.BrokerCyclePerformanceDTO;
import com.springboot.dto.BrokerInputAllocationSummaryDTO;
import com.springboot.dto.FarmerCycleHistoryDetailDTO;
import com.springboot.model.CropCycle;
import com.springboot.model.CycleRegister;
import com.springboot.model.Item;
import com.springboot.model.ItemRequisition;
import com.springboot.model.ItemRequisitionDetail;


@Service
public class BrokerPerformanceDashboardService {


    /*
     * =========================================================
     * CONSTANT
     * =========================================================
     */

    private static final String APPROVED =
            "APPROVED";


    private static final String ITEM_TYPE_SEED =
            "SEED";


    private static final String ITEM_TYPE_FERTILIZER =
            "FERTILIZER";


    private static final String ITEM_TYPE_CHEMICAL =
            "CHEMICAL";


    private static final String REQUISITION_INITIAL_ALLOCATION =
            "INITIAL_ALLOCATION";



    /*
     * =========================================================
     * SERVICES
     * =========================================================
     */

    private final CropCycleService cropCycleService;


    private final CycleRegisterService
            cycleRegisterService;


    private final FarmerCycleHistoryDetailService
            farmerCycleHistoryDetailService;



    /*
     * =========================================================
     * CONSTRUCTOR
     * =========================================================
     */

    public BrokerPerformanceDashboardService(

            CropCycleService cropCycleService,

            CycleRegisterService cycleRegisterService,

            FarmerCycleHistoryDetailService
                    farmerCycleHistoryDetailService) {


        this.cropCycleService =
                cropCycleService;


        this.cycleRegisterService =
                cycleRegisterService;


        this.farmerCycleHistoryDetailService =
                farmerCycleHistoryDetailService;
    }



    /*
     * =========================================================
     * BUILD DASHBOARD ALL CYCLES
     * =========================================================
     */

    @Transactional(readOnly = true)
    public List<BrokerCyclePerformanceDTO>
            buildDashboard() {


        List<CropCycle> cycles =
                cropCycleService
                        .findAllOrderByDate();


        List<BrokerCyclePerformanceDTO> result =
                new ArrayList<>();


        if (cycles == null
                || cycles.isEmpty()) {

            return result;
        }


        for (CropCycle cycle : cycles) {


            if (cycle == null) {
                continue;
            }


            BrokerCyclePerformanceDTO dto =
                    buildCyclePerformance(
                            cycle
                    );


            result.add(
                    dto
            );
        }


        return result;
    }



    /*
     * =========================================================
     * GET ONE CYCLE PERFORMANCE
     *
     * ใช้ในหน้า broker_cycle_detail
     * =========================================================
     */

    @Transactional(readOnly = true)
    public BrokerCyclePerformanceDTO
            getCyclePerformance(
                    CropCycle cycle) {


        if (cycle == null) {

            throw new IllegalArgumentException(
                    "ไม่พบข้อมูลรอบเพาะปลูก"
            );
        }


        return buildCyclePerformance(
                cycle
        );
    }



    /*
     * =========================================================
     * BUILD ONE CYCLE PERFORMANCE
     * =========================================================
     */

    private BrokerCyclePerformanceDTO
            buildCyclePerformance(
                    CropCycle cycle) {


        /*
         * =====================================================
         * DTO
         * =====================================================
         */

        BrokerCyclePerformanceDTO dto =
                new BrokerCyclePerformanceDTO();


        dto.setCycle(
                cycle
        );


        /*
         * =====================================================
         * APPROVED FARMERS
         * =====================================================
         */

        List<CycleRegister> registers =
                cycleRegisterService
                        .findByCycleIdAndStatus(
                                cycle.getCyleId(),
                                APPROVED
                        );


        if (registers == null) {

            registers =
                    new ArrayList<>();
        }


        dto.setApprovedFarmerCount(
                registers.size()
        );


        /*
         * =====================================================
         * PERFORMANCE VARIABLES
         * =====================================================
         */

        int performanceFarmerCount =
                0;


        int purchaseCount =
                0;


        BigDecimal totalGrossQuantity =
                BigDecimal.ZERO;


        BigDecimal totalWasteQuantity =
                BigDecimal.ZERO;


        BigDecimal totalNetQuantity =
                BigDecimal.ZERO;


        BigDecimal totalRevenue =
                BigDecimal.ZERO;


        BigDecimal totalCost =
                BigDecimal.ZERO;



        /*
         * =====================================================
         * INPUT ALLOCATION VARIABLES
         * =====================================================
         */

        Map<String, BrokerInputAllocationSummaryDTO>
                inputSummaryMap =
                        new LinkedHashMap<>();


        BigDecimal totalSeedCost =
                BigDecimal.ZERO;


        BigDecimal totalFertilizerCost =
                BigDecimal.ZERO;


        BigDecimal totalInputAllocationCost =
                BigDecimal.ZERO;


        /*
         * ใบเบิกเพิ่มเติมที่ APPROVED
         *
         * เช่น
         * - ยา
         * - สารเคมี
         */
        BigDecimal totalAdditionalRequisitionCost =
                BigDecimal.ZERO;



        /*
         * =====================================================
         * LOOP FARMERS
         * =====================================================
         */

        for (CycleRegister register : registers) {


            if (register == null) {
                continue;
            }


            /*
             * =================================================
             * GET FARMER DETAIL
             * =================================================
             */

            FarmerCycleHistoryDetailDTO detail =
                    farmerCycleHistoryDetailService
                            .buildDetail(
                                    register
                            );


            if (detail == null) {
                continue;
            }


            /*
             * =================================================
             * FARMER TOTAL COST
             *
             * ต้นทุนรวมในมุมเกษตรกร
             * =================================================
             */

            totalCost =
                    totalCost.add(
                            safe(
                                    detail.getTotalCost()
                            )
                    );



            /*
             * =================================================
             * INPUT ALLOCATION + ADDITIONAL REQUISITION
             *
             * ต้องคำนวณก่อน Purchase
             *
             * เพราะแม้เกษตรกรยังไม่มีการขายผลผลิต
             * ต้นทุนปัจจัยที่แจกไปแล้วก็ต้องแสดง
             * =================================================
             */

            if (detail.getRequisitions() != null
                    && !detail.getRequisitions()
                            .isEmpty()) {


                for (ItemRequisition requisition
                        : detail.getRequisitions()) {


                    if (requisition == null) {
                        continue;
                    }


                    /*
                     * -----------------------------------------
                     * เอาเฉพาะใบที่ APPROVED
                     * -----------------------------------------
                     */

                    if (requisition.getStatus() == null
                            || !APPROVED.equalsIgnoreCase(
                                    requisition.getStatus()
                            )) {

                        continue;
                    }


                    /*
                     * -----------------------------------------
                     * DETAILS
                     * -----------------------------------------
                     */

                    if (requisition.getDetails() == null
                            || requisition.getDetails()
                                    .isEmpty()) {

                        continue;
                    }


                    /*
                     * =================================================
                     * แยกประเภทใบเบิก
                     *
                     * INITIAL_ALLOCATION
                     * = หัวพันธุ์ / ปุ๋ย ที่จัดสรรเริ่มต้น
                     *
                     * อื่น ๆ
                     * = ใบเบิกเพิ่มเติมของเกษตรกร
                     * =================================================
                     */

                    boolean isInitialAllocation =
                            requisition.getRequisitionType() != null
                            &&
                            REQUISITION_INITIAL_ALLOCATION
                                    .equalsIgnoreCase(
                                            String.valueOf(
                                                    requisition
                                                        .getRequisitionType()
                                            )
                                    );


                    /*
                     * =================================================
                     * LOOP REQUISITION DETAILS
                     * =================================================
                     */

                    for (ItemRequisitionDetail requisitionDetail
                            : requisition.getDetails()) {


                        if (requisitionDetail == null) {
                            continue;
                        }


                        /*
                         * -----------------------------------------
                         * ITEM
                         * -----------------------------------------
                         */

                        Item item =
                                requisitionDetail
                                        .getItem();


                        if (item == null) {
                            continue;
                        }


                        /*
                         * -----------------------------------------
                         * ITEM TYPE
                         * -----------------------------------------
                         */

                        String itemType =
                                item.getItemType();


                        if (itemType == null
                                || itemType.trim()
                                        .isEmpty()) {

                            continue;
                        }


                        itemType =
                                itemType.trim();


                        /*
                         * -----------------------------------------
                         * ITEM NAME
                         * -----------------------------------------
                         */

                        String itemName =
                                item.getItemName();


                        if (itemName == null
                                || itemName.trim()
                                        .isEmpty()) {

                            continue;
                        }


                        itemName =
                                itemName.trim();



                        /*
                         * =================================================
                         * ITEM TYPE CHECK
                         * =================================================
                         */

                        boolean isSeed =
                                ITEM_TYPE_SEED
                                        .equalsIgnoreCase(
                                                itemType
                                        );


                        boolean isFertilizer =
                                ITEM_TYPE_FERTILIZER
                                        .equalsIgnoreCase(
                                                itemType
                                        );


                        boolean isChemical =
                                ITEM_TYPE_CHEMICAL
                                        .equalsIgnoreCase(
                                                itemType
                                        );



                        /*
                         * =================================================
                         * INITIAL ALLOCATION
                         *
                         * ให้รับเฉพาะ
                         *
                         * - SEED
                         * - FERTILIZER
                         * =================================================
                         */

                        if (isInitialAllocation) {


                            if (!isSeed
                                    && !isFertilizer) {

                                continue;
                            }

                        }


                        /*
                         * =================================================
                         * ADDITIONAL REQUISITION
                         *
                         * ใบเบิกเพิ่มเติม
                         *
                         * ให้รับเฉพาะ CHEMICAL
                         * =================================================
                         */

                        else {


                            if (!isChemical) {
                                continue;
                            }

                        }



                        /*
                         * =================================================
                         * KEY
                         *
                         * itemType + itemName
                         *
                         * ตัวอย่าง
                         *
                         * SEED|หัวพันธุ์แอตแลนติก
                         * FERTILIZER|ปุ๋ยสูตร 15-15-15
                         * CHEMICAL|สารป้องกันโรคใบไหม้
                         * =================================================
                         */

                        String key =
                                itemType
                                        .toUpperCase()
                                + "|"
                                + itemName
                                        .toLowerCase();



                        /*
                         * =================================================
                         * GET SUMMARY
                         * =================================================
                         */

                        BrokerInputAllocationSummaryDTO summary =
                                inputSummaryMap
                                        .get(
                                                key
                                        );



                        /*
                         * =================================================
                         * CREATE SUMMARY
                         * =================================================
                         */

                        if (summary == null) {


                            summary =
                                    new BrokerInputAllocationSummaryDTO();


                            summary.setItemName(
                                    itemName
                            );


                            summary.setItemType(
                                    itemType
                            );


                            summary.setUnit(
                                    item.getUnit()
                            );


                            BigDecimal initialUnitPrice =
                                    toBigDecimal(
                                            requisitionDetail
                                                    .getUnitPrice()
                                    );


                            summary.setUnitPrice(
                                    initialUnitPrice
                            );


                            summary.setTotalQty(
                                    0
                            );


                            summary.setTotalAmount(
                                    BigDecimal.ZERO
                            );


                            inputSummaryMap.put(
                                    key,
                                    summary
                            );
                        }



                        /*
                         * =================================================
                         * QUANTITY
                         * =================================================
                         */

                        int qty =
                                requisitionDetail
                                        .getQty();


                        if (qty < 0) {

                            qty =
                                    0;
                        }


                        summary.setTotalQty(

                                summary.getTotalQty()
                                + qty

                        );



                        /*
                         * =================================================
                         * UNIT PRICE
                         * =================================================
                         */

                        BigDecimal unitPrice =
                                toBigDecimal(
                                        requisitionDetail
                                                .getUnitPrice()
                                );



                        /*
                         * =================================================
                         * AMOUNT
                         *
                         * qty × unitPrice
                         * =================================================
                         */

                        BigDecimal amount =
                                unitPrice
                                        .multiply(
                                                new BigDecimal(
                                                        String.valueOf(
                                                                qty
                                                        )
                                                )
                                        )
                                        .setScale(
                                                2,
                                                RoundingMode.HALF_UP
                                        );



                        /*
                         * =================================================
                         * SUMMARY AMOUNT
                         * =================================================
                         */

                        BigDecimal currentAmount =
                                safe(
                                        summary.getTotalAmount()
                                );


                        summary.setTotalAmount(

                                currentAmount
                                        .add(
                                                amount
                                        )
                                        .setScale(
                                                2,
                                                RoundingMode.HALF_UP
                                        )

                        );



                        /*
                         * =================================================
                         * INITIAL ALLOCATION COST
                         *
                         * หัวพันธุ์ + ปุ๋ย
                         * =================================================
                         */

                        if (isInitialAllocation) {


                            /*
                             * TOTAL INITIAL COST
                             */

                            totalInputAllocationCost =
                                    totalInputAllocationCost
                                            .add(
                                                    amount
                                            );


                            /*
                             * SEED COST
                             */

                            if (isSeed) {

                                totalSeedCost =
                                        totalSeedCost
                                                .add(
                                                        amount
                                                );
                            }


                            /*
                             * FERTILIZER COST
                             */

                            if (isFertilizer) {

                                totalFertilizerCost =
                                        totalFertilizerCost
                                                .add(
                                                        amount
                                                );
                            }

                        }


                        /*
                         * =================================================
                         * ADDITIONAL REQUISITION COST
                         *
                         * ใบเบิกเพิ่มเติม
                         * =================================================
                         */

                        else {


                            totalAdditionalRequisitionCost =
                                    totalAdditionalRequisitionCost
                                            .add(
                                                    amount
                                            );

                        }

                    }

                }

            }



            /*
             * =================================================
             * PURCHASE
             *
             * หลังจากรวม allocation แล้ว
             * ค่อยตรวจ Purchase
             * =================================================
             */

            if (detail.getPurchases() == null
                    || detail.getPurchases()
                            .isEmpty()) {


                /*
                 * เกษตรกรคนนี้ยังไม่มีการรับซื้อ
                 *
                 * ไม่เอาไปคิด:
                 *
                 * - performanceFarmerCount
                 * - purchaseCount
                 * - quantity
                 * - revenue
                 *
                 * แต่ต้นทุนด้านบนถูกคิดแล้ว
                 */

                continue;
            }



            /*
             * =================================================
             * FARMER WITH PURCHASE
             * =================================================
             */

            performanceFarmerCount++;



            /*
             * =================================================
             * PURCHASE COUNT
             * =================================================
             */

            purchaseCount +=
                    detail.getPurchases()
                            .size();



            /*
             * =================================================
             * GROSS QUANTITY
             * =================================================
             */

            totalGrossQuantity =
                    totalGrossQuantity
                            .add(
                                    safe(
                                            detail
                                                .getTotalGrossQuantity()
                                    )
                            );



            /*
             * =================================================
             * WASTE QUANTITY
             * =================================================
             */

            totalWasteQuantity =
                    totalWasteQuantity
                            .add(
                                    safe(
                                            detail
                                                .getTotalWasteQuantity()
                                    )
                            );



            /*
             * =================================================
             * NET QUANTITY
             * =================================================
             */

            totalNetQuantity =
                    totalNetQuantity
                            .add(
                                    safe(
                                            detail
                                                .getTotalNetQuantity()
                                    )
                            );



            /*
             * =================================================
             * REVENUE
             *
             * มุมเกษตรกร
             * = รายได้จากการขายผลผลิต
             *
             * มุม Broker
             * = เงินที่จ่ายซื้อผลผลิต
             * =================================================
             */

            totalRevenue =
                    totalRevenue
                            .add(
                                    safe(
                                            detail
                                                .getTotalRevenue()
                                    )
                            );

        }



        /*
         * =====================================================
         * INPUT ALLOCATION RESULT
         * =====================================================
         */

        List<BrokerInputAllocationSummaryDTO>
                inputAllocationSummaries =
                        new ArrayList<>(
                                inputSummaryMap.values()
                        );


        dto.setInputAllocationSummaries(
                inputAllocationSummaries
        );



        /*
         * =====================================================
         * SEED COST
         * =====================================================
         */

        dto.setTotalSeedCost(

                totalSeedCost
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        )

        );



        /*
         * =====================================================
         * FERTILIZER COST
         * =====================================================
         */

        dto.setTotalFertilizerCost(

                totalFertilizerCost
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        )

        );



        /*
         * =====================================================
         * INITIAL INPUT ALLOCATION TOTAL
         *
         * หัวพันธุ์ + ปุ๋ย
         * =====================================================
         */

        dto.setTotalInputAllocationCost(

                totalInputAllocationCost
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        )

        );



        /*
         * =====================================================
         * ADDITIONAL REQUISITION COST
         *
         * ต้นทุนจากใบเบิกเพิ่มเติมที่ APPROVED
         * =====================================================
         */

        dto.setTotalAdditionalRequisitionCost(

                totalAdditionalRequisitionCost
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        )

        );



        /*
         * =====================================================
         * PERFORMANCE FARMER COUNT
         * =====================================================
         */

        dto.setPerformanceFarmerCount(
                performanceFarmerCount
        );



        /*
         * =====================================================
         * PURCHASE COUNT
         * =====================================================
         */

        dto.setPurchaseCount(
                purchaseCount
        );



        /*
         * =====================================================
         * GROSS
         * =====================================================
         */

        dto.setTotalGrossQuantity(

                totalGrossQuantity
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        )

        );



        /*
         * =====================================================
         * WASTE
         * =====================================================
         */

        dto.setTotalWasteQuantity(

                totalWasteQuantity
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        )

        );



        /*
         * =====================================================
         * NET
         * =====================================================
         */

        dto.setTotalNetQuantity(

                totalNetQuantity
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        )

        );



        /*
         * =====================================================
         * REVENUE
         * =====================================================
         */

        dto.setTotalRevenue(

                totalRevenue
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        )

        );



        /*
         * =====================================================
         * COST
         * =====================================================
         */

        dto.setTotalCost(

                totalCost
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        )

        );



        /*
         * =====================================================
         * HAS PERFORMANCE
         *
         * ต้องมีเกษตรกรอย่างน้อย 1 ราย
         * ที่มี Purchase
         * =====================================================
         */

        boolean hasPerformance =
                performanceFarmerCount > 0;


        dto.setHasPerformance(
                hasPerformance
        );



        /*
         * =====================================================
         * PURCHASE COVERAGE
         *
         * เกษตรกรที่มี Purchase
         * --------------------------- × 100
         * เกษตรกร APPROVED ทั้งหมด
         * =====================================================
         */

        int purchaseCoveragePercent =
                0;


        if (!registers.isEmpty()) {


            purchaseCoveragePercent =
                    (int) Math.round(

                            performanceFarmerCount
                            * 100.0
                            / registers.size()

                    );
        }



        /*
         * กันค่าเกิน 100
         */

        purchaseCoveragePercent =
                Math.min(
                        purchaseCoveragePercent,
                        100
                );



        /*
         * กันค่าติดลบ
         */

        purchaseCoveragePercent =
                Math.max(
                        purchaseCoveragePercent,
                        0
                );


        dto.setPurchaseCoveragePercent(
                purchaseCoveragePercent
        );



        /*
         * =====================================================
         * NO PERFORMANCE
         *
         * ถ้ายังไม่มี Purchase
         *
         * ถึงแม้มี:
         *
         * - หัวพันธุ์
         * - ปุ๋ย
         * - ใบเบิกเพิ่มเติม
         * - ต้นทุน
         *
         * ก็ยังไม่ให้สถานะเป็น LOSS
         * =====================================================
         */

        if (!hasPerformance) {


            dto.setNetIncome(
                    BigDecimal.ZERO
            );


            dto.setProfitMargin(
                    BigDecimal.ZERO
            );


            dto.setPerformanceStatus(
                    "NO_DATA"
            );


            return dto;
        }



        /*
         * =====================================================
         * NET INCOME
         *
         * รายได้จากผลผลิต
         * -
         * ต้นทุนของเกษตรกร
         * =====================================================
         */

        BigDecimal netIncome =
                totalRevenue
                        .subtract(
                                totalCost
                        )
                        .setScale(
                                2,
                                RoundingMode.HALF_UP
                        );


        dto.setNetIncome(
                netIncome
        );



        /*
         * =====================================================
         * PROFIT MARGIN
         *
         * netIncome
         * ---------------- × 100
         * totalRevenue
         * =====================================================
         */

        BigDecimal profitMargin =
                BigDecimal.ZERO;


        if (totalRevenue.compareTo(
                BigDecimal.ZERO
        ) > 0) {


            profitMargin =
                    netIncome
                            .divide(
                                    totalRevenue,
                                    4,
                                    RoundingMode.HALF_UP
                            )
                            .multiply(
                                    new BigDecimal(
                                            "100"
                                    )
                            )
                            .setScale(
                                    2,
                                    RoundingMode.HALF_UP
                            );
        }


        dto.setProfitMargin(
                profitMargin
        );



        /*
         * =====================================================
         * PERFORMANCE STATUS
         * =====================================================
         */

        int compare =
                netIncome.compareTo(
                        BigDecimal.ZERO
                );


        if (compare > 0) {


            dto.setPerformanceStatus(
                    "PROFIT"
            );


        } else if (compare < 0) {


            dto.setPerformanceStatus(
                    "LOSS"
            );


        } else {


            dto.setPerformanceStatus(
                    "BREAK_EVEN"
            );
        }


        return dto;
    }



    /*
     * =========================================================
     * BIG DECIMAL SAFE
     * =========================================================
     */

    private BigDecimal safe(
            BigDecimal value) {


        if (value == null) {

            return BigDecimal.ZERO;
        }


        return value;
    }



    /*
     * =========================================================
     * CONVERT PRICE TO BIGDECIMAL
     *
     * รองรับ:
     *
     * - double
     * - Double
     * - Integer
     * - Long
     * - BigDecimal
     * =========================================================
     */

    private BigDecimal toBigDecimal(
            Object value) {


        /*
         * NULL
         */

        if (value == null) {

            return BigDecimal.ZERO
                    .setScale(
                            2,
                            RoundingMode.HALF_UP
                    );
        }


        /*
         * BIGDECIMAL
         */

        if (value instanceof BigDecimal) {

            return ((BigDecimal) value)
                    .setScale(
                            2,
                            RoundingMode.HALF_UP
                    );
        }


        /*
         * CONVERT VIA STRING
         */

        try {


            return new BigDecimal(
                    String.valueOf(
                            value
                    )
            )
            .setScale(
                    2,
                    RoundingMode.HALF_UP
            );


        } catch (NumberFormatException e) {


            return BigDecimal.ZERO
                    .setScale(
                            2,
                            RoundingMode.HALF_UP
                    );
        }
    }
}