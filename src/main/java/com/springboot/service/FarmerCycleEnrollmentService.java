package com.springboot.service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.springboot.model.CropCycle;
import com.springboot.model.CycleRegister;
import com.springboot.model.Farmland;
import com.springboot.model.Farmer;
import com.springboot.repository.CycleRegisterRepository;
import com.springboot.repository.FarmlandRepository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

@Service
public class FarmerCycleEnrollmentService {

    private final EntityManager entityManager;
    private final FarmlandRepository farmlandRepository;
    private final CycleRegisterRepository registerRepository;
    private final CycleRegisterService existingRegisterService;

    public FarmerCycleEnrollmentService(EntityManager entityManager,
            FarmlandRepository farmlandRepository,
            CycleRegisterRepository registerRepository,
            CycleRegisterService existingRegisterService) {
        this.entityManager = entityManager;
        this.farmlandRepository = farmlandRepository;
        this.registerRepository = registerRepository;
        this.existingRegisterService = existingRegisterService;
    }


		@Transactional
		public CycleRegister enroll(
		        int farmerId,
		        int cycleId,
		        List<Integer> selectedLandIds) {
		
		    // ตรวจสอบจำนวนแปลงที่เลือก
		    if (selectedLandIds == null
		            || selectedLandIds.isEmpty()
		            || selectedLandIds.size() > 50
		            || selectedLandIds.stream()
		                    .anyMatch(id -> id == null || id <= 0)) {
		
		        throw new IllegalArgumentException(
		                "กรุณาเลือกพื้นที่เพาะปลูกอย่างน้อย 1 แปลง (สูงสุด 50 แปลง)");
		    }
		
		    Set<Integer> uniqueIds = new HashSet<>(selectedLandIds);
		
		    if (uniqueIds.size() != selectedLandIds.size()) {
		        throw new IllegalArgumentException(
		                "มีรายการพื้นที่เพาะปลูกซ้ำในคำขอ");
		    }
		
		    // ดึงรอบเพาะปลูกและล็อกระหว่างลงทะเบียน
		    CropCycle cycle = entityManager.find(
		            CropCycle.class,
		            cycleId,
		            LockModeType.PESSIMISTIC_WRITE
		    );
		
		    if (cycle == null) {
		        throw new IllegalArgumentException("ไม่พบรอบเพาะปลูก");
		    }
		
		    // ใช้วันที่ประเทศไทย
		    LocalDate now = LocalDate.now(
		            java.time.ZoneId.of("Asia/Bangkok")
		    );
		
		    // ตรวจสอบสถานะรอบ
		    if (!"OPEN".equalsIgnoreCase(cycle.getStatus())) {
		        throw new IllegalStateException(
		                "รอบนี้ไม่ได้อยู่ในสถานะเปิดรับสมัคร");
		    }
		
		    // ตรวจสอบว่ากำหนดวันเปิดและปิดครบหรือไม่
		    if (cycle.getOpenRegDate() == null
		            || cycle.getEndRegDate() == null) {
		        throw new IllegalStateException(
		                "รอบนี้ยังไม่ได้กำหนดวันเปิดและปิดรับสมัคร");
		    }
		
		    // ยังไม่ถึงวันเปิดรับสมัคร
		    if (now.isBefore(cycle.getOpenRegDate())) {
		        throw new IllegalStateException(
		                "รอบนี้ยังไม่ถึงวันเปิดรับสมัคร เริ่มวันที่ "
		                        + cycle.getOpenRegDate());
		    }
		
		    // เลยวันปิดรับสมัคร
		    if (now.isAfter(cycle.getEndRegDate())) {
		        throw new IllegalStateException(
		                "รอบนี้ปิดรับสมัครแล้ว วันที่ "
		                        + cycle.getEndRegDate());
		    }
		
		    // ตรวจสอบว่าลงทะเบียนรอบนี้แล้วหรือยัง
		    if (existingRegisterService.alreadyRegistered(
		            cycleId, farmerId)) {
		
		        throw new IllegalStateException(
		                "คุณได้ลงทะเบียนรอบนี้แล้ว");
		    }
		
		    // ตรวจสอบจำนวนผู้สมัคร
		    if (existingRegisterService.countFarmersByCycleId(cycleId)
		            >= cycle.getMaxpeople()) {
		
		        throw new IllegalStateException(
		                "จำนวนผู้สมัครเต็มแล้ว");
		    }
		
		    // ดึงและล็อกข้อมูลเกษตรกร
		    Farmer farmer = entityManager.find(
		            Farmer.class,
		            farmerId,
		            LockModeType.PESSIMISTIC_WRITE
		    );
		
		    if (farmer == null) {
		        throw new IllegalArgumentException(
		                "ไม่พบข้อมูลเกษตรกร");
		    }
		
		    // ดึงเฉพาะพื้นที่ที่เป็นของเกษตรกรคนนี้
		    List<Farmland> lands =
		            farmlandRepository.findOwnedByIdsForUpdate(
		                    farmerId,
		                    uniqueIds
		            );
		
		    if (lands.size() != uniqueIds.size()) {
		        throw new IllegalArgumentException(
		                "มีพื้นที่ที่ไม่พบหรือไม่ใช่ของคุณ");
		    }
		
		    // ตรวจสอบเลขโฉนดซ้ำและช่วงเวลาปลูก
		    Set<String> deedNumbers = new HashSet<>();
		
		    for (Farmland land : lands) {
		
		        String normalizedDeed =
		                FarmerFarmlandManagementService.normalizeDeed(
		                        land.getTitleDeedNo()
		                );
		
		        if (!deedNumbers.add(normalizedDeed)) {
		            throw new IllegalStateException(
		                    "มีเลขโฉนดซ้ำกันในรายการแปลงที่เลือก");
		        }
		
		        // ป้องกันเลขโฉนดซ้ำภายในรอบเดียวกัน
		        if (existingRegisterService.isTitleDeedUsedInCycle(
		                cycleId,
		                land.getTitleDeedNo())) {
		
		            throw new IllegalStateException(
		                    "เลขโฉนด "
		                            + land.getTitleDeedNo()
		                            + " ถูกใช้ในรอบนี้แล้ว");
		        }
		
		        // ตรวจสอบช่วงเวลาเพาะปลูกทับซ้อน
		        validateNoOverlappingActiveCycle(
		                farmerId,
		                land,
		                cycle
		        );
		    }
		
		    // สร้างการลงทะเบียนใหม่
		    CycleRegister register = new CycleRegister();
		
		    register.setCycle(cycle);
		    register.setRegisterDate(now);
		    register.setRegStatus("PENDING");
		    register.setFarmlands(new ArrayList<>(lands));
		
		    register = registerRepository.saveAndFlush(register);
		
		    // เชื่อมพื้นที่เพาะปลูกกับการลงทะเบียน
		    // Farmland เป็น owning side ของ Many-to-Many
		    for (Farmland land : lands) {
		
		        if (land.getCycleRegisters() == null) {
		            land.setCycleRegisters(new ArrayList<>());
		        }
		
		        land.getCycleRegisters().add(register);
		    }
		
		    farmlandRepository.saveAllAndFlush(lands);
		
		    return register;
		}


    private void validateNoOverlappingActiveCycle(int farmerId, Farmland selected, CropCycle requested) {
        LocalDate requestedStart = requested.getPlantDate();
        LocalDate requestedEnd = requested.getEndHarvestDate() != null
                ? requested.getEndHarvestDate() : requested.getHarvestDate();
        if (requestedStart == null || requestedEnd == null || requestedEnd.isBefore(requestedStart)) {
            throw new IllegalStateException("ช่วงเวลาเพาะปลูกของรอบนี้ไม่ถูกต้อง");
        }

       
        for (Farmland related : farmlandRepository.findByFarmerFarmerId(farmerId)) {
            if (!FarmerFarmlandManagementService.normalizeDeed(related.getTitleDeedNo())
                    .equals(FarmerFarmlandManagementService.normalizeDeed(selected.getTitleDeedNo()))) continue;

            for (CycleRegister previous : registerRepository
                    .findByFarmlandLandIdOrderByRegisterDateDesc(related.getLandId())) {
                if (!"PENDING".equalsIgnoreCase(previous.getRegStatus())
                        && !"APPROVED".equalsIgnoreCase(previous.getRegStatus())) continue;
                CropCycle formerCycle = previous.getCycle();
                if (formerCycle == null || formerCycle.getCyleId() == requested.getCyleId()
                        || "CANCEL".equalsIgnoreCase(formerCycle.getStatus())) continue;

                LocalDate formerStart = previous.getScheduledPlantDate() != null
                        ? previous.getScheduledPlantDate() : formerCycle.getPlantDate();
                LocalDate formerEnd = formerCycle.getEndHarvestDate() != null
                        ? formerCycle.getEndHarvestDate()
                        : (previous.getScheduledHarvestDate() != null
                           ? previous.getScheduledHarvestDate() : formerCycle.getHarvestDate());
                if (formerStart != null && formerEnd != null
                        && !formerStart.isAfter(requestedEnd)
                        && !requestedStart.isAfter(formerEnd)) {
                    throw new IllegalStateException("แปลงโฉนด " + selected.getTitleDeedNo()
                            + " มีช่วงปลูกทับซ้อนกับรอบ " + formerCycle.getCycleName());
                }
            }
        }
    }
}
