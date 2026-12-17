package com.springboot.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.springboot.model.ItemRequisitionImage;

public interface ItemRequisitionImageRepository
        extends JpaRepository<ItemRequisitionImage, Integer> {


    List<ItemRequisitionImage>
            findByRequisitionRequisitionIdOrderByImageIdAsc(
                    int requisitionId
            );


    long countByRequisitionRequisitionId(
            int requisitionId
    );
}