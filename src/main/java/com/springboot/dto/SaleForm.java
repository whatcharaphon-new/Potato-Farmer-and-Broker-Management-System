package com.springboot.dto;

import java.math.BigDecimal;
import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

public class SaleForm {

    private int cycleId;
    private BigDecimal qty;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate saleDate;
    private BigDecimal salePrice;


    public int getCycleId() {
        return cycleId;
    }

    public void setCycleId(int cycleId) {
        this.cycleId = cycleId;
    }


    public LocalDate getSaleDate() {
        return saleDate;
    }

    public void setSaleDate(LocalDate saleDate) {
        this.saleDate = saleDate;
    }


    public BigDecimal getSalePrice() {
        return salePrice;
    }

    public void setSalePrice(BigDecimal salePrice) {
        this.salePrice = salePrice;
    }
    


	public BigDecimal getQty() {
	    return qty;
	}
	
	public void setQty(BigDecimal qty) {
	    this.qty = qty;
	}

}