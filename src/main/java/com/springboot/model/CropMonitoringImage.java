package com.springboot.model;

import jakarta.persistence.*;

@Entity
@Table(name = "crop_monitoring_image")
public class CropMonitoringImage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int imageId;

    @Column(nullable = false, length = 255)
    private String imagePath;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "monitoring_id", nullable = false)
    private CropMonitoring monitoring;


    public CropMonitoringImage() {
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

    public CropMonitoring getMonitoring() {
        return monitoring;
    }

    public void setMonitoring(CropMonitoring monitoring) {
        this.monitoring = monitoring;
    }
}