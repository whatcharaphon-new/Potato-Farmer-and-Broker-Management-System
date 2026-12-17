package com.springboot.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.springboot.constant.RequisitionStatus;
import com.springboot.constant.RequisitionType;
import com.springboot.model.CycleRegister;
import com.springboot.model.Farmland;
import com.springboot.model.Item;
import com.springboot.model.ItemRequisition;
import com.springboot.model.ItemRequisitionDetail;
import com.springboot.repository.ItemRepository;
import com.springboot.repository.ItemRequisitionRepository;

@Service
public class InitialAllocationService {

    /*
     * =====================================================
     * อัตราการจัดสรรต่อ 1 ไร่
     * =====================================================
     */

    // หัวพันธุ์ 150 กก. / ไร่
    private static final BigDecimal SEED_PER_RAI =
            new BigDecimal("150.00");

    // ปุ๋ย 15-15-15 = 1 กระสอบ / ไร่
    private static final BigDecimal FERTILIZER_15_PER_RAI =
            new BigDecimal("1.00");

    // ปุ๋ย 13-13-21 = 0.4 กระสอบ / ไร่
    private static final BigDecimal FERTILIZER_13_PER_RAI =
            new BigDecimal("0.40");

    // ปุ๋ย 46-0-0 = 0.5 กระสอบ / ไร่
    private static final BigDecimal FERTILIZER_46_PER_RAI =
            new BigDecimal("0.50");


    private final ItemRepository itemRepository;

    private final ItemRequisitionRepository requisitionRepository;

    private final FarmlandService landAreaService;


    public InitialAllocationService(
            ItemRepository itemRepository,
            ItemRequisitionRepository requisitionRepository,
            FarmlandService landAreaService) {

        this.itemRepository = itemRepository;
        this.requisitionRepository = requisitionRepository;
        this.landAreaService = landAreaService;
    }


    @Transactional
    public ItemRequisition createInitialAllocation(
            CycleRegister register,
            List<Farmland> lands) {

        /*
         * =====================================================
         * ป้องกันการจัดสรรซ้ำ
         * =====================================================
         */

        boolean alreadyExists =
                requisitionRepository
                    .existsByCycleRegisterIdAndRequisitionType(
                        register.getRegisterId(),
                        RequisitionType.INITIAL_ALLOCATION
                    );

        if (alreadyExists) {

            return requisitionRepository
                    .findByRegisterIdAndTypeWithDetails(
                        register.getRegisterId(),
                        RequisitionType.INITIAL_ALLOCATION
                    )
                    .orElseThrow();
        }


        /*
         * =====================================================
         * คำนวณพื้นที่รวม
         * =====================================================
         */

        BigDecimal totalRai =
                landAreaService.calculateTotalRai(
                        lands
                );

        if (totalRai.compareTo(
                BigDecimal.ZERO) <= 0) {

            throw new IllegalArgumentException(
                    "ไม่สามารถจัดสรรได้ เนื่องจากพื้นที่รวมเป็นศูนย์"
            );
        }


        /*
         * =====================================================
         * หา Item
         * =====================================================
         */

        Item seed = findItem(
                "SEED",
                "หัวพันธุ์"
        );

        Item fertilizer15 = findItem(
                "FERTILIZER",
                "15-15-15"
        );

        Item fertilizer13 = findItem(
                "FERTILIZER",
                "13-13-21"
        );

        Item fertilizer46 = findItem(
                "FERTILIZER",
                "46-0-0"
        );


        /*
         * =====================================================
         * สร้างใบจัดสรร
         * =====================================================
         */

        ItemRequisition requisition =
                new ItemRequisition();

        requisition.setCycle(
                register
        );

        requisition.setSubmitDate(
                LocalDate.now()
        );

        requisition.setStatus(
                RequisitionStatus.APPROVED
        );

        requisition.setRequisitionType(
                RequisitionType.INITIAL_ALLOCATION
        );


        /*
         * =====================================================
         * หัวพันธุ์
         * =====================================================
         */

        requisition.addDetail(
                createDetail(
                        seed,
                        totalRai,
                        SEED_PER_RAI,
                        "จัดสรรหัวพันธุ์ตามพื้นที่ที่ได้รับอนุมัติ"
                )
        );


        /*
         * =====================================================
         * ปุ๋ย 15-15-15
         * =====================================================
         */

        requisition.addDetail(
                createDetail(
                        fertilizer15,
                        totalRai,
                        FERTILIZER_15_PER_RAI,
                        "จัดสรรปุ๋ยสูตร 15-15-15 ตามพื้นที่"
                )
        );


        /*
         * =====================================================
         * ปุ๋ย 13-13-21
         * =====================================================
         */

        requisition.addDetail(
                createDetail(
                        fertilizer13,
                        totalRai,
                        FERTILIZER_13_PER_RAI,
                        "จัดสรรปุ๋ยสูตร 13-13-21 ตามพื้นที่"
                )
        );


        /*
         * =====================================================
         * ปุ๋ย 46-0-0
         * =====================================================
         */

        requisition.addDetail(
                createDetail(
                        fertilizer46,
                        totalRai,
                        FERTILIZER_46_PER_RAI,
                        "จัดสรรปุ๋ยสูตร 46-0-0 ตามพื้นที่"
                )
        );


        return requisitionRepository.save(
                requisition
        );
    }


    /*
     * =====================================================
     * CREATE DETAIL
     * =====================================================
     */

    private ItemRequisitionDetail createDetail(
            Item item,
            BigDecimal totalRai,
            BigDecimal quantityPerRai,
            String cause) {

        BigDecimal quantityDecimal =
                totalRai
                        .multiply(
                                quantityPerRai
                        )
                        .setScale(
                                0,
                                RoundingMode.CEILING
                        );

        int quantity =
                quantityDecimal
                        .intValueExact();


        /*
         * ถ้ามีพื้นที่จริง
         * แต่สูตรได้ต่ำกว่า 1
         * ให้จัดสรรอย่างน้อย 1 หน่วย
         */
        if (quantity <= 0
                && totalRai.compareTo(
                    BigDecimal.ZERO) > 0) {

            quantity = 1;
        }


        ItemRequisitionDetail detail =
                new ItemRequisitionDetail();

        detail.setItem(
                item
        );

        detail.setCause(
                cause
        );

        detail.setQty(
                quantity
        );

        detail.setUnitPrice(
                item.getUnitPrice()
        );

        return detail;
    }


    /*
     * =====================================================
     * FIND ITEM
     * =====================================================
     */

    private Item findItem(
            String itemType,
            String keyword) {

        return itemRepository
                .findFirstByItemTypeAndItemNameContainingIgnoreCase(
                        itemType,
                        keyword
                )
                .orElseThrow(() ->
                        new IllegalArgumentException(
                            "ไม่พบรายการ "
                            + keyword
                            + " ในตาราง item"
                        )
                );
    }
}