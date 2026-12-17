package com.springboot.model;

import jakarta.persistence.*;

@Entity
@Table(name = "item_requisition_image")
public class ItemRequisitionImage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int imageId;

    @Column(nullable = false, length = 255)
    private String imagePath;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "requisition_id", nullable = false)
    private ItemRequisition requisition;


    public ItemRequisitionImage() {
    }


    public int getImageId() {
        return imageId;
    }


    public void setImageId(int imageId) {
        this.imageId = imageId;
    }


    public String getImagePath() {
        return imagePath;
    }


    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }


    public ItemRequisition getRequisition() {
        return requisition;
    }


    public void setRequisition(
            ItemRequisition requisition) {

        this.requisition = requisition;
    }
}