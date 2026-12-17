
package com.springboot.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.springboot.model.Sale;

public interface SaleRepository
        extends JpaRepository<Sale, Integer> {

    List<Sale> findAllByCycleCyleIdOrderBySaleDateDescSaleIdDesc(
            int cycleId
    );

    Optional<Sale> findFirstByCycleCyleIdOrderBySaleDateDescSaleIdDesc(
            int cycleId
    );

    @Deprecated
    default Optional<Sale> findByCycleCyleId(int cycleId) {
        return findFirstByCycleCyleIdOrderBySaleDateDescSaleIdDesc(
                cycleId
        );
    }

    boolean existsByCycleCyleId(int cycleId);
}
