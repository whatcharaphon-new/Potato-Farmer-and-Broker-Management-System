package com.springboot.service;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.time.YearMonth;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import com.springboot.dto.RequisitionDetailFormDTO;
import com.springboot.dto.RequisitionFormDTO;
import com.springboot.model.CycleRegister;
import com.springboot.model.Item;
import com.springboot.model.ItemRequisition;
import com.springboot.model.ItemRequisitionDetail;
import com.springboot.repository.CycleRegisterRepository;
import com.springboot.repository.ItemRepository;
import com.springboot.repository.ItemRequisitionRepository;

@Service
public class ItemRequisitionService {

    private static final String DRAFT = "DRAFT";
    private static final String SUBMITTED = "SUBMITTED";
    private static final String CHEMICAL = "CHEMICAL";
    private static final int MONTHLY_REQUISITION_LIMIT = 4;
    private static final String APPROVED = "APPROVED";
    private static final String REJECTED = "REJECTED";
    private static final String INITIAL_ALLOCATION = "INITIAL_ALLOCATION";

    private final ItemRequisitionRepository requisitionRepository;
    private final CycleRegisterRepository cycleRegisterRepository;
    private final ItemRepository itemRepository;

    public ItemRequisitionService(
            ItemRequisitionRepository requisitionRepository,
            CycleRegisterRepository cycleRegisterRepository,
            ItemRepository itemRepository) {

        this.requisitionRepository = requisitionRepository;
        this.cycleRegisterRepository = cycleRegisterRepository;
        this.itemRepository = itemRepository;
    }

    public List<ItemRequisition> findFarmerRequisitions(
            int farmerId,
            Integer registerId,
            String status) {

        return requisitionRepository.findFarmerRequisitions(
                farmerId,
                registerId,
                status
        );
    }

    public List<CycleRegister> findApprovedProgressCycles(int farmerId) {

        return cycleRegisterRepository
                .findApprovedProgressCyclesByFarmerId(
                        farmerId
                );
    }
    public List<Item> findChemicalItems() {
        return itemRepository
                .findByItemTypeOrderByItemNameAsc(CHEMICAL);
    }

    public ItemRequisition findOwnedRequisition(
            int requisitionId,
            int farmerId) {

        return requisitionRepository
                .findByIdAndFarmerIdWithDetails(
                        requisitionId,
                        farmerId
                )
                .orElseThrow(() ->
                        new IllegalArgumentException(
                                "ไม่พบใบเบิกที่ต้องการ"
                        )
                );
    }

    @Transactional
    public ItemRequisition createDraft(
            RequisitionFormDTO form,
            int farmerId) {

        CycleRegister register =
                findApprovedProgressRegister(
                        form.getRegisterId(),
                        farmerId
                );


        validateDetails(
                form.getDetails(),
                form.getCause()
        );


        ItemRequisition requisition =
                new ItemRequisition();


        requisition.setCycle(
                register
        );


        requisition.setStatus(
                DRAFT
        );


        requisition.setSubmitDate(
                LocalDate.now()
        );


        requisition.setRequisitionType(
                "ADDITIONAL"
        );


        addDetails(
                requisition,
                form.getDetails(),
                form.getCause()
        );


        return requisitionRepository
                .save(
                        requisition
                );
    }

    @Transactional
    public ItemRequisition updateDraft(
            int requisitionId,
            RequisitionFormDTO form,
            int farmerId) {


        ItemRequisition requisition =
                findOwnedRequisition(
                        requisitionId,
                        farmerId
                );


        ensureDraft(
                requisition
        );


        CycleRegister register =
                findApprovedProgressRegister(
                        form.getRegisterId(),
                        farmerId
                );


        validateDetails(
                form.getDetails(),
                form.getCause()
        );


        requisition.setCycle(
                register
        );


        requisition
                .getDetails()
                .clear();


        addDetails(
                requisition,
                form.getDetails(),
                form.getCause()
        );


        return requisitionRepository
                .save(
                        requisition
                );
    }

    @Transactional
    public void deleteDraft(
            int requisitionId,
            int farmerId) {

        ItemRequisition requisition =
                findOwnedRequisition(
                        requisitionId,
                        farmerId
                );

        ensureDraft(requisition);

        requisitionRepository.delete(requisition);
    }

    @Transactional
    public void submit(
            int requisitionId,
            int farmerId) {


        ItemRequisition requisition =
                findOwnedRequisition(
                        requisitionId,
                        farmerId
                );


        /*
         * ต้องเป็น Draft เท่านั้น
         */
        ensureDraft(
                requisition
        );


        /*
         * ต้องมีอย่างน้อย 1 รายการ
         */
        if (requisition.getDetails() == null
                || requisition.getDetails().isEmpty()) {

            throw new IllegalArgumentException(
                    "ใบเบิกต้องมีอย่างน้อย 1 รายการ"
            );
        }


        /*
         * =====================================================
         * REGISTER
         * =====================================================
         */

        if (requisition.getCycle() == null) {

            throw new IllegalArgumentException(
                    "ไม่พบข้อมูลรอบเพาะปลูกของใบเบิก"
            );
        }


        int registerId =
                requisition
                        .getCycle()
                        .getRegisterId();


        /*
         * =====================================================
         * CHECK MONTHLY QUOTA
         * =====================================================
         */

        int used =
                getMonthlyRequisitionUsedCount(
                        farmerId,
                        registerId
                );


        if (used >= MONTHLY_REQUISITION_LIMIT) {

            throw new IllegalArgumentException(
                    "เดือนนี้คุณใช้สิทธิ์ใบเบิกครบ "
                    + MONTHLY_REQUISITION_LIMIT
                    + " ครั้งแล้ว กรุณารอเดือนถัดไป"
            );
        }

        requisition.setStatus(
                SUBMITTED
        );


        requisition.setSubmitDate(
                LocalDate.now()
        );


        requisitionRepository.save(
                requisition
        );
    }

    public RequisitionFormDTO createEditForm(
            ItemRequisition requisition) {

        RequisitionFormDTO form =
                new RequisitionFormDTO();

        form.setRequisitionId(
                requisition.getRequisitionId()
        );

        form.setRegisterId(
                requisition.getCycle().getRegisterId()
        );

        List<RequisitionDetailFormDTO> details =
                new ArrayList<>();

        for (ItemRequisitionDetail detail
                : requisition.getDetails()) {

            RequisitionDetailFormDTO row =
                    new RequisitionDetailFormDTO();

            row.setItemId(
                    detail.getItem().getItemId()
            );

            row.setQty(detail.getQty());
            row.setCause(detail.getCause());

            details.add(row);
        }

        form.setDetails(details);

        return form;
    }

    public BigDecimal calculateTotal(
            ItemRequisition requisition) {

        BigDecimal total = BigDecimal.ZERO;

        if (requisition.getDetails() == null) {
            return total;
        }

        for (ItemRequisitionDetail detail
                : requisition.getDetails()) {

            total = total.add(
                    detail.getTotalPrice()
            );
        }

        return total;
    }

    private CycleRegister findApprovedProgressRegister(Integer registerId,int farmerId) {

        if (registerId == null) {
            throw new IllegalArgumentException(
                    "กรุณาเลือกรอบเพาะปลูก"
            );
        }

        return cycleRegisterRepository
                .findApprovedProgressCycleByRegisterIdAndFarmerId(
                        registerId,
                        farmerId
                )
                .orElseThrow(() ->
                        new IllegalArgumentException(
                                "สามารถสร้างใบเบิกได้เฉพาะรอบที่ได้รับอนุมัติและกำลังดำเนินการอยู่เท่านั้น"
                        )
                );
    }
    private void validateDetails(
            List<RequisitionDetailFormDTO> details,
            String cause) {

        if (details == null || details.isEmpty()) {

            throw new IllegalArgumentException(
                    "ต้องมีรายการเบิกอย่างน้อย 1 รายการ"
            );
        }


        if (cause == null
                || cause.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "กรุณาระบุเหตุผลการเบิก"
            );
        }


        for (RequisitionDetailFormDTO row : details) {

            if (row.getItemId() == null) {

                throw new IllegalArgumentException(
                        "กรุณาเลือกรายการยา/สารเคมี"
                );
            }


            if (row.getQty() == null
                    || row.getQty() <= 0) {

                throw new IllegalArgumentException(
                        "จำนวนที่เบิกต้องมากกว่า 0"
                );
            }


            Item item =
                    itemRepository
                            .findById(
                                    row.getItemId()
                            )
                            .orElseThrow(
                                    () ->
                                            new IllegalArgumentException(
                                                    "ไม่พบรายการสินค้า"
                                            )
                            );


            if (!CHEMICAL.equalsIgnoreCase(
                    item.getItemType())) {

                throw new IllegalArgumentException(
                        "สามารถเบิกได้เฉพาะยาและสารเคมี"
                );
            }
        }
    }

    private void addDetails(
            ItemRequisition requisition,
            List<RequisitionDetailFormDTO> rows,
            String cause) {

        for (RequisitionDetailFormDTO row : rows) {

            Item item =
                    itemRepository
                            .findById(
                                    row.getItemId()
                            )
                            .orElseThrow(
                                    () ->
                                            new IllegalArgumentException(
                                                    "ไม่พบรายการสินค้า"
                                            )
                            );


            if (!CHEMICAL.equalsIgnoreCase(
                    item.getItemType())) {

                throw new IllegalArgumentException(
                        "สามารถเบิกได้เฉพาะยาและสารเคมี"
                );
            }


            ItemRequisitionDetail detail =
                    new ItemRequisitionDetail();


            detail.setItem(
                    item
            );


            detail.setQty(
                    row.getQty()
            );


            detail.setCause(
                    cause.trim()
            );


            detail.setUnitPrice(
                    item.getUnitPrice()
            );


            requisition.addDetail(
                    detail
            );
        }
    }

    private void ensureDraft(
            ItemRequisition requisition) {

        if (!DRAFT.equalsIgnoreCase(
                requisition.getStatus())) {

            throw new IllegalArgumentException(
                    "ใบเบิกที่ส่งแล้วไม่สามารถแก้ไขหรือลบได้"
            );
        }
    }
    
    @Transactional
    public ItemRequisition reviewRequisition(int requisitionId, String decision, String brokerRemark) {

        ItemRequisition requisition = requisitionRepository.findById(requisitionId)
                .orElseThrow(() -> new IllegalArgumentException("ไม่พบใบเบิก"));

        if (!"SUBMITTED".equalsIgnoreCase(requisition.getStatus())) {
            throw new IllegalArgumentException("ใบเบิกนี้ถูกพิจารณาแล้ว");
        }

        /* =========================================
           APPROVED
        ========================================= */
        if ("APPROVED".equalsIgnoreCase(decision)) {

            requisition.setStatus("APPROVED");
            requisition.setBrokerRemark(null);

            ItemRequisition saved = requisitionRepository.save(requisition);

            /*
             * Notification เดิมของคุณ
             */

            return saved;
        }

        /* =========================================
           REJECTED
        ========================================= */
        if ("REJECTED".equalsIgnoreCase(decision)) {

            if (brokerRemark == null || brokerRemark.trim().isEmpty()) {
                throw new IllegalArgumentException("กรุณาระบุเหตุผลที่ไม่อนุมัติ");
            }

            requisition.setStatus("REJECTED");
            requisition.setBrokerRemark(brokerRemark.trim());

            ItemRequisition saved = requisitionRepository.save(requisition);

            /*
             * Notification ให้ใช้ remark ด้วย
             *
             * เช่น:
             * ใบเบิก REQ3 ไม่ได้รับการอนุมัติ
             * เนื่องจาก จำนวนที่ขอเบิกมากเกินความจำเป็น
             */

            return saved;
        }

        throw new IllegalArgumentException("ผลการพิจารณาไม่ถูกต้อง");
    }
    
    @Transactional
    public ItemRequisition saveDraft(
            Integer farmerId,
            RequisitionFormDTO form,
            MultipartFile[] plotImages) {

        /* =========================================
           VALIDATE FARMER
        ========================================= */

        if (farmerId == null) {
            throw new IllegalArgumentException(
                    "ไม่พบข้อมูลเกษตรกร"
            );
        }


        /* =========================================
           VALIDATE FORM
        ========================================= */

        if (form == null) {
            throw new IllegalArgumentException(
                    "ไม่พบข้อมูลใบเบิก"
            );
        }


        /* =========================================
           VALIDATE CAUSE
           เหตุผลรวมจาก RequisitionFormDTO
        ========================================= */

        String cause = form.getCause();

        if (cause == null
                || cause.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "กรุณาระบุเหตุผลการเบิก"
            );
        }

        cause = cause.trim();


        /* =========================================
           VALIDATE DETAILS
        ========================================= */

        if (form.getDetails() == null
                || form.getDetails().isEmpty()) {

            throw new IllegalArgumentException(
                    "ต้องมีรายการเบิกอย่างน้อย 1 รายการ"
            );
        }


        /* =========================================
           COPY GLOBAL CAUSE TO EVERY DETAIL

           เนื่องจาก Entity เดิมเก็บ cause
           อยู่ใน ItemRequisitionDetail
        ========================================= */

        for (RequisitionDetailFormDTO row
                : form.getDetails()) {

            if (row != null) {
                row.setCause(cause);
            }
        }


        /* =========================================
           VALIDATE IMAGES
        ========================================= */

        if (plotImages != null) {

            int imageCount = 0;

            for (MultipartFile image : plotImages) {

                if (image == null || image.isEmpty()) {
                    continue;
                }

                imageCount++;


                if (imageCount > 5) {

                    throw new IllegalArgumentException(
                            "สามารถแนบรูปภาพได้สูงสุด 5 รูป"
                    );
                }


                String contentType =
                        image.getContentType();


                if (contentType == null
                        || !contentType.startsWith("image/")) {

                    throw new IllegalArgumentException(
                            "ไฟล์ที่แนบต้องเป็นรูปภาพเท่านั้น"
                    );
                }
            }
        }



        return createDraft(
                form,
                farmerId
        );
    }
    
    
    public int getMonthlyRequisitionUsedCount(
            int farmerId,
            int registerId) {

        LocalDate today =
                LocalDate.now();

        YearMonth currentMonth =
                YearMonth.from(today);

        List<ItemRequisition> requisitions =
                findFarmerRequisitions(
                        farmerId,
                        registerId,
                        null
                );

        if (requisitions == null
                || requisitions.isEmpty()) {

            return 0;
        }


        long usedCount =
                requisitions.stream()

                        .filter(req ->
                                req != null
                        )

                        .filter(req ->
                                req.getRequisitionType() == null
                                ||
                                !INITIAL_ALLOCATION
                                    .equalsIgnoreCase(
                                        String.valueOf(
                                            req.getRequisitionType()
                                        )
                                    )
                        )

                        .filter(req ->
                                req.getSubmitDate() != null
                        )

                        .filter(req ->
                                YearMonth.from(
                                        req.getSubmitDate()
                                )
                                .equals(
                                        currentMonth
                                )
                        )

                        .filter(req -> {

                            String status =
                                    req.getStatus();

                            if (status == null) {
                                return false;
                            }

                            return SUBMITTED
                                        .equalsIgnoreCase(status)
                                    ||
                                    APPROVED
                                        .equalsIgnoreCase(status)
                                    ||
                                    REJECTED
                                        .equalsIgnoreCase(status);
                        })

                        .count();


        return (int) usedCount;
    }


    public int getMonthlyRequisitionRemaining(
            int farmerId,
            int registerId) {

        int used =
                getMonthlyRequisitionUsedCount(
                        farmerId,
                        registerId
                );

        return Math.max(
                0,
                MONTHLY_REQUISITION_LIMIT - used
        );
    }




    public boolean canSubmitRequisitionThisMonth(
            int farmerId,
            int registerId) {

        return getMonthlyRequisitionUsedCount(
                farmerId,
                registerId
        ) < MONTHLY_REQUISITION_LIMIT;
    }


    public int getMonthlyRequisitionLimit() {

        return MONTHLY_REQUISITION_LIMIT;
    }
    
}