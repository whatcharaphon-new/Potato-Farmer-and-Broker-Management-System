package com.springboot.dto;

import java.math.BigDecimal;

public class BrokerInputAllocationSummaryDTO {

    private String itemName;

    private String itemType;

    private String unit;

    private int totalQty;

    private BigDecimal unitPrice =
            BigDecimal.ZERO;

    private BigDecimal totalAmount =
            BigDecimal.ZERO;


    public BrokerInputAllocationSummaryDTO() {
    }


    public String getItemName() {
        return itemName;
    }

    public void setItemName(String itemName) {
        this.itemName = itemName;
    }


    public String getItemType() {
        return itemType;
    }

    public void setItemType(String itemType) {
        this.itemType = itemType;
    }


    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }


    public int getTotalQty() {
        return totalQty;
    }

    public void setTotalQty(int totalQty) {
        this.totalQty = totalQty;
    }


    public BigDecimal getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(
            BigDecimal unitPrice) {

        this.unitPrice =
                unitPrice;
    }


    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(
            BigDecimal totalAmount) {

        this.totalAmount =
                totalAmount;
    }
}