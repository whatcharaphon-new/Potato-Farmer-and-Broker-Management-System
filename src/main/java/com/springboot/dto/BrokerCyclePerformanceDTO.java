package com.springboot.dto;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import com.springboot.model.CropCycle;

public class BrokerCyclePerformanceDTO {

    /*
     * =========================================================
     * CYCLE
     * =========================================================
     */

    private CropCycle cycle;


    /*
     * =========================================================
     * FARMER
     * =========================================================
     */

    private int approvedFarmerCount;

    private int performanceFarmerCount;

    private int purchaseCoveragePercent;


    /*
     * =========================================================
     * PURCHASE
     * =========================================================
     */

    private int purchaseCount;

    private BigDecimal totalGrossQuantity =
            BigDecimal.ZERO;

    private BigDecimal totalWasteQuantity =
            BigDecimal.ZERO;

    private BigDecimal totalNetQuantity =
            BigDecimal.ZERO;


    /*
     * =========================================================
     * FINANCIAL
     * =========================================================
     */

    private BigDecimal totalRevenue =
            BigDecimal.ZERO;

    private BigDecimal totalCost =
            BigDecimal.ZERO;

    private BigDecimal netIncome =
            BigDecimal.ZERO;

    private BigDecimal profitMargin =
            BigDecimal.ZERO;


    /*
     * =========================================================
     * STATUS
     * =========================================================
     */

    private boolean hasPerformance;

    /*
     * NO_DATA
     * PROFIT
     * LOSS
     * BREAK_EVEN
     */
    private String performanceStatus;
    
    private List<BrokerInputAllocationSummaryDTO>
    inputAllocationSummaries =
            new ArrayList<>();


	private BigDecimal totalSeedCost =
	    BigDecimal.ZERO;
	
	
	private BigDecimal totalFertilizerCost =
	    BigDecimal.ZERO;
	
	
	private BigDecimal totalInputAllocationCost =
	    BigDecimal.ZERO;
	
	private BigDecimal totalAdditionalRequisitionCost =
	        BigDecimal.ZERO;


    public BigDecimal getTotalAdditionalRequisitionCost() {
		return totalAdditionalRequisitionCost;
	}


	public void setTotalAdditionalRequisitionCost(BigDecimal totalAdditionalRequisitionCost) {
		this.totalAdditionalRequisitionCost = totalAdditionalRequisitionCost;
	}


	public BrokerCyclePerformanceDTO() {
    }


    public CropCycle getCycle() {
        return cycle;
    }

    public void setCycle(CropCycle cycle) {
        this.cycle = cycle;
    }


    public int getApprovedFarmerCount() {
        return approvedFarmerCount;
    }

    public void setApprovedFarmerCount(
            int approvedFarmerCount) {

        this.approvedFarmerCount =
                approvedFarmerCount;
    }


    public int getPerformanceFarmerCount() {
        return performanceFarmerCount;
    }

    public void setPerformanceFarmerCount(
            int performanceFarmerCount) {

        this.performanceFarmerCount =
                performanceFarmerCount;
    }


    public int getPurchaseCoveragePercent() {
        return purchaseCoveragePercent;
    }

    public void setPurchaseCoveragePercent(
            int purchaseCoveragePercent) {

        this.purchaseCoveragePercent =
                purchaseCoveragePercent;
    }


    public int getPurchaseCount() {
        return purchaseCount;
    }

    public void setPurchaseCount(
            int purchaseCount) {

        this.purchaseCount =
                purchaseCount;
    }


    public BigDecimal getTotalGrossQuantity() {
        return totalGrossQuantity;
    }

    public void setTotalGrossQuantity(
            BigDecimal totalGrossQuantity) {

        this.totalGrossQuantity =
                totalGrossQuantity;
    }


    public BigDecimal getTotalWasteQuantity() {
        return totalWasteQuantity;
    }

    public void setTotalWasteQuantity(
            BigDecimal totalWasteQuantity) {

        this.totalWasteQuantity =
                totalWasteQuantity;
    }


    public BigDecimal getTotalNetQuantity() {
        return totalNetQuantity;
    }

    public void setTotalNetQuantity(
            BigDecimal totalNetQuantity) {

        this.totalNetQuantity =
                totalNetQuantity;
    }


    public BigDecimal getTotalRevenue() {
        return totalRevenue;
    }

    public void setTotalRevenue(
            BigDecimal totalRevenue) {

        this.totalRevenue =
                totalRevenue;
    }


    public BigDecimal getTotalCost() {
        return totalCost;
    }

    public void setTotalCost(
            BigDecimal totalCost) {

        this.totalCost =
                totalCost;
    }


    public BigDecimal getNetIncome() {
        return netIncome;
    }

    public void setNetIncome(
            BigDecimal netIncome) {

        this.netIncome =
                netIncome;
    }


    public BigDecimal getProfitMargin() {
        return profitMargin;
    }

    public void setProfitMargin(
            BigDecimal profitMargin) {

        this.profitMargin =
                profitMargin;
    }


    public boolean isHasPerformance() {
        return hasPerformance;
    }

    public void setHasPerformance(
            boolean hasPerformance) {

        this.hasPerformance =
                hasPerformance;
    }


    public String getPerformanceStatus() {
        return performanceStatus;
    }

    public void setPerformanceStatus(
            String performanceStatus) {

        this.performanceStatus =
                performanceStatus;
    }


	public List<BrokerInputAllocationSummaryDTO> getInputAllocationSummaries() {
		return inputAllocationSummaries;
	}


	public void setInputAllocationSummaries(List<BrokerInputAllocationSummaryDTO> inputAllocationSummaries) {
		this.inputAllocationSummaries = inputAllocationSummaries;
	}


	public BigDecimal getTotalSeedCost() {
		return totalSeedCost;
	}


	public void setTotalSeedCost(BigDecimal totalSeedCost) {
		this.totalSeedCost = totalSeedCost;
	}


	public BigDecimal getTotalFertilizerCost() {
		return totalFertilizerCost;
	}


	public void setTotalFertilizerCost(BigDecimal totalFertilizerCost) {
		this.totalFertilizerCost = totalFertilizerCost;
	}


	public BigDecimal getTotalInputAllocationCost() {
		return totalInputAllocationCost;
	}


	public void setTotalInputAllocationCost(BigDecimal totalInputAllocationCost) {
		this.totalInputAllocationCost = totalInputAllocationCost;
	}
    
    
}