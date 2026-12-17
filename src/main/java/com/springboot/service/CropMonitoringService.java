package com.springboot.service;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.UUID;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import com.springboot.dto.CropMonitoringForm;
import com.springboot.model.CropMonitoring;
import com.springboot.model.CropMonitoringImage;
import com.springboot.model.CycleRegister;
import com.springboot.repository.CropMonitoringRepository;
import com.springboot.repository.CycleRegisterRepository;


@Service
public class CropMonitoringService {


    /*
     * =========================================================
     * CONSTANT
     * =========================================================
     */

    private static final String MONITORING_UPLOAD_DIR =
            "uploads/monitoring/";


    /*
     * เก็บไว้เพื่อ compatibility กับ method เก่าที่ยังอาจถูกเรียก
     * แต่ระบบรายงานปัญหาใหม่จะไม่ใช้ PERIOD ในการอนุญาตให้ส่ง
     */
    private static final int PERIOD_DAYS = 21;



    /*
     * =========================================================
     * REPOSITORIES
     * =========================================================
     */

    private final CropMonitoringRepository
            cropMonitoringRepository;


    private final CycleRegisterRepository
            cycleRegisterRepository;



    /*
     * =========================================================
     * CONSTRUCTOR
     * =========================================================
     */

    public CropMonitoringService(
            CropMonitoringRepository cropMonitoringRepository,
            CycleRegisterRepository cycleRegisterRepository) {


        this.cropMonitoringRepository =
                cropMonitoringRepository;


        this.cycleRegisterRepository =
                cycleRegisterRepository;
    }



    /*
     * =========================================================
     * FIND PROBLEM REPORT HISTORY
     * =========================================================
     */

    @Transactional(readOnly = true)
    public List<CropMonitoring> findByRegisterId(
            int registerId) {


        return cropMonitoringRepository
                .findByCycleRegisterRegisterIdOrderByWeekNumberDesc(
                        registerId
                );
    }



    /*
     * =========================================================
     * CAN REPORT PROBLEM
     *
     * ระบบใหม่:
     *
     * - ไม่ล็อกตามวันปลูก
     * - ไม่ล็อก 21 วัน
     * - ไม่ล็อก period
     * - ไม่จำกัด 1 รายงานต่อ period
     *
     * เงื่อนไขเหลือเพียง:
     *
     * 1. การลงทะเบียนต้อง APPROVED
     * 2. รอบเพาะปลูกต้อง PROGRESS
     * =========================================================
     */

    public boolean canReportProblem(
            CycleRegister register) {


        if (register == null
                || register.getCycle() == null) {

            return false;
        }


        /*
         * ต้องได้รับอนุมัติ
         */
        if (!"APPROVED".equalsIgnoreCase(
                register.getRegStatus())) {

            return false;
        }


        /*
         * รอบต้องกำลังดำเนินการ
         */
        if (!"PROGRESS".equalsIgnoreCase(
                register.getCycle()
                        .getStatus())) {

            return false;
        }


        return true;
    }



    /*
     * =========================================================
     * COMPATIBILITY METHOD
     *
     * เก็บชื่อ canMonitor ไว้ก่อน
     * เผื่อ Controller/JSP หน้าอื่นยังเรียกชื่อเดิม
     *
     * แต่ logic ใช้ระบบใหม่ทั้งหมดแล้ว
     * =========================================================
     */

    public boolean canMonitor(
            CycleRegister register) {


        return canReportProblem(
                register
        );
    }



    /*
     * =========================================================
     * CREATE PROBLEM REPORT
     * =========================================================
     */

    @Transactional
    public CropMonitoring create(
            CropMonitoringForm form,
            int farmerId) {


        /*
         * =====================================================
         * OWNERSHIP
         *
         * ตรวจว่า register เป็นของเกษตรกรคนนี้จริง
         * =====================================================
         */

        boolean belongsToFarmer =
                cropMonitoringRepository
                        .belongsToFarmer(
                                form.getRegisterId(),
                                farmerId
                        );


        if (!belongsToFarmer) {

            throw new IllegalArgumentException(
                    "ไม่มีสิทธิ์รายงานปัญหาของรอบนี้"
            );
        }



        /*
         * =====================================================
         * FIND REGISTER
         * =====================================================
         */

        CycleRegister register =
                cycleRegisterRepository
                        .findById(
                                form.getRegisterId()
                        )
                        .orElseThrow(
                                () ->
                                    new IllegalArgumentException(
                                            "ไม่พบข้อมูลการลงทะเบียน"
                                    )
                        );



        /*
         * =====================================================
         * CHECK PERMISSION
         *
         * ไม่มีการตรวจวัน
         * ไม่มี current period
         * ไม่มี 21 วัน
         * ไม่มี submitted period
         * =====================================================
         */

        if (!canReportProblem(register)) {

            throw new IllegalArgumentException(
                    "สามารถรายงานปัญหาได้เฉพาะรอบที่ได้รับอนุมัติและกำลังดำเนินการ"
            );
        }



        /*
         * =====================================================
         * VALIDATE
         * =====================================================
         */

        validateForm(
                form
        );



        /*
         * =====================================================
         * REPORT NUMBER
         *
         * รายงานครั้งที่ 1
         * รายงานครั้งที่ 2
         * รายงานครั้งที่ 3
         * ...
         *
         * ใช้ field weekNumber เดิมไปก่อน
         * เพื่อไม่ต้องเปลี่ยน Database / Entity
         * =====================================================
         */

        int nextReportNumber =
                getNextReportNumber(
                        register
                );



        /*
         * =====================================================
         * CREATE ENTITY
         * =====================================================
         */

        CropMonitoring monitoring =
                new CropMonitoring();


        monitoring.setCycleRegister(
                register
        );


        /*
         * weekNumber เดิม
         * เปลี่ยนความหมายเป็น "ลำดับรายงาน"
         */
        monitoring.setWeekNumber(
                nextReportNumber
        );


        monitoring.setMonitoringDate(
                LocalDate.now()
        );


        monitoring.setFieldCondition(
                form.getFieldCondition()
        );


        monitoring.setProblemType(
                form.getProblemType()
        );



        /*
         * =====================================================
         * OTHER PROBLEM
         * =====================================================
         */

        if ("OTHER".equalsIgnoreCase(
                form.getProblemType())) {


            monitoring.setOtherProblem(
                    cleanText(
                            form.getOtherProblem()
                    )
            );


        } else {


            monitoring.setOtherProblem(
                    null
            );
        }



        /*
         * =====================================================
         * NOTE
         * =====================================================
         */

        monitoring.setNote(
                cleanText(
                        form.getNote()
                )
        );



        /*
         * =====================================================
         * IMAGES
         * =====================================================
         */

        saveMonitoringImages(
                monitoring,
                form.getImages()
        );



        /*
         * =====================================================
         * SAVE
         * =====================================================
         */

        return cropMonitoringRepository
                .save(
                        monitoring
                );
    }



    /*
     * =========================================================
     * VALIDATE FORM
     * =========================================================
     */

    private void validateForm(
            CropMonitoringForm form) {


        /*
         * =====================================================
         * REGISTER ID
         * =====================================================
         */

        if (form.getRegisterId() <= 0) {

            throw new IllegalArgumentException(
                    "ไม่พบข้อมูลการลงทะเบียน"
            );
        }



        /*
         * =====================================================
         * FIELD CONDITION
         * =====================================================
         */

        if (form.getFieldCondition() == null
                || form.getFieldCondition()
                       .isBlank()) {

            throw new IllegalArgumentException(
                    "กรุณาเลือกสภาพแปลง"
            );
        }


        List<String> allowedFieldConditions =
                List.of(

                        "NORMAL",
                        "DRY",
                        "WET",
                        "WEED"

                );


        if (!allowedFieldConditions.contains(
                form.getFieldCondition())) {

            throw new IllegalArgumentException(
                    "ข้อมูลสภาพแปลงไม่ถูกต้อง"
            );
        }



        /*
         * =====================================================
         * PROBLEM TYPE
         *
         * ระบบใหม่เป็น "รายงานปัญหา"
         * จึงไม่มี NONE
         * =====================================================
         */

        if (form.getProblemType() == null
                || form.getProblemType()
                       .isBlank()) {

            throw new IllegalArgumentException(
                    "กรุณาเลือกปัญหาที่พบ"
            );
        }


        List<String> allowedProblems =
                List.of(

                        /*
                         * โรคพืช
                         */
                        "LATE_BLIGHT",
                        "EARLY_BLIGHT",
                        "BACTERIAL_WILT",
                        "VIRUS",
                        "ROT",

                        /*
                         * แมลงศัตรูพืช
                         */
                        "APHID",
                        "BEETLE",
                        "CATERPILLAR",
                        "OTHER_PEST",

                        /*
                         * ปัญหาสภาพแวดล้อม
                         */
                        "LACK_WATER",
                        "TOO_WET",
                        "WEED_PROBLEM",
                        "YELLOW_LEAF",
                        "WILTING",
                        "UNEVEN_GROWTH",

                        /*
                         * อื่น ๆ
                         */
                        "OTHER"
                );


        if (!allowedProblems.contains(
                form.getProblemType())) {

            throw new IllegalArgumentException(
                    "ข้อมูลปัญหาที่พบไม่ถูกต้อง"
            );
        }



        /*
         * =====================================================
         * OTHER PROBLEM
         * =====================================================
         */

        if ("OTHER".equalsIgnoreCase(
                form.getProblemType())) {


            if (form.getOtherProblem() == null
                    || form.getOtherProblem()
                           .trim()
                           .isEmpty()) {

                throw new IllegalArgumentException(
                        "กรุณาระบุปัญหาอื่น"
                );
            }


            if (form.getOtherProblem()
                    .trim()
                    .length() > 150) {

                throw new IllegalArgumentException(
                        "รายละเอียดปัญหาอื่นต้องไม่เกิน 150 ตัวอักษร"
                );
            }
        }



        /*
         * =====================================================
         * NOTE
         * =====================================================
         */

        if (form.getNote() != null
                && form.getNote()
                       .trim()
                       .length() > 500) {

            throw new IllegalArgumentException(
                    "รายละเอียดเพิ่มเติมต้องไม่เกิน 500 ตัวอักษร"
            );
        }



        /*
         * =====================================================
         * IMAGES
         *
         * อย่างน้อย 1 รูป
         * สูงสุด 5 รูป
         * =====================================================
         */

        MultipartFile[] images =
                form.getImages();


        if (images == null
                || images.length == 0) {

            throw new IllegalArgumentException(
                    "กรุณาแนบรูปภาพปัญหาอย่างน้อย 1 รูป"
            );
        }


        int validImageCount =
                0;


        for (MultipartFile image : images) {


            if (image != null
                    && !image.isEmpty()) {

                validImageCount++;
            }
        }


        if (validImageCount == 0) {

            throw new IllegalArgumentException(
                    "กรุณาแนบรูปภาพปัญหาอย่างน้อย 1 รูป"
            );
        }


        if (validImageCount > 5) {

            throw new IllegalArgumentException(
                    "สามารถอัปโหลดรูปภาพได้สูงสุด 5 รูป"
            );
        }
    }



    /*
     * =========================================================
     * CLEAN TEXT
     * =========================================================
     */

    private String cleanText(
            String text) {


        if (text == null
                || text.trim()
                       .isEmpty()) {

            return null;
        }


        return text.trim();
    }



    /*
     * =========================================================
     * SAVE MONITORING IMAGES
     * =========================================================
     */

    private void saveMonitoringImages(
            CropMonitoring monitoring,
            MultipartFile[] images) {


        if (images == null) {

            return;
        }


        if (images.length > 5) {

            throw new IllegalArgumentException(
                    "สามารถอัปโหลดรูปได้สูงสุด 5 รูป"
            );
        }


        try {


            Path uploadPath =
                    Paths.get(
                            System.getProperty(
                                    "user.dir"
                            ),
                            MONITORING_UPLOAD_DIR
                    );


            /*
             * CREATE DIRECTORY
             */
            if (!Files.exists(
                    uploadPath)) {

                Files.createDirectories(
                        uploadPath
                );
            }



            /*
             * SAVE IMAGES
             */
            for (MultipartFile image : images) {


                if (image == null
                        || image.isEmpty()) {

                    continue;
                }



                /*
                 * CONTENT TYPE
                 */
                String contentType =
                        image.getContentType();


                if (contentType == null
                        || !contentType.startsWith(
                                "image/"
                        )) {

                    throw new IllegalArgumentException(
                            "รองรับเฉพาะไฟล์รูปภาพ"
                    );
                }



                /*
                 * ORIGINAL FILE NAME
                 */
                String original =
                        image.getOriginalFilename();


                String extension =
                        "";


                if (original != null
                        && original.contains(".")) {

                    extension =
                            original.substring(
                                    original.lastIndexOf(".")
                            );
                }



                /*
                 * RANDOM FILE NAME
                 */
                String filename =
                        UUID.randomUUID()
                        + extension;



                /*
                 * TARGET
                 */
                Path target =
                        uploadPath.resolve(
                                filename
                        );



                /*
                 * COPY FILE
                 */
                Files.copy(
                        image.getInputStream(),
                        target,
                        StandardCopyOption.REPLACE_EXISTING
                );



                /*
                 * CREATE IMAGE ENTITY
                 */
                CropMonitoringImage monitoringImage =
                        new CropMonitoringImage();


                monitoringImage.setImagePath(
                        filename
                );


                monitoring.addImage(
                        monitoringImage
                );
            }


        } catch (IOException e) {


            throw new RuntimeException(
                    "ไม่สามารถบันทึกรูปภาพปัญหาได้",
                    e
            );
        }
    }



    /*
     * =========================================================
     * NEXT REPORT NUMBER
     *
     * ใช้ลำดับ:
     *
     * 1
     * 2
     * 3
     * 4
     * ...
     *
     * ไม่มี period อีกแล้ว
     * =========================================================
     */

    public int getNextReportNumber(
            CycleRegister register) {


        if (register == null) {

            return 1;
        }


        long count =
                cropMonitoringRepository
                        .countByCycleRegisterRegisterId(
                                register.getRegisterId()
                        );


        return (int) count + 1;
    }



    /*
     * =========================================================
     * OLD METHODS - COMPATIBILITY ONLY
     *
     * เก็บไว้ชั่วคราวเพื่อไม่ให้ Controller หน้าอื่นที่ยังไม่ได้แก้
     * compile error
     *
     * ระบบรายงานปัญหาใหม่ไม่ได้ใช้ method พวกนี้ในการ save
     * =========================================================
     */


    /*
     * ---------------------------------------------------------
     * CALCULATE OLD PERIOD
     * ---------------------------------------------------------
     */

    @Deprecated
    public int calculateCurrentPeriod(
            CycleRegister register) {


        if (register == null
                || register.getScheduledPlantDate() == null) {

            return 0;
        }


        LocalDate plantDate =
                register.getScheduledPlantDate();


        LocalDate today =
                LocalDate.now();


        if (today.isBefore(
                plantDate)) {

            return 0;
        }


        long days =
                ChronoUnit.DAYS.between(
                        plantDate,
                        today
                );


        return (int)
                (days / PERIOD_DAYS)
                + 1;
    }



    /*
     * ---------------------------------------------------------
     * OLD SUBMITTED PERIOD CHECK
     *
     * เก็บเพื่อ compatibility เท่านั้น
     * ไม่ได้ใช้ในการอนุญาตให้รายงานปัญหา
     * ---------------------------------------------------------
     */

    @Deprecated
    public boolean alreadySubmittedCurrentPeriod(
            CycleRegister register) {


        if (register == null) {

            return false;
        }


        int period =
                calculateCurrentPeriod(
                        register
                );


        if (period <= 0) {

            return false;
        }


        return cropMonitoringRepository
                .existsByCycleRegisterRegisterIdAndWeekNumber(
                        register.getRegisterId(),
                        period
                );
    }



    /*
     * ---------------------------------------------------------
     * OLD PERIOD START
     * ---------------------------------------------------------
     */

    @Deprecated
    public LocalDate getPeriodStartDate(
            CycleRegister register,
            int period) {


        if (register == null
                || register.getScheduledPlantDate() == null
                || period <= 0) {

            return null;
        }


        return register
                .getScheduledPlantDate()
                .plusDays(
                        (long)
                        (period - 1)
                        * PERIOD_DAYS
                );
    }



    /*
     * ---------------------------------------------------------
     * OLD PERIOD END
     * ---------------------------------------------------------
     */

    @Deprecated
    public LocalDate getPeriodEndDate(
            CycleRegister register,
            int period) {


        LocalDate startDate =
                getPeriodStartDate(
                        register,
                        period
                );


        if (startDate == null) {

            return null;
        }


        return startDate.plusDays(
                PERIOD_DAYS - 1
        );
    }



    /*
     * ---------------------------------------------------------
     * OLD NEXT PERIOD
     * ---------------------------------------------------------
     */

    @Deprecated
    public LocalDate getNextPeriodStartDate(
            CycleRegister register) {


        if (register == null
                || register.getScheduledPlantDate() == null) {

            return null;
        }


        int currentPeriod =
                calculateCurrentPeriod(
                        register
                );


        if (currentPeriod <= 0) {

            return register
                    .getScheduledPlantDate();
        }


        return register
                .getScheduledPlantDate()
                .plusDays(
                        (long)
                        currentPeriod
                        * PERIOD_DAYS
                );
    }
    
    @Transactional
    public CropMonitoring replyByBroker(
            int monitoringId,
            String brokerReply) {

        CropMonitoring monitoring =
                cropMonitoringRepository
                        .findById(monitoringId)
                        .orElseThrow(() ->
                                new IllegalArgumentException(
                                        "ไม่พบรายงานปัญหานี้"
                                )
                        );

        if (brokerReply == null
                || brokerReply.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "กรุณาระบุข้อความตอบกลับ"
            );
        }

        String reply =
                brokerReply.trim();

        if (reply.length() > 1000) {

            throw new IllegalArgumentException(
                    "ข้อความตอบกลับต้องไม่เกิน 1,000 ตัวอักษร"
            );
        }

        monitoring.setBrokerReply(
                reply
        );

        monitoring.setBrokerReplyDate(
                java.time.LocalDateTime.now()
        );

        return cropMonitoringRepository
                .save(monitoring);
    }
}