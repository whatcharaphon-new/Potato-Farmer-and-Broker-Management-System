package com.springboot.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.springboot.model.CropMonitoring;

public interface CropMonitoringRepository
        extends JpaRepository<CropMonitoring, Integer> {


    /*
     * ประวัติทั้งหมดของ register นี้
     */
    List<CropMonitoring>
    findByCycleRegisterRegisterIdOrderByWeekNumberDesc(
            int registerId
    );


    /*
     * ตรวจว่าทำสัปดาห์นี้แล้วหรือยัง
     */
    boolean existsByCycleRegisterRegisterIdAndWeekNumber(
            int registerId,
            int weekNumber
    );


    /*
     * หาเฉพาะสัปดาห์
     */
    Optional<CropMonitoring>
    findByCycleRegisterRegisterIdAndWeekNumber(
            int registerId,
            int weekNumber
    );


    /*
     * ตรวจ ownership
     * ป้องกัน farmer A ไปบันทึก register ของ farmer B
     */
    @Query("""
        SELECT CASE
            WHEN COUNT(cr) > 0 THEN true
            ELSE false
        END
        FROM CycleRegister cr
        JOIN cr.farmlands land
        WHERE cr.registerId = :registerId
          AND land.farmer.farmerId = :farmerId
    """)
    boolean belongsToFarmer(
            @Param("registerId")
            int registerId,

            @Param("farmerId")
            int farmerId
    );
    
    @Query("""
    	    SELECT DISTINCT cm
    	    FROM CropMonitoring cm
    	    LEFT JOIN FETCH cm.images
    	    WHERE cm.cycleRegister.registerId = :registerId
    	    ORDER BY cm.weekNumber DESC
    	""")
    	List<CropMonitoring> findMonitoringWithImages(
    	        @Param("registerId") int registerId
    	);
    
    long countByCycleRegisterRegisterId(int registerId);
}