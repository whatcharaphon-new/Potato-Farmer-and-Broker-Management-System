	
package com.springboot.controller;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.springboot.dto.FarmerCycleHistoryDetailDTO;
import com.springboot.model.CropCycle;
import com.springboot.model.CropMonitoring;
import com.springboot.model.CycleRegister;
import com.springboot.model.Farmer;
import com.springboot.model.Farmland;
import com.springboot.model.ItemRequisition;
import com.springboot.model.PurchaseOrder;
import com.springboot.repository.ItemRequisitionRepository;
import com.springboot.service.CropMonitoringService;
import com.springboot.service.CycleRegisterService;
import com.springboot.service.FarmerCycleHistoryDetailService;
import com.springboot.service.FarmerService;
import com.springboot.service.FarmlandService;
import com.springboot.service.ItemRequisitionService;
import com.springboot.service.PurchaseOrderService;

import jakarta.servlet.http.HttpSession;

@Controller
public class BrokerFarmerHistoryController {

    private final FarmerService farmerService;
    private final CycleRegisterService cycleRegisterService;
    private final FarmlandService farmlandService;
    private final ItemRequisitionRepository itemRequisitionRepository;
    private final ItemRequisitionService itemRequisitionService;
    private final CropMonitoringService cropMonitoringService;
    private final PurchaseOrderService purchaseOrderService;
    private final FarmerCycleHistoryDetailService historyDetailService;

    public BrokerFarmerHistoryController(
            FarmerService farmerService,
            CycleRegisterService cycleRegisterService,
            FarmlandService farmlandService,
            ItemRequisitionRepository itemRequisitionRepository,
            ItemRequisitionService itemRequisitionService,
            CropMonitoringService cropMonitoringService,
            PurchaseOrderService purchaseOrderService,
            FarmerCycleHistoryDetailService historyDetailService) {

        this.farmerService = farmerService;
        this.cycleRegisterService = cycleRegisterService;
        this.farmlandService = farmlandService;
        this.itemRequisitionRepository = itemRequisitionRepository;
        this.itemRequisitionService = itemRequisitionService;
        this.cropMonitoringService = cropMonitoringService;
        this.purchaseOrderService = purchaseOrderService;
        this.historyDetailService = historyDetailService;
    }


	@GetMapping("/broker/farmer/{farmerId}/history")
	public ModelAndView historyList(
	        @PathVariable("farmerId") int farmerId,
	        @RequestParam(name = "fromCycleId", required = false)
	        Integer fromCycleId,
	        HttpSession session) {
	
	    if (session.getAttribute("brokerId") == null) {
	        return new ModelAndView("redirect:/broker/login");
	    }
	
	    Farmer farmer = farmerService.findById(farmerId)
	            .orElse(null);
	
	    if (farmer == null) {
	        return new ModelAndView("redirect:/broker/cycles");
	    }
	
	    List<CycleRegister> allRegistrations =
	            cycleRegisterService.findByFarmerId(farmerId);
	
	    List<CycleRegister> registers = new ArrayList<>();
	
	    if (allRegistrations != null) {
	        for (CycleRegister reg : allRegistrations) {
	            if (isCompletedApprovedRegistration(reg)) {
	                registers.add(reg);
	            }
	        }
	    }
	
	    registers.sort(
	            Comparator.comparing(
	                    CycleRegister::getRegisterDate,
	                    Comparator.nullsFirst(
	                            Comparator.naturalOrder()
	                    )
	            )
	            .thenComparingInt(CycleRegister::getRegisterId)
	            .reversed()
	    );
	
	    Map<Integer, Integer> landCounts = new HashMap<>();
	
	    Map<Integer, BigDecimal> areasInSquareWah =
	            new HashMap<>();
	
	    Map<Integer, BigDecimal> netProductionByRegisterId =
	            new HashMap<>();
	
	    Map<Integer, Boolean> hasPurchasesByRegisterId =
	            new HashMap<>();
	
	    for (CycleRegister reg : registers) {
	
	        int registerId = reg.getRegisterId();
	
	
	        List<Farmland> lands =
	                farmlandService.findByRegisterId(registerId);
	
	        if (lands == null) {
	            lands = new ArrayList<>();
	        }
	
	        landCounts.put(registerId, lands.size());
	
	        BigDecimal totalArea = BigDecimal.ZERO;
	
	        for (Farmland land : lands) {
	
	            if (land == null) {
	                continue;
	            }
	
	            totalArea = totalArea
	                    .add(
	                            zero(land.getRai())
	                                    .multiply(BigDecimal.valueOf(400))
	                    )
	                    .add(
	                            zero(land.getNgan())
	                                    .multiply(BigDecimal.valueOf(100))
	                    )
	                    .add(zero(land.getSqureWah()));
	        }
	
	        areasInSquareWah.put(registerId, totalArea);
	
	        List<PurchaseOrder> purchases =
	                purchaseOrderService.findByRegisterId(registerId);
	
	        BigDecimal totalNetProduction = BigDecimal.ZERO;
	
	        boolean hasPurchase =
	                purchases != null && !purchases.isEmpty();
	
	        if (purchases != null) {
	
	            for (PurchaseOrder purchase : purchases) {
	
	                if (purchase == null) {
	                    continue;
	                }
	
	                BigDecimal netQuantity =
	                        zero(purchase.getNetQuantity());
	
	                totalNetProduction =
	                        totalNetProduction.add(netQuantity);
	            }
	        }
	
	        netProductionByRegisterId.put(
	                registerId,
	                totalNetProduction
	        );
	
	        hasPurchasesByRegisterId.put(
	                registerId,
	                hasPurchase
	        );
	    }
	
	
	    ModelAndView mav =
	            new ModelAndView("broker_farmer_history_list");
	    mav.addObject("farmer", farmer);
	    mav.addObject("registers", registers);
	    mav.addObject("total", registers.size());
	    mav.addObject("landCounts", landCounts);
	    mav.addObject("areasInSquareWah", areasInSquareWah);
	    mav.addObject("netProductionByRegisterId",netProductionByRegisterId
	    );
	
	    mav.addObject(
	            "hasPurchasesByRegisterId",
	            hasPurchasesByRegisterId
	    );
	
	    mav.addObject("fromCycleId", fromCycleId);
	
	    return mav;
	}


    @GetMapping("/broker/farmer/{farmerId}/history/{registerId}")
    public ModelAndView historyDetail(
            @PathVariable("farmerId") int farmerId,
            @PathVariable("registerId") int registerId,
            @RequestParam(
                    name = "tab",
                    required = false,
                    defaultValue = "overview"
            ) String tab,
            @RequestParam(
                    name = "fromCycleId",
                    required = false
            ) Integer fromCycleId,
            HttpSession session) {

        if (session.getAttribute("brokerId") == null) {
            return new ModelAndView("redirect:/broker/login");
        }

        Farmer farmer = farmerService.findById(farmerId)
                .orElse(null);

        if (farmer == null) {
            return new ModelAndView("redirect:/broker/cycles");
        }

        // ตรวจสอบว่า Register เป็นของเกษตรกรคนนี้จริง
        CycleRegister register =
                cycleRegisterService.findByFarmerId(farmerId)
                        .stream()
                        .filter(r -> r != null
                                && r.getRegisterId() == registerId)
                        .findFirst()
                        .orElse(null);

        if (!isCompletedApprovedRegistration(register)) {

            return new ModelAndView(
                    "redirect:/broker/farmer/"
                            + farmerId + "/history"
            );
        }

        CropCycle cycle = register.getCycle();

        List<Farmland> lands =
                farmlandService.findByRegisterId(registerId);

        ItemRequisition initialAllocation =
                itemRequisitionRepository
                        .findByRegisterIdAndTypeWithDetails(
                                registerId,
                                "INITIAL_ALLOCATION"
                        )
                        .orElse(null);

        List<CropMonitoring> monitorings =
                cropMonitoringService.findByRegisterId(registerId);

        if (monitorings == null) {
            monitorings = new ArrayList<>();
        }

        List<ItemRequisition> allRequisitions =
                itemRequisitionService.findFarmerRequisitions(
                        farmerId,
                        registerId,
                        null
                );

        if (allRequisitions == null) {
            allRequisitions = new ArrayList<>();
        }

        List<ItemRequisition> requisitions =
                allRequisitions.stream()
                        .filter(Objects::nonNull)
                        .filter(r -> r.getRequisitionType() == null
                                || !"INITIAL_ALLOCATION"
                                        .equalsIgnoreCase(
                                                String.valueOf(
                                                        r.getRequisitionType()
                                                )
                                        ))
                        .collect(Collectors.toList());

        List<PurchaseOrder> purchases =
                purchaseOrderService.findByRegisterId(registerId);

        if (purchases == null) {
            purchases = new ArrayList<>();
        }

        BigDecimal totalPurchaseQuantity =
                purchases.stream()
                        .map(PurchaseOrder::getNetQuantity)
                        .filter(Objects::nonNull)
                        .reduce(BigDecimal.ZERO, BigDecimal::add);

        BigDecimal totalPurchaseRevenue =
                purchases.stream()
                        .map(PurchaseOrder::getTotalPrice)
                        .filter(Objects::nonNull)
                        .reduce(BigDecimal.ZERO, BigDecimal::add);

        boolean hasPerformance = !purchases.isEmpty();

        FarmerCycleHistoryDetailDTO performance =
                hasPerformance
                        ? historyDetailService.buildDetail(register)
                        : null;

        String performanceStatus = "NO_DATA";

        if (performance != null) {

            int sign = zero(
                    performance.getNetIncome()
            ).signum();

            performanceStatus =
                    sign > 0 ? "PROFIT"
                    : sign < 0 ? "LOSS"
                    : "BREAK_EVEN";
        }

        LocalDate growingStartDate =
                register.getScheduledPlantDate();

        LocalDate harvestStartDate =
                register.getScheduledHarvestDate();

        LocalDate growingEndDate =
                harvestStartDate == null
                        ? null
                        : harvestStartDate.minusDays(1);

        if (growingEndDate != null
                && growingStartDate != null
                && growingEndDate.isBefore(growingStartDate)) {

            growingEndDate = growingStartDate;
        }

        LocalDate harvestEndDate = cycle.getEndHarvestDate();

        if (harvestStartDate != null
                && (harvestEndDate == null
                    || harvestEndDate.isBefore(harvestStartDate))) {

            harvestEndDate = harvestStartDate;
        }

        boolean isApproved =
                "APPROVED".equalsIgnoreCase(
                        register.getRegStatus()
                );

        String activeTab = "overview";

        if (isApproved
                && ("monitoring".equals(tab)
                    || "requisition".equals(tab)
                    || "performance".equals(tab))) {

            activeTab = tab;
        }

        ModelAndView mav =
                new ModelAndView(
                        "broker_farmer_history_detail"
                );

        mav.addObject("farmer", farmer);
        mav.addObject("cycle", cycle);
        mav.addObject("register", register);
        mav.addObject("lands", lands);
        mav.addObject("landCount", lands.size());

        mav.addObject("initialAllocation", initialAllocation);
        mav.addObject("monitorings", monitorings);

        mav.addObject("allRequisitions", allRequisitions);
        mav.addObject("historyReadOnly", true);
        mav.addObject("requisitions", requisitions);

        mav.addObject(
                "requisitionTotal",
                requisitions.size()
        );

        mav.addObject(
                "r9yMnTm4NSzvG9rrwjM2ec8xZgh1cafXH8",
                requisitions.stream()
                        .filter(r -> "SUBMITTED".equalsIgnoreCase(
                                r.getStatus()))
                        .count()
        );

        mav.addObject(
                "requisitionApprovedCount",
                requisitions.stream()
                        .filter(r -> "APPROVED".equalsIgnoreCase(
                                r.getStatus()))
                        .count()
        );

        mav.addObject(
                "requisitionRejectedCount",
                requisitions.stream()
                        .filter(r -> "REJECTED".equalsIgnoreCase(
                                r.getStatus()))
                        .count()
        );

        mav.addObject("purchases", purchases);
        mav.addObject("totalPurchaseQuantity", totalPurchaseQuantity);
        mav.addObject("totalPurchaseRevenue", totalPurchaseRevenue);

        mav.addObject("hasPerformance", hasPerformance);
        mav.addObject("performance", performance);
        mav.addObject("performanceStatus", performanceStatus);

        mav.addObject("growingStartDate", growingStartDate);
        mav.addObject("growingEndDate", growingEndDate);
        mav.addObject("harvestStartDate", harvestStartDate);
        mav.addObject("harvestEndDate", harvestEndDate);

        mav.addObject("activeTab", activeTab);
        mav.addObject("isApproved", isApproved);
        mav.addObject("canAddPurchase", false);

        mav.addObject("replySuccess", false);
        mav.addObject("replyError", null);

        mav.addObject("today", LocalDate.now());
        mav.addObject("fromCycleId", fromCycleId);

        return mav;
    }

    private static boolean isCompletedApprovedRegistration(
            CycleRegister register) {

        if (register == null
                || register.getCycle() == null
                || !"APPROVED".equalsIgnoreCase(
                        register.getRegStatus()
                )) {

            return false;
        }

        String cycleStatus =
                register.getCycle().getStatus();

        return "CLOSE".equalsIgnoreCase(cycleStatus)
                || "COMPLETED".equalsIgnoreCase(cycleStatus);
    }

    private static BigDecimal zero(BigDecimal value) {
        return value == null ? BigDecimal.ZERO : value;
    }
}
