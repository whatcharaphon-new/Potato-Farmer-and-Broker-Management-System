package com.springboot.dto;

import org.springframework.web.multipart.MultipartFile;

public class CropMonitoringForm {

    private int registerId;

    private String fieldCondition;

    private String problemType;

    private String otherProblem;

    private String note;

    private MultipartFile[] images;


    public int getRegisterId() {
        return registerId;
    }

    public void setRegisterId(
            int registerId) {

        this.registerId =
                registerId;
    }


    public String getFieldCondition() {
        return fieldCondition;
    }

    public void setFieldCondition(
            String fieldCondition) {

        this.fieldCondition =
                fieldCondition;
    }


    public String getProblemType() {
        return problemType;
    }

    public void setProblemType(
            String problemType) {

        this.problemType =
                problemType;
    }


    public String getOtherProblem() {
        return otherProblem;
    }

    public void setOtherProblem(
            String otherProblem) {

        this.otherProblem =
                otherProblem;
    }


    public String getNote() {
        return note;
    }

    public void setNote(
            String note) {

        this.note =
                note;
    }


    public MultipartFile[] getImages() {
        return images;
    }

    public void setImages(
            MultipartFile[] images) {

        this.images =
                images;
    }
}