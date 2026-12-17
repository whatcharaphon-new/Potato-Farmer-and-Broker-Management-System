package com.springboot.dto;

import java.math.BigDecimal;
import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

public class PurchaseOrderForm {

    private int registerId;

    @DateTimeFormat(
        pattern = "yyyy-MM-dd"
    )
    private LocalDate purchaseDate;

    private BigDecimal quantity;
    
    private BigDecimal wasteQuantity;

    public int getRegisterId() {
        return registerId;
    }

    public void setRegisterId(int registerId) {
        this.registerId = registerId;
    }

    public LocalDate getPurchaseDate() {
        return purchaseDate;
    }

    public void setPurchaseDate(
            LocalDate purchaseDate) {

        this.purchaseDate =
                purchaseDate;
    }

    public BigDecimal getQuantity() {
        return quantity;
    }

    public void setQuantity(
            BigDecimal quantity) {

        this.quantity =
                quantity;
    }
    
    public BigDecimal getWasteQuantity() {
        return wasteQuantity;
    }

    public void setWasteQuantity(
            BigDecimal wasteQuantity) {

        this.wasteQuantity =
                wasteQuantity;
    }
}