package com.springboot.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.springboot.model.CropCycle;

import jakarta.persistence.LockModeType;

public interface CropCycleRepository
	extends JpaRepository<CropCycle,Integer>{
	
	List<CropCycle> findAllByOrderByCycleNameAsc();
	
	List<CropCycle> findAllByOrderByCyleIdDesc();
	
	List<CropCycle> findAllByOrderByOpenRegDateDesc();
	
	List<CropCycle> findAllByOrderByStatusAsc();
	
    List<CropCycle> findByStatus(String status);

	
	List<CropCycle> findByStatusAndCycleNameContainingIgnoreCase(
            String status,
            String cycleName);
	

	@Lock(LockModeType.PESSIMISTIC_WRITE)
	@Query("""
	    SELECT c
	    FROM CropCycle c
	    WHERE c.cyleId = :cycleId
	""")
	Optional<CropCycle> findForSaleUpdate(
	        @Param("cycleId") int cycleId
	);

}