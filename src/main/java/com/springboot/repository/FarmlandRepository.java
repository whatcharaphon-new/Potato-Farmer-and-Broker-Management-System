
package com.springboot.repository;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.springboot.model.Farmland;

import jakarta.persistence.LockModeType;

public interface FarmlandRepository
        extends JpaRepository<Farmland, Integer> {

    // ดึงพื้นที่ทั้งหมดของเกษตรกร
    List<Farmland> findByFarmerFarmerId(int farmerId);

    // ดึงพื้นที่ เรียงจากใหม่ไปเก่า
    List<Farmland> findByFarmerFarmerIdOrderByLandIdDesc(
            int farmerId);

    // ตรวจสอบว่าแปลงเป็นของเกษตรกรหรือไม่
    Optional<Farmland> findByLandIdAndFarmerFarmerId(
            int landId,
            int farmerId);

    // ดึงพื้นที่ตามเกษตรกรและรอบ
    @Query("""
        SELECT DISTINCT f
        FROM Farmland f
        JOIN f.cycleRegisters cr
        WHERE f.farmer.farmerId = :farmerId
          AND cr.cycle.cyleId = :cycleId
    """)
    List<Farmland> findByFarmerIdAndCycleId(
            @Param("farmerId") int farmerId,
            @Param("cycleId") int cycleId);

    // ดึงพื้นที่ตาม Register ID
    List<Farmland> findByCycleRegistersRegisterId(
            int registerId);

    // ล็อกแปลงหนึ่งแปลงระหว่างแก้ไข
    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("""
        SELECT f
        FROM Farmland f
        WHERE f.landId = :landId
          AND f.farmer.farmerId = :farmerId
    """)
    Optional<Farmland> findOwnedForUpdate(
            @Param("landId") int landId,
            @Param("farmerId") int farmerId);

    // ล็อกหลายแปลงระหว่างลงทะเบียน
    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("""
        SELECT f
        FROM Farmland f
        WHERE f.farmer.farmerId = :farmerId
          AND f.landId IN :landIds
        ORDER BY f.landId ASC
    """)
    List<Farmland> findOwnedByIdsForUpdate(
            @Param("farmerId") int farmerId,
            @Param("landIds") Collection<Integer> landIds);
    

	@Query("""
	    SELECT f
	    FROM Farmland f
	    WHERE f.farmer.farmerId = :farmerId
	    ORDER BY
	        CASE WHEN f.createdAt IS NULL THEN 1 ELSE 0 END ASC,
	        f.createdAt DESC,
	        f.landId DESC
	""")
	List<Farmland> findByFarmerOrderByCreatedAtDesc(
	        @Param("farmerId") int farmerId
	);

}
