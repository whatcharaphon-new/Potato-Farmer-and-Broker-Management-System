
package com.springboot.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.springboot.model.CropCycle;
import com.springboot.repository.CropCycleRepository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;

@Service
public class CropCycleService {

    @Autowired
    private CropCycleRepository cropCycleRepository;

    @PersistenceContext
    private EntityManager entityManager;

    public List<CropCycle> findAll() {
        return cropCycleRepository.findAll();
    }

    public List<CropCycle> sortByName() {
        return cropCycleRepository.findAllByOrderByCycleNameAsc();
    }

    public List<CropCycle> sortByDate() {
        return cropCycleRepository.findAllByOrderByOpenRegDateDesc();
    }

    public List<CropCycle> sortByStatus() {
        return cropCycleRepository.findAllByOrderByStatusAsc();
    }

    public void delete(Integer id) {
        cropCycleRepository.deleteById(id);
    }

    public CropCycle save(CropCycle cycle) {
        return cropCycleRepository.save(cycle);
    }

    public List<CropCycle> findAllOrderByName() {
        return cropCycleRepository.findAllByOrderByCycleNameAsc();
    }

    public List<CropCycle> findAllOrderByStatus() {
        return cropCycleRepository.findAllByOrderByStatusAsc();
    }

    public List<CropCycle> findAllOrderByDate() {
        return cropCycleRepository.findAllByOrderByOpenRegDateDesc();
    }

    public List<CropCycle> getOpenCycles() {
        return cropCycleRepository.findByStatus("OPEN");
    }

    public List<CropCycle> searchOpenCycles(String keyword) {
        return cropCycleRepository
                .findByStatusAndCycleNameContainingIgnoreCase(
                        "OPEN", keyword);
    }

    public Optional<CropCycle> findById(int cycleId) {
        return cropCycleRepository.findById(cycleId);
    }

    @Transactional
    public void deleteCascade(int cycleId) {

        // ตรวจสอบว่ามีรอบเพาะปลูกอยู่จริง
        CropCycle cycle = cropCycleRepository.findById(cycleId)
                .orElseThrow(() ->
                        new IllegalArgumentException(
                                "ไม่พบรอบการเพาะปลูก"
                        )
                );

        /* =================================================
         * 1. Monitoring Images
         * ลบรูปภาพรายงานปัญหา
         * ================================================= */
        entityManager.createNativeQuery("""
            DELETE cmi
            FROM crop_monitoring_image cmi
            JOIN crop_monitoring cm
                ON cmi.monitoring_id = cm.monitoring_id
            JOIN cycle_register cr
                ON cm.register_id = cr.registerId
            WHERE cr.cycle_id = :cycleId
        """)
        .setParameter("cycleId", cycleId)
        .executeUpdate();

        /* =================================================
         * 2. Crop Monitoring
         * ลบรายงานปัญหาของเกษตรกร
         * ================================================= */
        entityManager.createNativeQuery("""
            DELETE cm
            FROM crop_monitoring cm
            JOIN cycle_register cr
                ON cm.register_id = cr.registerId
            WHERE cr.cycle_id = :cycleId
        """)
        .setParameter("cycleId", cycleId)
        .executeUpdate();

        /* =================================================
         * 3. Item Requisition Details
         * ลบรายละเอียดรายการในใบเบิก
         * ================================================= */
        entityManager.createNativeQuery("""
            DELETE ird
            FROM item_requisition_detail ird
            JOIN item_requisition ir
                ON ird.requisition_id = ir.requisitionId
            JOIN cycle_register cr
                ON ir.register_id = cr.registerId
            WHERE cr.cycle_id = :cycleId
        """)
        .setParameter("cycleId", cycleId)
        .executeUpdate();

        /* =================================================
         * 4. Item Requisition
         * ลบใบเบิกทั้งหมดของรอบ
         * ================================================= */
        entityManager.createNativeQuery("""
            DELETE ir
            FROM item_requisition ir
            JOIN cycle_register cr
                ON ir.register_id = cr.registerId
            WHERE cr.cycle_id = :cycleId
        """)
        .setParameter("cycleId", cycleId)
        .executeUpdate();

        /* =================================================
         * 5. Purchase Order
         * ลบข้อมูลการรับซื้อผลผลิต
         * ================================================= */
        entityManager.createNativeQuery("""
            DELETE po
            FROM purchase_order po
            JOIN cycle_register cr
                ON po.register_id = cr.registerId
            WHERE cr.cycle_id = :cycleId
        """)
        .setParameter("cycleId", cycleId)
        .executeUpdate();

        /* =================================================
         * 6. Sale
         * ลบข้อมูลการขายผลผลิตของรอบ
         * แก้ปัญหา Foreign Key ระหว่าง Sale กับ CropCycle
         * ================================================= */
        entityManager.createNativeQuery("""
            DELETE FROM sale
            WHERE cycle_id = :cycleId
        """)
        .setParameter("cycleId", cycleId)
        .executeUpdate();

        /* =================================================
         * 7. Farmland <-> CycleRegister
         * ลบเฉพาะความสัมพันธ์ระหว่างแปลงกับการลงทะเบียน
         * ไม่ลบข้อมูลแปลงที่ดินของเกษตรกร
         * ================================================= */
        entityManager.createNativeQuery("""
            DELETE fcr
            FROM farmland_cycle_register fcr
            JOIN cycle_register cr
                ON fcr.register_id = cr.registerId
            WHERE cr.cycle_id = :cycleId
        """)
        .setParameter("cycleId", cycleId)
        .executeUpdate();

        /* =================================================
         * 8. Cycle Register
         * ลบข้อมูลการลงทะเบียนของเกษตรกรในรอบ
         * ================================================= */
        entityManager.createNativeQuery("""
            DELETE FROM cycle_register
            WHERE cycle_id = :cycleId
        """)
        .setParameter("cycleId", cycleId)
        .executeUpdate();

        /* =================================================
         * 9. Crop Cycle
         * ลบรอบเพาะปลูกหลังลบข้อมูลที่เกี่ยวข้องแล้ว
         * ================================================= */
        cropCycleRepository.delete(cycle);

        // ส่งคำสั่งลบไปยังฐานข้อมูล
        entityManager.flush();

        // ล้างข้อมูลค้างใน Persistence Context
        entityManager.clear();
    }
}
