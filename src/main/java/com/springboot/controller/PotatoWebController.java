package com.springboot.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

import javax.management.Notification;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.ModelAndView;

import com.springboot.dto.BrokerRequisitionListDTO;
import com.springboot.dto.CropMonitoringForm;
import com.springboot.dto.FarmerCycleHistoryDTO;
import com.springboot.dto.FarmerCycleHistoryDetailDTO;
import com.springboot.dto.FarmlandDTO;
import com.springboot.dto.PurchaseOrderForm;
import com.springboot.dto.RegisterCycleDTO;
import com.springboot.dto.RegisterLandForm;
import com.springboot.dto.RequisitionDetailFormDTO;
import com.springboot.dto.RequisitionFormDTO;
import com.springboot.dto.SaleForm;
import com.springboot.model.Broker;
import com.springboot.model.CropCycle;
import com.springboot.model.CropMonitoring;
import com.springboot.model.CycleRegister;
import com.springboot.model.Farmer;
import com.springboot.model.FarmerNotification;
import com.springboot.model.Farmland;
import com.springboot.model.ItemRequisition;
import com.springboot.model.ItemRequisitionImage;
import com.springboot.model.PurchaseOrder;
import com.springboot.model.Sale;
import com.springboot.repository.FarmerNotificationRepository;
import com.springboot.repository.ItemRequisitionRepository;
import com.springboot.repository.PurchaseOrderRepository;
import com.springboot.service.BrokerPerformanceDashboardService;
import com.springboot.service.BrokerRequisitionService;
import com.springboot.service.BrokerService;
import com.springboot.service.CropCycleService;
import com.springboot.service.CropMonitoringService;
import com.springboot.service.CycleRegisterService;
import com.springboot.service.FarmerCycleHistoryDetailService;
import com.springboot.service.FarmerCycleHistoryService;
import com.springboot.service.FarmerService;
import com.springboot.service.FarmlandService;
import com.springboot.service.ItemRequisitionImageService;
import com.springboot.service.ItemRequisitionService;
import com.springboot.service.PurchaseOrderService;
import com.springboot.service.SaleService;
import com.springboot.dto.BrokerCyclePerformanceDTO;


import jakarta.servlet.http.HttpSession;
import jakarta.transaction.Transactional;


@Controller
public class PotatoWebController{
	 @Autowired
     private FarmerService farmerService;
	 

	@Autowired
	private PurchaseOrderRepository purchaseOrderRepository;

	 @Autowired
	 private ItemRequisitionImageService itemRequisitionImageService;
	 
	 @Autowired
	 private BrokerService brokerService;
	 
	 @Autowired CropCycleService cropCycleService;
	 
	 @Autowired
	 private FarmlandService farmlandService;
	 
	 @Autowired
	 private CycleRegisterService cycleRegisterService;
	
	 @Autowired
	 private FarmerCycleHistoryService farmerCycleHistoryService;
	 
	 @Autowired
	 private FarmerCycleHistoryDetailService farmerCycleHistoryDetailService;
	 
	 @Autowired
	 private ItemRequisitionService itemRequisitionService;
	 
	 @Autowired
	 private ItemRequisitionRepository itemRequisitionRepository;
	 
	 @Autowired
	 private BrokerRequisitionService brokerRequisitionService;
	 
	 @Autowired
	 private CropMonitoringService cropMonitoringService;
	 
	 @Autowired
	 private  PurchaseOrderService purchaseOrderService;
	 
	 @Autowired
	 private BrokerPerformanceDashboardService brokerPerformanceDashboardService;
	 
	 @Autowired
	 private SaleService saleService;
	 
	 
	   @GetMapping("/broker/login")
	   public String showBrokerLogin() {
	       return "broker_login";
	   }
	   
	   @GetMapping("/")
	   public String websiteHome(){
	       return "homepage";
	   }
	
	   @GetMapping("/farmer/login")
	    public ModelAndView showFarnmerLoginPage() {
	        ModelAndView mav = new ModelAndView("farmer_login");
	        mav.addObject("farmer", new Farmer());
	        return mav;
	    }
	   
	   @GetMapping("/register")
	    public ModelAndView showRegisterPage() {
	        ModelAndView mav = new ModelAndView("register_farmer");
	        mav.addObject("farmer", new Farmer());
	        return mav;
	    }
	   
	   @GetMapping("/broker/home")
	   public ModelAndView showBrokerHome(HttpSession session){
	       if(session.getAttribute("brokerId") == null){
	           return new ModelAndView("redirect:/broker/login");
	       }
	       ModelAndView mav = new ModelAndView("broker_home");
	       mav.addObject("firstname",session.getAttribute("firstname"));
	       mav.addObject("lastname",session.getAttribute("lastname"));
	       return mav;
	   }
	
	   @GetMapping("/broker/cycles")
	   public ModelAndView brokerCycleList(
	           @RequestParam(required = false, defaultValue = "date") String sort,
	           HttpSession session) {

	       if(session.getAttribute("brokerId") == null){
	           return new ModelAndView("redirect:/broker/login");
	       }

	       List<CropCycle> cycles;

	       switch(sort){
	           case "name":
	               cycles = cropCycleService.findAllOrderByName();
	               break;

	           case "status":
	               cycles = cropCycleService.findAllOrderByStatus();
	               break;

	           default:
	               cycles = cropCycleService.findAllOrderByDate();
	               break;
	       }

	       Map<Integer, Long> registeredCount = new HashMap<>();
	       Map<Integer, Integer> percentMap = new HashMap<>();

	       for(CropCycle cycle : cycles){
	           long count = cycleRegisterService.countFarmersByCycleId(cycle.getCyleId());

	           registeredCount.put(cycle.getCyleId(), count);

	           int percent = 0;
	           if(cycle.getMaxpeople() > 0){
	               percent = (int)((count * 100) / cycle.getMaxpeople());
	           }

	           percentMap.put(cycle.getCyleId(), percent);
	       }

	       long openCount = cycles.stream()
	               .filter(c -> "OPEN".equals(c.getStatus()))
	               .count();

	       long progressCount = cycles.stream()
	               .filter(c -> "PROGRESS".equals(c.getStatus()))
	               .count();

	       long closeCount = cycles.stream()
	               .filter(c -> "CLOSE".equals(c.getStatus()))
	               .count();

	       ModelAndView mav = new ModelAndView("broker_list_cycle");

	       mav.addObject("cycles", cycles);
	       mav.addObject("sort", sort);

	       mav.addObject("totalCycle", cycles.size());
	       mav.addObject("openCount", openCount);
	       mav.addObject("progressCount", progressCount);
	       mav.addObject("closeCount", closeCount);

	       mav.addObject("registeredCount", registeredCount);
	       mav.addObject("percentMap", percentMap);

	       return mav;
	   }
	   
	   @GetMapping("/broker/cycle/detail/{cycleId}")
	   @Transactional
	   public ModelAndView brokerCycleDetail(
	           @PathVariable("cycleId") int cycleId,
	           HttpSession session) {

	       if (session.getAttribute("brokerId") == null) {
	           return new ModelAndView("redirect:/broker/login");
	       }

	       CropCycle cycle = cropCycleService.findById(cycleId).orElse(null);
	       if (cycle == null) {
	           return new ModelAndView("redirect:/broker/cycles");
	       }

	       long registered = cycleRegisterService.countFarmersByCycleId(cycleId);
	       long remaining = Math.max(0, cycle.getMaxpeople() - registered);
	       int percent = cycle.getMaxpeople() > 0
	               ? (int) Math.round(registered * 100.0 / cycle.getMaxpeople())
	               : 0;
	       percent = Math.max(0, Math.min(percent, 100));

	    
	       Map<String, Map<String, Object>> costByItem = new java.util.LinkedHashMap<>();
	       List<Map<String, Object>> purchaseDetails = new ArrayList<>();

	       BigDecimal grossPurchaseValue = BigDecimal.ZERO;
	       BigDecimal totalNetQuantity = BigDecimal.ZERO;
	       BigDecimal totalInputAllocationCost = BigDecimal.ZERO;
	       BigDecimal cycleInputCostTotal = BigDecimal.ZERO;
	       BigDecimal recoveredFarmerCost = BigDecimal.ZERO;
	       BigDecimal totalFarmerNetIncome = BigDecimal.ZERO;

	       int approvedFarmerCount = 0;
	       int performanceFarmerCount = 0;

	       List<Farmer> farmersInCycle = cycleRegisterService.findFarmersByCycleId(cycleId);
	       if (farmersInCycle == null) {
	           farmersInCycle = new ArrayList<>();
	       }

	       for (Farmer farmer : farmersInCycle) {
	           if (farmer == null) continue;

	           List<CycleRegister> registers =
	                   cycleRegisterService.findByCycleIdAndFarmerId(cycleId, farmer.getFarmerId());
	           if (registers == null) continue;

	           String farmerFullName = farmer.getFirstname() + " " + farmer.getLastname();

	           for (CycleRegister register : registers) {
	               if (register == null || !"APPROVED".equalsIgnoreCase(register.getRegStatus())) {
	                   continue;
	               }
	               approvedFarmerCount++;
	               BigDecimal registerCost = BigDecimal.ZERO;

	               /* Initial allocation: status need not equal APPROVED.
	                * Registration approval is already verified above.
	                * This is consistent with the farmer detail page. */
	               ItemRequisition initial = itemRequisitionRepository
	                       .findByRegisterIdAndTypeWithDetails(
	                               register.getRegisterId(), "INITIAL_ALLOCATION")
	                       .orElse(null);

	               if (initial != null && initial.getDetails() != null) {
	                   for (var detail : initial.getDetails()) {
	                       if (detail == null || detail.getItem() == null) continue;
	                       String itemType = String.valueOf(detail.getItem().getItemType());
	                       if (!"SEED".equalsIgnoreCase(itemType)
	                               && !"FERTILIZER".equalsIgnoreCase(itemType)) {
	                           continue;
	                       }

	                       BigDecimal amount = detail.getTotalPrice() == null
	                               ? BigDecimal.ZERO : detail.getTotalPrice();
	                       registerCost = registerCost.add(amount);
	                       totalInputAllocationCost = totalInputAllocationCost.add(amount);

	                       // Sum all farmers' allocations of the same item in this cycle.
	                       String itemId = String.valueOf(detail.getItem().getItemId());
	                       String unit = String.valueOf(detail.getItem().getUnit());
	                       String itemKey = "INITIAL|" + itemId + "|" + unit;
	                       Map<String, Object> row = costByItem.get(itemKey);
	                       if (row == null) {
	                           row = new java.util.LinkedHashMap<>();
	                           row.put("costGroup", "INITIAL");
	                           row.put("itemName", detail.getItem().getItemName());
	                           row.put("itemType", String.valueOf(detail.getItem().getItemType()));
	                           row.put("unit", detail.getItem().getUnit());
	                           row.put("qty", BigDecimal.ZERO);
	                           row.put("unitPrice", BigDecimal.ZERO);
	                           row.put("totalAmount", BigDecimal.ZERO);
	                           row.put("distributionCount", 0);
	                           costByItem.put(itemKey, row);
	                       }
	                       Object rawQty = detail.getQty();
	                       BigDecimal itemQty = rawQty == null
	                               ? BigDecimal.ZERO : new BigDecimal(rawQty.toString());
	                       BigDecimal newQty = ((BigDecimal) row.get("qty")).add(itemQty);
	                       BigDecimal newAmount = ((BigDecimal) row.get("totalAmount")).add(amount);
	                       row.put("qty", newQty);
	                       row.put("totalAmount", newAmount);
	                       row.put("distributionCount", ((Integer) row.get("distributionCount")) + 1);
	                       // Price shown is the weighted unit average when historic prices vary.
	                       row.put("unitPrice", newQty.signum() > 0
	                               ? newAmount.divide(newQty, 2, RoundingMode.HALF_UP)
	                               : BigDecimal.ZERO);
	                   }
	               }

	               /* Only approved additional requisitions count as expenses. */
	               List<ItemRequisition> requisitions = itemRequisitionService
	                       .findFarmerRequisitions(
	                               farmer.getFarmerId(), register.getRegisterId(), null);
	               if (requisitions != null) {
	                   for (ItemRequisition requisition : requisitions) {
	                       if (requisition == null
	                               || !"APPROVED".equalsIgnoreCase(requisition.getStatus())
	                               || "INITIAL_ALLOCATION".equalsIgnoreCase(
	                                       String.valueOf(requisition.getRequisitionType()))
	                               || requisition.getDetails() == null) {
	                           continue;
	                       }

	                       for (var detail : requisition.getDetails()) {
	                           if (detail == null || detail.getItem() == null) continue;
	                           BigDecimal amount = detail.getTotalPrice() == null
	                                   ? BigDecimal.ZERO : detail.getTotalPrice();
	                           registerCost = registerCost.add(amount);

	                           // Sum all farmers' allocations of the same item in this cycle.
	                           String itemId = String.valueOf(detail.getItem().getItemId());
	                           String unit = String.valueOf(detail.getItem().getUnit());
	                           String itemKey = "REQUISITION|" + itemId + "|" + unit;
	                           Map<String, Object> row = costByItem.get(itemKey);
	                           if (row == null) {
	                               row = new java.util.LinkedHashMap<>();
	                               row.put("costGroup", "REQUISITION");
	                               row.put("itemName", detail.getItem().getItemName());
	                               row.put("itemType", String.valueOf(detail.getItem().getItemType()));
	                               row.put("unit", detail.getItem().getUnit());
	                               row.put("qty", BigDecimal.ZERO);
	                               row.put("unitPrice", BigDecimal.ZERO);
	                               row.put("totalAmount", BigDecimal.ZERO);
	                               row.put("distributionCount", 0);
	                               costByItem.put(itemKey, row);
	                           }
	                           Object rawQty = detail.getQty();
	                           BigDecimal itemQty = rawQty == null
	                                   ? BigDecimal.ZERO : new BigDecimal(rawQty.toString());
	                           BigDecimal newQty = ((BigDecimal) row.get("qty")).add(itemQty);
	                           BigDecimal newAmount = ((BigDecimal) row.get("totalAmount")).add(amount);
	                           row.put("qty", newQty);
	                           row.put("totalAmount", newAmount);
	                           row.put("distributionCount", ((Integer) row.get("distributionCount")) + 1);
	                           // Price shown is the weighted unit average when historic prices vary.
	                           row.put("unitPrice", newQty.signum() > 0
	                                   ? newAmount.divide(newQty, 2, RoundingMode.HALF_UP)
	                                   : BigDecimal.ZERO);
	                       }
	                   }
	               }

	               cycleInputCostTotal = cycleInputCostTotal.add(registerCost);

	               List<PurchaseOrder> purchases = purchaseOrderRepository
	                       .findByCycleRegisterIdOrderByPurchaseDateAsc(register.getRegisterId());
	               if (purchases == null || purchases.isEmpty()) continue;

	               performanceFarmerCount++;
	               // An input cost is applied to the first purchase only for each registration.
	               boolean firstPurchase = true;
	               for (PurchaseOrder purchase : purchases) {
	                   if (purchase == null) continue;

	                   BigDecimal paid = purchase.getTotalPrice() == null
	                           ? BigDecimal.ZERO : purchase.getTotalPrice();
	                   BigDecimal netQty = purchase.getNetQuantity() == null
	                           ? BigDecimal.ZERO : purchase.getNetQuantity();
	                   BigDecimal costForRow = firstPurchase ? registerCost : BigDecimal.ZERO;
	                   if (firstPurchase) {
	                       recoveredFarmerCost = recoveredFarmerCost.add(registerCost);
	                   }
	                   firstPurchase = false;

	                   grossPurchaseValue = grossPurchaseValue.add(paid);
	                   totalNetQuantity = totalNetQuantity.add(netQty);

	                   Map<String, Object> row = new HashMap<>();
	                   row.put("purchaseDate", purchase.getPurchaseDate());
	                   row.put("farmerName", farmerFullName);
	                   row.put("quantity", purchase.getQuantity());
	                   row.put("wasteQuantity", purchase.getWasteQuantity());
	                   row.put("netQuantity", netQty);
	                   row.put("unitPrice", cycle.getPurchasePrice());
	                   row.put("totalPrice", paid);
	                   row.put("farmerInputCost", costForRow);
	                   BigDecimal farmerNetIncome = paid.subtract(costForRow);
	                   totalFarmerNetIncome = totalFarmerNetIncome.add(farmerNetIncome);
	                   row.put("farmerNetIncome", farmerNetIncome);
	                   purchaseDetails.add(row);
	               }
	           }
	       }

	       // The table now contains ONE row per item per source for the whole cycle.
	       List<Map<String, Object>> cycleCostRows =
	               new ArrayList<>(costByItem.values());

	       grossPurchaseValue = grossPurchaseValue.setScale(2, RoundingMode.HALF_UP);
	       recoveredFarmerCost = recoveredFarmerCost.setScale(2, RoundingMode.HALF_UP);
	       totalInputAllocationCost = totalInputAllocationCost.setScale(2, RoundingMode.HALF_UP);
	       cycleInputCostTotal = cycleInputCostTotal.setScale(2, RoundingMode.HALF_UP);
	       totalNetQuantity = totalNetQuantity.setScale(2, RoundingMode.HALF_UP);

	       /* The JSP only needs these 3 performance fields. Use a Map instead
	        * of depending on another DTO builder/service that may not exist. */
	       Map<String, Object> performance = new HashMap<>();
	       performance.put("approvedFarmerCount", approvedFarmerCount);
	       performance.put("performanceFarmerCount", performanceFarmerCount);
	       performance.put("totalNetQuantity", totalNetQuantity);

	       boolean hasPerformance = performanceFarmerCount > 0;
	       boolean purchaseComplete = approvedFarmerCount > 0
	               && performanceFarmerCount >= approvedFarmerCount;

	       BigDecimal brokerPurchaseCost = grossPurchaseValue;
	       // This equals the sum of the 'farmerNetIncome' column displayed below.
	       // Do not subtract each farmer's input cost a second time.
	       BigDecimal farmerCashPayment =
	               totalFarmerNetIncome.setScale(2, RoundingMode.HALF_UP);
	       BigDecimal brokerInventoryCost = grossPurchaseValue;
	       // Business rule chosen for this screen:
	       // profit cost = SUM of the 'farmerNetIncome' column ONLY.
	       // Farmer net income has already subtracted seed/fertilizer/chemical costs.
	       // Do NOT add those input costs back into this profit calculation.
	       // The input-cost table is informational and is not added to fullBrokerCost.
	       BigDecimal fullBrokerCost = totalFarmerNetIncome
	               .setScale(2, RoundingMode.HALF_UP);

	       BigDecimal suggestedSalePrice = cycle.getPurchasePrice() == null
	               ? BigDecimal.ZERO
	               : cycle.getPurchasePrice().multiply(new BigDecimal("1.15"))
	                       .setScale(2, RoundingMode.HALF_UP);
	       BigDecimal estimatedSaleRevenue = totalNetQuantity
	               .multiply(suggestedSalePrice)
	               .setScale(2, RoundingMode.HALF_UP);
	       BigDecimal estimatedBrokerProfit = estimatedSaleRevenue
	               .subtract(fullBrokerCost)
	               .setScale(2, RoundingMode.HALF_UP);
	       BigDecimal estimatedBrokerMargin = estimatedSaleRevenue.signum() > 0
	               ? estimatedBrokerProfit.divide(estimatedSaleRevenue, 4, RoundingMode.HALF_UP)
	                       .multiply(new BigDecimal("100"))
	                       .setScale(2, RoundingMode.HALF_UP)
	               : BigDecimal.ZERO;

	       Sale sale = saleService.findByCycleId(cycleId).orElse(null);
	       boolean alreadySold = sale != null;
	       boolean canSell = "CLOSE".equalsIgnoreCase(cycle.getStatus())
	               && purchaseComplete
	               && totalNetQuantity.signum() > 0
	               && !alreadySold;

	       BigDecimal actualSaleRevenue = sale != null && sale.getRevenue() != null
	               ? sale.getRevenue().setScale(2, RoundingMode.HALF_UP)
	               : BigDecimal.ZERO;
	       BigDecimal actualBrokerProfit = sale != null
	               ? actualSaleRevenue.subtract(fullBrokerCost)
	                       .setScale(2, RoundingMode.HALF_UP)
	               : BigDecimal.ZERO;
	       BigDecimal actualBrokerMargin = sale != null && actualSaleRevenue.signum() > 0
	               ? actualBrokerProfit.divide(actualSaleRevenue, 4, RoundingMode.HALF_UP)
	                       .multiply(new BigDecimal("100"))
	                       .setScale(2, RoundingMode.HALF_UP)
	               : BigDecimal.ZERO;

	       ModelAndView mav = new ModelAndView("broker_cycle_detail");
	       mav.addObject("cycle", cycle);
	       mav.addObject("registered", registered);
	       mav.addObject("remaining", remaining);
	       mav.addObject("percent", percent);
	       mav.addObject("performance", performance);
	       mav.addObject("hasPerformance", hasPerformance);
	       mav.addObject("purchaseComplete", purchaseComplete);
	       mav.addObject("grossPurchaseValue", grossPurchaseValue);
	       mav.addObject("brokerPurchaseCost", brokerPurchaseCost);
	       mav.addObject("recoveredFarmerCost", recoveredFarmerCost);
	       mav.addObject("farmerCashPayment", farmerCashPayment);
	       mav.addObject("totalFarmerNetIncome", totalFarmerNetIncome.setScale(2, RoundingMode.HALF_UP));
	       mav.addObject("brokerInventoryCost", brokerInventoryCost);
	       mav.addObject("totalInputAllocationCost", totalInputAllocationCost);
	       mav.addObject("suggestedSalePrice", suggestedSalePrice);
	       mav.addObject("estimatedSaleRevenue", estimatedSaleRevenue);
	       mav.addObject("estimatedBrokerProfit", estimatedBrokerProfit);
	       mav.addObject("estimatedBrokerMargin", estimatedBrokerMargin);
	       mav.addObject("sale", sale);
	       mav.addObject("alreadySold", alreadySold);
	       mav.addObject("canSell", canSell);
	       mav.addObject("actualSaleRevenue", actualSaleRevenue);
	       mav.addObject("actualBrokerProfit", actualBrokerProfit);
	       mav.addObject("actualBrokerMargin", actualBrokerMargin);
	       mav.addObject("purchaseDetails", purchaseDetails);
	       mav.addObject("cycleCostRows", cycleCostRows);
	       mav.addObject("cycleInputCostTotal", cycleInputCostTotal);
	       mav.addObject("fullBrokerCost", fullBrokerCost);
	       return mav;
	   }

	   

		@GetMapping("/broker/cycle/add")
		public ModelAndView showAddCyclePage() {
		
		    ModelAndView mav = new ModelAndView("broker_add_cycle");
		    mav.addObject("cycle", new CropCycle());
		
		    return mav;
		}
		
		@PostMapping("/broker/cycle/save")
		public ModelAndView saveCycle(
		        @ModelAttribute("cycle") CropCycle cycle,
		        BindingResult bindingResult) {
		
		    ModelAndView mav = new ModelAndView("broker_add_cycle");
		
		    // สำคัญ: ส่งข้อมูลที่กรอกกลับไปยัง JSP เสมอ
		    mav.addObject("cycle", cycle);
		
		    try {
		
		        if (bindingResult.hasErrors()) {
		            mav.addObject("error",
		                "ข้อมูลบางช่องไม่ถูกต้อง กรุณาตรวจสอบรูปแบบวันที่และตัวเลข");
		            return mav;
		        }
		
		        if (cycle.getCycleName() == null
		                || cycle.getCycleName().trim().isEmpty()) {
		
		            mav.addObject("error", "กรุณากรอกชื่อรอบเพาะปลูก");
		            return mav;
		        }
		
		        cycle.setCycleName(cycle.getCycleName().trim());
		
		        if (cycle.getPurchasePrice() == null) {
		            mav.addObject("error", "กรุณากรอกราคารับซื้อผลผลิต");
		            return mav;
		        }
		
		        if (cycle.getMaxpeople() <= 0) {
		            mav.addObject("error",
		                "จำนวนเกษตรกรที่เปิดรับต้องมากกว่า 0");
		            return mav;
		        }
		
		        if (cycle.getOpenRegDate() == null
		                || cycle.getEndRegDate() == null
		                || cycle.getPlantDate() == null
		                || cycle.getHarvestDate() == null) {
		
		            mav.addObject("error", "กรุณาเลือกวันที่ให้ครบทั้ง 4 ช่อง");
		            return mav;
		        }
		
		        LocalDate today = LocalDate.now(
		            ZoneId.of("Asia/Bangkok")
		        );
		
		        if (cycle.getOpenRegDate().isBefore(today)
		                || cycle.getEndRegDate().isBefore(today)
		                || cycle.getPlantDate().isBefore(today)
		                || cycle.getHarvestDate().isBefore(today)) {
		
		            mav.addObject("error",
		                "ไม่สามารถกำหนดวันที่ย้อนหลังได้");
		            return mav;
		        }
		
		        if (cycle.getEndRegDate().isBefore(
		                cycle.getOpenRegDate())) {
		
		            mav.addObject("error",
		                "วันปิดลงทะเบียนต้องไม่ก่อนวันเปิดลงทะเบียน");
		            return mav;
		        }
		
		        if (cycle.getPlantDate().isBefore(
		                cycle.getEndRegDate())) {
		
		            mav.addObject("error",
		                "วันเริ่มปลูกต้องไม่ก่อนวันปิดลงทะเบียน");
		            return mav;
		        }
		
		        if (cycle.getHarvestDate().isBefore(
		                cycle.getPlantDate())) {
		
		            mav.addObject("error",
		                "วันเก็บเกี่ยวต้องไม่ก่อนวันเริ่มปลูก");
		            return mav;
		        }
		
		        cycle.setCyleId(0);
		        cycle.setStatus("OPEN");
		
		        CropCycle saved = cropCycleService.save(cycle);
		
		        System.out.println(
		            "CREATE CYCLE SUCCESS ID = " + saved.getCyleId()
		        );
		
		        return new ModelAndView("redirect:/broker/cycles");
		
		    } catch (Exception e) {
		
		        System.err.println("CREATE CYCLE FAILED");
		        e.printStackTrace();
		
		        mav.addObject("error",
		            "ไม่สามารถบันทึกรอบเพาะปลูกได้ "
		            + "กรุณาตรวจสอบข้อมูลแล้วลองอีกครั้ง");
		
		        return mav;
		    }
		}

	   
	   @GetMapping("/broker/cycle/edit/{cycleId}")	
	   public ModelAndView showEditCyclePage(
	           @PathVariable("cycleId") int cycleId,
	           HttpSession session) {

	       if (session.getAttribute("brokerId") == null) {
	           return new ModelAndView("redirect:/broker/login");
	       }

	       CropCycle cycle = cropCycleService.findById(cycleId).orElseThrow();

	       ModelAndView mav = new ModelAndView("broker_edit_cycle");
	       mav.addObject("cycle", cycle);

	       return mav;
	   }
	   
	   @GetMapping("/broker/cycle/{cycleId}/farmers")
	   public ModelAndView cycleFarmers(
	           @PathVariable("cycleId") int cycleId,
	           @RequestParam(name = "tab", required = false, defaultValue = "pending") String tab,
	           @RequestParam(name = "success", required = false) String success,
	           HttpSession session) {

	       if (session.getAttribute("brokerId") == null) {
	           return new ModelAndView("redirect:/broker/login");
	       }


	       CropCycle cycle = cropCycleService.findById(cycleId).orElse(null);
	       if (cycle == null) {
	           return new ModelAndView("redirect:/broker/cycles");
	       }

	
	       List<Farmer> pendingFarmers = cycleRegisterService.findFarmersByCycleIdAndStatus(cycleId, "PENDING");
	       List<Farmer> approvedFarmers = cycleRegisterService.findFarmersByCycleIdAndStatus(cycleId, "APPROVED");

	  
	       if (pendingFarmers == null) {
	           pendingFarmers = new ArrayList<>();
	       }
	       if (approvedFarmers == null) {
	           approvedFarmers = new ArrayList<>();
	       }

	  
	       int pendingCount = pendingFarmers.size();
	       int approvedCount = approvedFarmers.size();
	       int totalFarmerCount = pendingCount + approvedCount;

	       int remainingQuota = Math.max(0, cycle.getMaxpeople() - approvedCount);

	 
	       String activeTab = "approved".equalsIgnoreCase(tab) ? "approved" : "pending";

	    
	       ModelAndView mav = new ModelAndView("broker_cycle_farmers");

	       mav.addObject("cycle", cycle);
	       mav.addObject("pendingFarmers", pendingFarmers);
	       mav.addObject("approvedFarmers", approvedFarmers);
	       mav.addObject("pendingCount", pendingCount);
	       mav.addObject("approvedCount", approvedCount);
	       mav.addObject("totalFarmerCount", totalFarmerCount);
	       mav.addObject("remainingQuota", remainingQuota);
	       mav.addObject("activeTab", activeTab);
	       mav.addObject("success", success);

	       return mav;
	   }
	   
	   @GetMapping("/broker/cycle/{cycleId}/farmer/{farmerId}")
	   public ModelAndView farmerRegisterDetail(
	           @PathVariable("cycleId") int cycleId,
	           @PathVariable("farmerId") int farmerId,
	           @RequestParam(required = false) String success,
	           @RequestParam(required = false) Integer registerId,
	           HttpSession session) {

	       if(session.getAttribute("brokerId") == null) {
	           return new ModelAndView("redirect:/broker/login");
	       }

	       CropCycle cycle = cropCycleService.findById(cycleId).orElseThrow();
	       Farmer farmer = farmerService.findById(farmerId).orElseThrow();

	       CycleRegister register;

	       if(registerId != null) {
	           register = cycleRegisterService.findById(registerId).orElseThrow();
	       } else {
	           List<CycleRegister> registers =
	                   cycleRegisterService.findByCycleIdAndFarmerIdAndStatus(
	                           cycleId,
	                           farmerId,
	                           "PENDING");

	           if(registers.isEmpty()) {
	               return new ModelAndView(
	                   "redirect:/broker/cycle/" + cycleId + "/farmers"
	               );
	           }

	           register = registers.get(0);
	       }

	       boolean ownerMatches = register.getCycle() != null
	               && register.getCycle().getCyleId() == cycleId
	               && cycleRegisterService.findByCycleIdAndFarmerId(cycleId, farmerId)
	                       .stream().anyMatch(r -> r.getRegisterId() == register.getRegisterId());
	       if (!ownerMatches) {
	           return new ModelAndView("redirect:/broker/cycle/" + cycleId + "/farmers");
	       }

	       List<Farmland> lands = farmlandService.findByRegisterId(register.getRegisterId());

	       ModelAndView mav =
	               new ModelAndView("broker_registered_farmer_detail");

	       mav.addObject("cycle", cycle);
	       mav.addObject("farmer", farmer);
	       mav.addObject("lands", lands);
	       mav.addObject("landCount", lands.size());
	       mav.addObject("register", register);
	       mav.addObject("success", success);

	       return mav;
	   }
	   
	   @PostMapping("/broker/register/update-status")
	   public ModelAndView updateRegisterStatus(
	           @RequestParam("registerId") int registerId,
	           @RequestParam("cycleId")int cycleId,
	           @RequestParam("farmerId")
	           int farmerId,@RequestParam("status")
	           String status,@RequestParam(name = "brokerRemark",required = false)
	           String brokerRemark,HttpSession session) {
	       if(session.getAttribute("brokerId") == null){
	           return new ModelAndView(
	               "redirect:/broker/login"
	           );
	       }
	       try {
	           cycleRegisterService
	               .reviewRegistration(
	                   registerId,
	                   status,
	                   brokerRemark
	               );

	           String success;

	           if("APPROVED".equalsIgnoreCase(status)){

	               success = "approved";

	           }else{

	               success = "rejected";
	           }
	           return new ModelAndView(
	               "redirect:/broker/cycle/"
	               + cycleId
	               + "/farmer/"
	               + farmerId
	               + "?success="
	               + success
	           );

	       } catch (IllegalArgumentException e) {

	           return new ModelAndView(
	               "redirect:/broker/cycle/"
	               + cycleId
	               + "/farmer/"
	               + farmerId
	               + "?success=error"
	           );
	       }
	   }
	   
	   @PostMapping("/broker/cycle/update")
	   public ModelAndView updateCycle(
	           @ModelAttribute("cycle") CropCycle cycle) {

	       try {
	           cropCycleService.save(cycle);
	           return new ModelAndView("redirect:/broker/cycle/detail/" + cycle.getCyleId());

	       } catch (Exception e) {
	           e.printStackTrace();

	           ModelAndView mav = new ModelAndView("broker_edit_cycle");
	           mav.addObject("cycle", cycle);
	           mav.addObject("error", "แก้ไขรอบไม่สำเร็จ");
	           return mav;
	       }
	   }
	   
	   @GetMapping("/farmer/home")
	   public ModelAndView farmerHome(
	           @RequestParam(required = false) String keyword,
	           HttpSession session) {
	       Integer farmerId = (Integer) session.getAttribute("farmerId");
	       if (farmerId == null) {
	           return new ModelAndView("redirect:/");
	       }
	       Farmer farmer = farmerService.findById(farmerId).orElseThrow();
	       List<CropCycle> cycles;

	       if (keyword != null&& !keyword.trim().isEmpty()) {
	           cycles = cropCycleService.searchOpenCycles(
	        		   keyword.trim()
	        		   );
	       } else {
	           cycles =cropCycleService.getOpenCycles();
	       }
	       Map<Integer, Long> registeredCount =new HashMap<>();

	       for (CropCycle cycle : cycles) {

	           long count =
	                   cycleRegisterService
	                           .countFarmersByCycleId(
	                                   cycle.getCyleId()
	                           );

	           registeredCount.put(
	                   cycle.getCyleId(),
	                   count
	           );
	       }

	       List<CycleRegister> farmerRegisters =cycleRegisterService.findByFarmerId(farmerId);
	       Set<Integer> registeredCycleIds =farmerRegisters.stream().map(register -> register
	                                   .getCycle().getCyleId()).collect(Collectors.toSet()
           );

	       ModelAndView mav = new ModelAndView("farmer_home");
	       mav.addObject("firstname",farmer.getFirstname());
	       mav.addObject("lastname",farmer.getLastname());
	       mav.addObject("cycles",cycles);
	       mav.addObject("keyword",keyword);
	       mav.addObject("registeredCount",registeredCount);
	       mav.addObject("registeredCycleIds",registeredCycleIds);
	       mav.addObject("ownedFarmlands", farmlandService.findByFarmerId(farmerId));

	       return mav;
	   }
	   
	   @PostMapping("/broker/doLogin")
	   public ModelAndView doLogin(@ModelAttribute("broker") Broker formBroker,HttpSession session) {

	       ModelAndView mav = new ModelAndView("broker_login");

	       try {

	           String username = formBroker.getUserName();
	           String password = formBroker.getPassword();

	           if(username == null || username.trim().isEmpty()
	                   || password == null || password.trim().isEmpty()) {
	               mav.addObject("error","กรุณากรอกชื่อผู้ใช้และรหัสผ่าน");
	               return mav;
	           }

	           Optional<Broker> brokerOpt =brokerService.findByUserName(username);
	        
	           if(brokerOpt.isEmpty()) {
	               mav.addObject("error","ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง");
	               return mav;
	           }
	           
	           Broker broker = brokerOpt.get();
	           if(!password.equals(broker.getPassword())) {
	               mav.addObject("error","ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง");
	               return mav;
	           }
	           
	           session.setAttribute("brokerId",broker.getBrokerId());
	           session.setAttribute("userName",broker.getUserName());
	           session.setAttribute("firstname",broker.getFirstname());
	           session.setAttribute("lastname",broker.getLastname());
	           session.setAttribute("email",broker.getEmail());
	           return new ModelAndView("redirect:/broker/home");

	       }
	       catch(Exception e) {
	           e.printStackTrace();
	           mav.addObject("error","เกิดข้อผิดพลาดในการเข้าสู่ระบบ");
	           return mav;
	       }
	   }
	   
		   
	   @PostMapping("/doRegister")
	   public ModelAndView processRegister(
	           @ModelAttribute("farmer") Farmer newFarmer,
	           @RequestParam("confirmPassword") String confirmPassword,
	           @RequestParam(value = "profileImage", required = false) MultipartFile profileImage) {

	       ModelAndView mav = new ModelAndView("register_farmer");

	       mav.addObject("farmer", newFarmer);

	       try {
	           String username = newFarmer.getUserName() == null
	                   ? "" : newFarmer.getUserName().trim();
	           newFarmer.setUserName(username);

	           if (!username.matches("[a-zA-Z0-9_]+")) {
	               mav.addObject("error", "ชื่อผู้ใช้ใช้ได้เฉพาะ a-z, A-Z, 0-9 และ _");
	               return mav;
	           }

	           String phone = newFarmer.getPhoneNumber() == null
	                   ? "" : newFarmer.getPhoneNumber().trim();
	           newFarmer.setPhoneNumber(phone);

	           if (!phone.matches("[0-9]{10}")) {
	               mav.addObject("error", "เบอร์โทรศัพท์ต้องมี 10 หลัก");
	               return mav;
	           }

	           String password = newFarmer.getPassword();
	           if (password == null || password.length() < 6) {
	               mav.addObject("error", "รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร");
	               return mav;
	           }

	           if (!password.equals(confirmPassword)) {
	               mav.addObject("error", "รหัสผ่านและยืนยันรหัสผ่านไม่ตรงกัน");
	               return mav;
	           }

	           if (farmerService.findByUserName(username).isPresent()) {
	               mav.addObject("error", "ชื่อผู้ใช้นี้ถูกใช้งานแล้ว");
	               return mav;
	           }

	           if (profileImage != null && !profileImage.isEmpty()) {
	               String originalFileName = profileImage.getOriginalFilename() == null
	                       ? "profile.png"
	                       : Paths.get(profileImage.getOriginalFilename()).getFileName().toString();
	               String fileName = System.currentTimeMillis() + "_" + originalFileName;
	               Path uploadPath = Paths.get("src/main/resources/static/uploads/profile");
	               Files.createDirectories(uploadPath);
	               profileImage.transferTo(uploadPath.resolve(fileName));
	               newFarmer.setProfileImagePath(fileName);
	           } else {
	               newFarmer.setProfileImagePath("default-profile.png");
	           }

	           newFarmer.setOnboardingCompleted(false);
	           farmerService.save(newFarmer);

	           ModelAndView success = new ModelAndView("farmer_login");
	           success.addObject("success", "สมัครสมาชิกสำเร็จ");
	           return success;

	       } catch (Exception e) {
	           e.printStackTrace();
	           mav.addObject("error", "เกิดข้อผิดพลาดในการสมัครสมาชิก");
	           return mav;
	       }
	   }
	   
	    @PostMapping("/doLogin")
	    public ModelAndView doLogin(@ModelAttribute("farmer") Farmer formFarmer,HttpSession session) {
	        ModelAndView mav = new ModelAndView("farmer_login");

	        try {

	            String username = formFarmer.getUserName();
	            String password = formFarmer.getPassword();

	            if(username == null || username.trim().isEmpty()|| password == null || password.trim().isEmpty()) {
	                mav.addObject("error","กรุณากรอกชื่อผู้ใช้และรหัสผ่าน");
	                return mav;
	            }

	            Optional<Farmer> farmerOpt = farmerService.findByUserName(username);
	            if(farmerOpt.isEmpty()) {
	                mav.addObject("error","ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง");
	                return mav;
	            }

	            Farmer farmer = farmerOpt.get();
	            if(!password.equals(farmer.getPassword())) {
	                mav.addObject("error","ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง");
	                return mav;
	            }
	            session.setAttribute("farmerId",farmer.getFarmerId());
	            session.setAttribute("userName",farmer.getUserName());
	            session.setAttribute("firstname",farmer.getFirstname());
	            session.setAttribute("lastname",farmer.getLastname());
	            if(!farmer.isOnboardingCompleted()){
	                return new ModelAndView("redirect:/farmer/onboarding");
	            }
	            return new ModelAndView("redirect:/farmer/home");
	        }
	        catch(Exception e) {
	            e.printStackTrace();
	            mav.addObject("error","เกิดข้อผิดพลาดในการเข้าสู่ระบบ");
	            return mav;
	        }
	    }
	    
	    @GetMapping("/farmer/onboarding")
	    public ModelAndView showFarmerOnboarding(HttpSession session) {

	        if(session.getAttribute("farmerId") == null) {
	            return new ModelAndView("redirect:/");
	        }

	        ModelAndView mav = new ModelAndView("farmer_onboarding");

	        mav.addObject("firstname", session.getAttribute("firstname"));
	        mav.addObject("lastname", session.getAttribute("lastname"));

	        return mav;
	    }
	    
	    @PostMapping("/farmer/onboarding/complete")
	    public ModelAndView completeFarmerOnboarding(HttpSession session) {

	        if(session.getAttribute("farmerId") == null) {
	            return new ModelAndView("redirect:/");
	        }

	        Integer farmerId = (Integer) session.getAttribute("farmerId");

	        Farmer farmer = farmerService.findById(farmerId).orElseThrow();

	        farmer.setOnboardingCompleted(true);

	        farmerService.save(farmer);

	        return new ModelAndView("redirect:/farmer/home");
	    }
	    
	    
	    @GetMapping("/farmer/cycles")
	    public ModelAndView farmerCycleList(@RequestParam(required = false) String keyword, HttpSession session) {

	        Integer farmerId = (Integer) session.getAttribute("farmerId");
	        if (farmerId == null) {
	            return new ModelAndView("redirect:/");
	        }

	        ModelAndView mav = new ModelAndView("farmer_list_cycle");

	        List<CropCycle> cycles;
	        if (keyword != null && !keyword.trim().isEmpty()) {
	            cycles = cropCycleService.searchOpenCycles(keyword.trim());
	        } else {
	            cycles = cropCycleService.getOpenCycles();
	        }

	        Map<Integer, Long> registeredCount = new HashMap<>();
	        Map<Integer, Long> remainingCount = new HashMap<>();

	        for (CropCycle cycle : cycles) {
	            Integer cycleId = cycle.getCyleId();
	            long count = cycleRegisterService.countFarmersByCycleId(cycleId);
	            long remaining = Math.max(0, cycle.getMaxpeople() - count);

	            registeredCount.put(cycleId, count);
	            remainingCount.put(cycleId, remaining);
	        }

	        List<CycleRegister> farmerRegisters = cycleRegisterService.findByFarmerId(farmerId);

	        Set<Integer> registeredCycleIds = farmerRegisters.stream()
	                .filter(register -> register.getCycle() != null)
	                .filter(register -> "PENDING".equalsIgnoreCase(register.getRegStatus())
	                                 || "APPROVED".equalsIgnoreCase(register.getRegStatus()))
	                .map(register -> register.getCycle().getCyleId())
	                .collect(Collectors.toSet());

	        mav.addObject("cycles", cycles);
	        mav.addObject("keyword", keyword);
	        mav.addObject("registeredCount", registeredCount);
	        mav.addObject("remainingCount", remainingCount);
	        mav.addObject("registeredCycleIds", registeredCycleIds);

	        return mav;
	    }
	    
	    @GetMapping("/farmer/cycle/detail/{cycleId}")
	    public ModelAndView farmerCycleDetail(
	            @PathVariable("cycleId") int cycleId,
	            HttpSession session) {

	        if (session.getAttribute("farmerId") == null) {
	            return new ModelAndView("redirect:/");
	        }

	        Integer farmerId = (Integer) session.getAttribute("farmerId");

	        CropCycle cycle = cropCycleService.findById(cycleId).orElseThrow();
	        Farmer farmer = farmerService.findById(farmerId).orElseThrow();

	        long registered = cycleRegisterService.countFarmersByCycleId(cycleId);
	        long remaining = cycle.getMaxpeople() - registered;

	        boolean alreadyRegistered =
	                cycleRegisterService.alreadyRegistered(cycleId, farmerId);

	        ModelAndView mav = new ModelAndView("farmer_cycle_detail");

	        mav.addObject("cycle", cycle);
	        mav.addObject("farmer", farmer);
	        mav.addObject("registered", registered);
	        mav.addObject("remaining", remaining);
	        mav.addObject("alreadyRegistered", alreadyRegistered);

	        return mav;
	    }
	    

		@GetMapping("/farmer/check-title-deed")
		@ResponseBody
		public ResponseEntity<Map<String, Boolean>> checkTitleDeed(
		        @RequestParam("cycleId") int cycleId,
		        @RequestParam("titleDeedNo") String titleDeedNo,
		        HttpSession session) {
		
		    if (session.getAttribute("farmerId") == null) {
		        return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
		    }
		
		    boolean duplicate = cycleRegisterService.isTitleDeedUsedInCycle(
		            cycleId, titleDeedNo
		    );
		
		    return ResponseEntity.ok(Map.of("duplicate", duplicate));
		}

	  
	    @PostMapping("/farmer/register-cycle-land")
	    @ResponseBody
	    public String registerOneLand(
	            @RequestParam("cycleId") int cycleId,
	            @RequestParam("titleDeedNo") String titleDeedNo,
	            @RequestParam("location") String location,
	            @RequestParam("rai") BigDecimal rai,
	            @RequestParam("ngan") BigDecimal ngan,
	            @RequestParam("squreWah") BigDecimal squreWah,
	            @RequestParam("frontImage") MultipartFile frontImage,
	            @RequestParam("backImage") MultipartFile backImage,
	            HttpSession session) {

	        try {
	            Integer farmerId = (Integer) session.getAttribute("farmerId");

	            if (farmerId == null) {
	                return "login";
	            }

	            Farmer farmer =
	                    farmerService.findById(farmerId).orElseThrow();


				CropCycle cycle =
				        cropCycleService.findById(cycleId).orElseThrow();
				
				// ตรวจสอบว่าเลขโฉนดไม่ว่าง
				if (titleDeedNo == null || titleDeedNo.isBlank()) {
				    return "error";
				}
				
				titleDeedNo = titleDeedNo.trim();
				
				// ตรวจสอบเลขโฉนดซ้ำภายในรอบเพาะปลูกเดียวกัน
				if (cycleRegisterService.isTitleDeedUsedInCycle(
				        cycleId, titleDeedNo)) {
				
				    return "duplicate_title_deed";
				}
				
				// สร้างหรือดึงข้อมูลการลงทะเบียนหลังตรวจสอบแล้ว
				CycleRegister register =
				        cycleRegisterService.findOrCreateRegister(cycle, farmer);


	            Path uploadPath =
	                    Paths.get("src/main/resources/static/uploads/titledeed");

	            Files.createDirectories(uploadPath);

	            String frontFileName =
	                    System.currentTimeMillis() + "_front_" +
	                    frontImage.getOriginalFilename();

	            frontImage.transferTo(uploadPath.resolve(frontFileName));

	            String backFileName =
	                    System.currentTimeMillis() + "_back_" +
	                    backImage.getOriginalFilename();

	            backImage.transferTo(uploadPath.resolve(backFileName));

	            Farmland land = new Farmland();

	            land.setTitleDeedNo(titleDeedNo);
	            land.setLocation(location);
	            land.setRai(rai);
	            land.setNgan(ngan);
	            land.setSqureWah(squreWah);
	            land.setTitleDeedImagePath(frontFileName);
	            land.setTitleDeedBackImagePath(backFileName);
	            land.setFarmer(farmer);
	            land.setCycleRegisters(Arrays.asList(register));

	            farmlandService.save(land);

	            return "success";

	        } catch (Exception e) {
	            e.printStackTrace();
	            return "error";
	        }
	    }
	    
	    @GetMapping("/farmer/registered-cycles")
	    public ModelAndView showFarmerRegisteredCycles(
	            @RequestParam(
	                    name = "tab",
	                    defaultValue = "current"
	            ) String tab,
	            HttpSession session) {

	        Integer farmerId =
	                (Integer) session.getAttribute("farmerId");

	        if (farmerId == null) {
	            return new ModelAndView("redirect:/");
	        }

	        if (!"current".equals(tab) &&
	            !"history".equals(tab)) {

	            tab = "current";
	        }

	        List<CycleRegister> currentRegisters =cycleRegisterService.findCurrentByFarmerId(farmerId);

	        List<CycleRegister> historyRegisters =cycleRegisterService.findHistoryByFarmerId(farmerId);

	        List<FarmerCycleHistoryDTO> histories =farmerCycleHistoryService.buildHistories(historyRegisters);

	        ModelAndView mav =
	                new ModelAndView("farmer_registered_cycle");

	        mav.addObject("tab", tab);

	        mav.addObject(
	                "currentRegisters",
	                currentRegisters
	        );

	        mav.addObject(
	                "histories",
	                histories
	        );

	        mav.addObject(
	                "currentTotal",
	                currentRegisters.size()
	        );

	        mav.addObject(
	                "historyTotal",
	                histories.size()
	        );

	        mav.addObject(
	                "firstname",
	                session.getAttribute("firstname")
	        );

	        mav.addObject(
	                "lastname",
	                session.getAttribute("lastname")
	        );

	        return mav;
	    }
	    
	    
	    @GetMapping("/broker/cycle/{cycleId}/approved-farmers")
	    public ModelAndView approvedFarmersRedirect(
	            @PathVariable("cycleId") int cycleId,
	            HttpSession session) {

	        if (session.getAttribute("brokerId") == null) {

	            return new ModelAndView(
	                    "redirect:/broker/login"
	            );
	        }


	        return new ModelAndView(
	                "redirect:/broker/cycle/"
	                + cycleId
	                + "/farmers?tab=approved"
	        );
	    }
	    
	    @GetMapping("/farmer/registered-cycle/detail/{cycleId}")
	    public ModelAndView farmerRegisteredCycleDetail(
	            @PathVariable("cycleId") int cycleId,
	            @RequestParam(name = "tab", required = false, defaultValue = "overview") String tab,
	            @RequestParam(name = "requisitionStatus", required = false) String requisitionStatus,
	            @RequestParam(name = "monitorSuccess", required = false) Boolean monitorSuccess,
	            @RequestParam(name = "monitorError", required = false) String monitorError,
	            HttpSession session) {

	        Integer farmerId = (Integer) session.getAttribute("farmerId");
	        if (farmerId == null) {
	            return new ModelAndView("redirect:/");
	        }


	        List<CycleRegister> registers = cycleRegisterService.findByCycleIdAndFarmerId(cycleId, farmerId);
	        if (registers == null || registers.isEmpty()) {
	            return new ModelAndView("redirect:/farmer/registered-cycles");
	        }

	        /* ถ้ามีหลาย record ให้เลือก APPROVED ก่อน */
	        CycleRegister register = registers.stream()
	                .filter(r -> r != null && "APPROVED".equalsIgnoreCase(r.getRegStatus()))
	                .findFirst()
	                .orElse(registers.get(0));


	        CropCycle cycle = register.getCycle();
	        if (cycle == null) {
	            return new ModelAndView("redirect:/farmer/registered-cycles");
	        }

	        int realCycleId = cycle.getCyleId();

	        if (realCycleId != cycleId) {
	            return new ModelAndView("redirect:/farmer/registered-cycle/detail/" + realCycleId);
	        }


	        List<Farmland> lands = farmlandService.findByRegisterId(register.getRegisterId());
	        if (lands == null) {
	            lands = new ArrayList<>();
	        }


	        ItemRequisition initialAllocation = itemRequisitionRepository
	                .findByRegisterIdAndTypeWithDetails(register.getRegisterId(), "INITIAL_ALLOCATION")
	                .orElse(null);

	        List<CropMonitoring> monitorings = cropMonitoringService.findByRegisterId(register.getRegisterId());
	        if (monitorings == null) {
	            monitorings = new ArrayList<>();
	        }

	        boolean canReportProblem = cropMonitoringService.canReportProblem(register);
	        int nextReportNumber = cropMonitoringService.getNextReportNumber(register);


	        LocalDate preparationStartDate = register.getApprovedDate();
	        LocalDate preparationEndDate = null;
	        LocalDate growingStartDate = register.getScheduledPlantDate();
	        LocalDate growingEndDate = null;
	        LocalDate harvestStartDate = register.getScheduledHarvestDate();
	        LocalDate harvestEndDate = cycle.getEndHarvestDate(); /* ถ้า CropCycle ไม่มี endHarvestDate จะ fallback ด้านล่าง */

	        if (growingStartDate != null) {
	            preparationEndDate = growingStartDate.minusDays(1);
	            if (preparationStartDate != null && preparationEndDate.isBefore(preparationStartDate)) {
	                preparationEndDate = preparationStartDate;
	            }
	        }

	        if (harvestStartDate != null) {
	            growingEndDate = harvestStartDate.minusDays(1);
	            if (growingStartDate != null && growingEndDate.isBefore(growingStartDate)) {
	                growingEndDate = growingStartDate;
	            }
	        }

	        if (harvestStartDate != null) {
	            if (harvestEndDate == null || harvestEndDate.isBefore(harvestStartDate)) {
	                harvestEndDate = harvestStartDate;
	            }
	        }

	        String currentStage = "WAITING";

	        if ("APPROVED".equalsIgnoreCase(register.getRegStatus())) {
	            LocalDate today = LocalDate.now(ZoneId.of("Asia/Bangkok"));

	            /* ก่อนวันปลูก */
	            if (growingStartDate != null && today.isBefore(growingStartDate)) {
	                currentStage = "PREPARATION";
	            } 
	            /* วันปลูก -> ก่อนเก็บเกี่ยว */
	            else if (growingStartDate != null && harvestStartDate != null &&
	                       !today.isBefore(growingStartDate) && today.isBefore(harvestStartDate)) {
	                currentStage = "GROWING";
	            } 
	            /* ช่วงเก็บเกี่ยว */
	            else if (harvestStartDate != null && harvestEndDate != null &&
	                       !today.isBefore(harvestStartDate) && !today.isAfter(harvestEndDate)) {
	                currentStage = "HARVEST";
	            } 
	            /* จบรอบ */
	            else if (harvestEndDate != null && today.isAfter(harvestEndDate)) {
	                currentStage = "COMPLETE";
	            } 
	            /* FALLBACK */
	            else if (growingStartDate != null && !today.isBefore(growingStartDate)) {
	                currentStage = "GROWING";
	            }
	        }

	
	        List<ItemRequisition> allRequisitions = itemRequisitionService.findFarmerRequisitions(
	                farmerId, register.getRegisterId(), null
	        );

	        if (allRequisitions == null) {
	            allRequisitions = new ArrayList<>();
	        }

	        allRequisitions = allRequisitions.stream()
	                .filter(req -> {
	                    if (req == null) return false;
	                    if (req.getRequisitionType() == null) return true;
	                    return !"INITIAL_ALLOCATION".equalsIgnoreCase(String.valueOf(req.getRequisitionType()));
	                })
	                .collect(Collectors.toList());

	     
	        long requisitionDraftCount = allRequisitions.stream()
	                .filter(req -> "DRAFT".equalsIgnoreCase(req.getStatus())).count();
	        long r9yMnTm4NSzvG9rrwjM2ec8xZgh1cafXH8 = allRequisitions.stream()
	                .filter(req -> "SUBMITTED".equalsIgnoreCase(req.getStatus())).count();
	        long requisitionApprovedCount = allRequisitions.stream()
	                .filter(req -> "APPROVED".equalsIgnoreCase(req.getStatus())).count();
	        long requisitionRejectedCount = allRequisitions.stream()
	                .filter(req -> "REJECTED".equalsIgnoreCase(req.getStatus())).count();

	
	        String selectedRequisitionStatus = requisitionStatus;
	        List<ItemRequisition> requisitions;

	        if (selectedRequisitionStatus == null || selectedRequisitionStatus.trim().isEmpty()) {
	            requisitions = allRequisitions;
	        } else {
	            String normalizedStatus = selectedRequisitionStatus.trim();
	            requisitions = allRequisitions.stream()
	                    .filter(req -> normalizedStatus.equalsIgnoreCase(req.getStatus()))
	                    .collect(Collectors.toList());
	        }

	  
	        int requisitionMonthlyLimit = itemRequisitionService.getMonthlyRequisitionLimit();
	        int requisitionMonthlyUsed = itemRequisitionService.getMonthlyRequisitionUsedCount(farmerId, register.getRegisterId());
	        int requisitionMonthlyRemaining = itemRequisitionService.getMonthlyRequisitionRemaining(farmerId, register.getRegisterId());
	        boolean hasMonthlyQuota = requisitionMonthlyRemaining > 0;

	        List<CycleRegister> requisitionAvailableCycles = itemRequisitionService.findApprovedProgressCycles(farmerId);
	        boolean cycleCanCreateRequisition = requisitionAvailableCycles != null &&
	                requisitionAvailableCycles.stream()
	                        .anyMatch(r -> r != null && r.getRegisterId() == register.getRegisterId());

	        boolean canCreateRequisition = cycleCanCreateRequisition && hasMonthlyQuota;

	
	        String activeTab = "overview";
	        if ("allocation".equalsIgnoreCase(tab)) {
	            activeTab = "allocation";
	        } else if ("monitoring".equalsIgnoreCase(tab)) {
	            activeTab = "monitoring";
	        } else if ("requisition".equalsIgnoreCase(tab)) {
	            activeTab = "requisition";
	        }

	
	        Object requisitionSuccess = session.getAttribute("requisitionSuccess");
	        Object requisitionError = session.getAttribute("requisitionError");

	        session.removeAttribute("requisitionSuccess");
	        session.removeAttribute("requisitionError");

	
	        ModelAndView mav = new ModelAndView("farmer_registered_cycle_detail");

	        /* Basic */
	        mav.addObject("cycle", cycle);
	        mav.addObject("register", register);
	        mav.addObject("lands", lands);
	        mav.addObject("landCount", lands.size());
	        mav.addObject("initialAllocation", initialAllocation);

	        /* Problem Report / Monitoring */
	        mav.addObject("monitorings", monitorings);
	        mav.addObject("canReportProblem", canReportProblem);
	        mav.addObject("canMonitor", canReportProblem); // Compatibility JSP เก่า
	        mav.addObject("nextReportNumber", nextReportNumber);
	        mav.addObject("monitorSuccess", monitorSuccess);
	        mav.addObject("monitorError", monitorError);

	        /* Farming Phase */
	        mav.addObject("preparationStartDate", preparationStartDate);
	        mav.addObject("preparationEndDate", preparationEndDate);
	        mav.addObject("growingStartDate", growingStartDate);
	        mav.addObject("growingEndDate", growingEndDate);
	        mav.addObject("harvestStartDate", harvestStartDate);
	        mav.addObject("harvestEndDate", harvestEndDate);
	        mav.addObject("currentStage", currentStage);

	        mav.addObject("requisitions", requisitions);
	        mav.addObject("requisitionTotal", allRequisitions.size());
	        mav.addObject("requisitionDraftCount", requisitionDraftCount);
	        mav.addObject("r9yMnTm4NSzvG9rrwjM2ec8xZgh1cafXH8", r9yMnTm4NSzvG9rrwjM2ec8xZgh1cafXH8);
	        mav.addObject("requisitionApprovedCount", requisitionApprovedCount);
	        mav.addObject("requisitionRejectedCount", requisitionRejectedCount);
	        mav.addObject("selectedRequisitionStatus", selectedRequisitionStatus);
	        mav.addObject("canCreateRequisition", canCreateRequisition);
	        mav.addObject("requisitionSuccess", requisitionSuccess);
	        mav.addObject("requisitionError", requisitionError);
	        mav.addObject("requisitionMonthlyLimit", requisitionMonthlyLimit);
	        mav.addObject("requisitionMonthlyUsed", requisitionMonthlyUsed);
	        mav.addObject("requisitionMonthlyRemaining", requisitionMonthlyRemaining);
	        mav.addObject("hasMonthlyQuota", hasMonthlyQuota);

	        mav.addObject("activeTab", activeTab);

	        System.out.println("===== FARMER REGISTERED CYCLE DETAIL =====");
	        System.out.println("path cycleId = " + cycleId);
	        System.out.println("real cycleId = " + realCycleId);
	        System.out.println("registerId = " + register.getRegisterId());
	        System.out.println("register status = " + register.getRegStatus());
	        System.out.println("cycle status = " + cycle.getStatus());
	        System.out.println("canReportProblem = " + canReportProblem);
	        System.out.println("nextReportNumber = " + nextReportNumber);
	        System.out.println("canCreateRequisition = " + canCreateRequisition);

	        return mav;
	    }
	    
	    @GetMapping("/broker/cycle/{cycleId}/approved-farmer/{farmerId}")
	    public ModelAndView brokerApprovedFarmerDetail(
	            @PathVariable("cycleId") int cycleId,
	            @PathVariable("farmerId") int farmerId,
	            @RequestParam(name = "tab", required = false, defaultValue = "overview") String tab,
	            @RequestParam(name = "replySuccess", required = false) Boolean replySuccess,
	            @RequestParam(name = "replyError", required = false) String replyError,
	            HttpSession session) {

	        /* =====================================================
	         * CHECK BROKER LOGIN
	         * ===================================================== */
	        if (session.getAttribute("brokerId") == null) {
	            return new ModelAndView("redirect:/broker/login");
	        }

	        /* =====================================================
	         * CYCLE
	         * ===================================================== */
	        CropCycle cycle = cropCycleService.findById(cycleId).orElse(null);

	        if (cycle == null) {
	            return new ModelAndView("redirect:/broker/cycles");
	        }

	        /* =====================================================
	         * FARMER
	         * ===================================================== */
	        Farmer farmer = farmerService.findById(farmerId).orElse(null);

	        if (farmer == null) {
	            return new ModelAndView("redirect:/broker/cycle/" + cycleId + "/approved-farmers");
	        }

	        /* =====================================================
	         * REGISTER
	         * ===================================================== */
	        List<CycleRegister> registers = cycleRegisterService.findByCycleIdAndFarmerIdAndStatus(
	                cycleId, farmerId, "APPROVED"
	        );

	        if (registers == null || registers.isEmpty()) {
	            return new ModelAndView("redirect:/broker/cycle/" + cycleId + "/approved-farmers");
	        }

	        CycleRegister register = registers.get(0);

			LocalDate growingStartDate =
			        register.getScheduledPlantDate();
			
			LocalDate harvestStartDate =
			        register.getScheduledHarvestDate();
			
			LocalDate growingEndDate = null;
			
			// วันสิ้นสุดช่วงเพาะปลูก = 1 วันก่อนเก็บเกี่ยว
			if (harvestStartDate != null) {
			    growingEndDate = harvestStartDate.minusDays(1);
			
			    if (growingStartDate != null
			            && growingEndDate.isBefore(growingStartDate)) {
			        growingEndDate = growingStartDate;
			    }
			}
			
			// วันสิ้นสุดช่วงเก็บเกี่ยวตามรอบ
			LocalDate harvestEndDate = cycle.getEndHarvestDate();
			
			if (harvestStartDate != null) {
			    if (harvestEndDate == null
			            || harvestEndDate.isBefore(harvestStartDate)) {
			        harvestEndDate = harvestStartDate;
			    }
			}


	        /* =====================================================
	         * LAND
	         * ===================================================== */
	        List<Farmland> lands = farmlandService.findByRegisterId(register.getRegisterId());
	        if (lands == null) {
	            lands = new ArrayList<>();
	        }

	        /* =====================================================
	         * INITIAL ALLOCATION
	         * ===================================================== */
	        ItemRequisition initialAllocation = itemRequisitionRepository
	                .findByRegisterIdAndTypeWithDetails(register.getRegisterId(), "INITIAL_ALLOCATION")
	                .orElse(null);

	        /* =====================================================
	         * PROBLEM REPORTS
	         * ===================================================== */
	        List<CropMonitoring> monitorings = cropMonitoringService.findByRegisterId(register.getRegisterId());
	        if (monitorings == null) {
	            monitorings = new ArrayList<>();
	        }

	        /* =====================================================
	         * REQUISITIONS
	         * ===================================================== */
	        List<ItemRequisition> requisitions = itemRequisitionService.findFarmerRequisitions(
	                farmerId, register.getRegisterId(), null
	        );

	        if (requisitions == null) {
	            requisitions = new ArrayList<>();
	        }

	        requisitions = requisitions.stream()
	                .filter(req -> {
	                    if (req == null) {
	                        return false;
	                    }
	                    if (req.getRequisitionType() == null) {
	                        return true;
	                    }
	                    return !"INITIAL_ALLOCATION".equalsIgnoreCase(String.valueOf(req.getRequisitionType()));
	                })
	                .collect(Collectors.toList());

	        /* =====================================================
	         * REQUISITION COUNTS
	         * ===================================================== */
	        long requisitionSubmittedCount = requisitions.stream()
	                .filter(req -> "SUBMITTED".equalsIgnoreCase(req.getStatus()))
	                .count();

	        long requisitionApprovedCount = requisitions.stream()
	                .filter(req -> "APPROVED".equalsIgnoreCase(req.getStatus()))
	                .count();

	        long requisitionRejectedCount = requisitions.stream()
	                .filter(req -> "REJECTED".equalsIgnoreCase(req.getStatus()))
	                .count();

	        /* =====================================================
	         * PURCHASE
	         * ===================================================== */
	        List<PurchaseOrder> purchases = purchaseOrderService.findByRegisterId(register.getRegisterId());
	        if (purchases == null) {
	            purchases = new ArrayList<>();
	        }

	        BigDecimal totalPurchaseQuantity = purchases.stream()
	                .map(PurchaseOrder::getNetQuantity)
	                .filter(Objects::nonNull)
	                .reduce(BigDecimal.ZERO, BigDecimal::add);

	        BigDecimal totalPurchaseRevenue = purchases.stream()
	                .map(PurchaseOrder::getTotalPrice)
	                .filter(Objects::nonNull)
	                .reduce(BigDecimal.ZERO, BigDecimal::add);

	        /* =====================================================
	         * CAN ADD PURCHASE
	         * ===================================================== */
	        LocalDate today = LocalDate.now();

	        boolean isCycleInProgress = "PROGRESS".equalsIgnoreCase(cycle.getStatus());

	        boolean harvestStarted = register.getScheduledHarvestDate() != null
	                && !today.isBefore(register.getScheduledHarvestDate());

	        boolean canAddPurchase = isCycleInProgress && harvestStarted;

	        /* =====================================================
	         * PERFORMANCE
	         * ===================================================== */
	        boolean hasPerformance = !purchases.isEmpty();
	        FarmerCycleHistoryDetailDTO performance = null;
	        String performanceStatus = "NO_DATA";

	        if (hasPerformance) {
	            performance = farmerCycleHistoryDetailService.buildDetail(register);

	            BigDecimal netIncome = performance.getNetIncome() == null
	                    ? BigDecimal.ZERO
	                    : performance.getNetIncome();

	            int result = netIncome.compareTo(BigDecimal.ZERO);

	            if (result > 0) {
	                performanceStatus = "PROFIT";
	            } else if (result < 0) {
	                performanceStatus = "LOSS";
	            } else {
	                performanceStatus = "BREAK_EVEN";
	            }
	        }

	        String activeTab = "overview";

	        if ("monitoring".equalsIgnoreCase(tab)) {
	            activeTab = "monitoring";
	        } else if ("requisition".equalsIgnoreCase(tab)) {
	            activeTab = "requisition";
	        } else if ("performance".equalsIgnoreCase(tab)) {
	            activeTab = "performance";
	        }

	        /* =====================================================
	         * MODEL
	         * ===================================================== */
	        ModelAndView mav = new ModelAndView("broker_approved_farmer_detail");

	        // BASIC
	        mav.addObject("cycle", cycle);
	        mav.addObject("farmer", farmer);
	        mav.addObject("register", register);
	        mav.addObject("activeTab", activeTab);

	        // LAND
	        mav.addObject("lands", lands);
	        mav.addObject("landCount", lands.size());

	        // ALLOCATION
	        mav.addObject("initialAllocation", initialAllocation);

	        // PROBLEM REPORT
	        mav.addObject("monitorings", monitorings);

	        // BROKER REPLY MESSAGE
	        mav.addObject("replySuccess", replySuccess);
	        mav.addObject("replyError", replyError);

	        // REQUISITION
	        mav.addObject("requisitions", requisitions);
	        mav.addObject("requisitionTotal", requisitions.size());
	        mav.addObject("requisitionSubmittedCount", requisitionSubmittedCount);
	        mav.addObject("requisitionApprovedCount", requisitionApprovedCount);
	        mav.addObject("requisitionRejectedCount", requisitionRejectedCount);

	        // PURCHASE
	        mav.addObject("purchases", purchases);
	        mav.addObject("totalPurchaseQuantity", totalPurchaseQuantity);
	        mav.addObject("totalPurchaseRevenue", totalPurchaseRevenue);
	        mav.addObject("canAddPurchase", canAddPurchase);
	        mav.addObject("today", today);

	        mav.addObject("hasPerformance", hasPerformance);
	        mav.addObject("performance", performance);
	        mav.addObject("performanceStatus", performanceStatus);
	        
	        mav.addObject("growingStartDate", growingStartDate);
	        mav.addObject("growingEndDate", growingEndDate);

	        mav.addObject("harvestStartDate", harvestStartDate);
	        mav.addObject("harvestEndDate", harvestEndDate);

	        return mav;
	    }
	    
	    @GetMapping("/farmer/profile")
	    public ModelAndView profile(HttpSession session){

	        Integer farmerId=(Integer)session.getAttribute("farmerId");

	        if(farmerId==null){
	            return new ModelAndView("redirect:/");
	        }

	        Farmer farmer=farmerService.findById(farmerId).orElseThrow();

	        ModelAndView mav=new ModelAndView("farmer_profile");
	        mav.addObject("farmer",farmer);

	        return mav;
	    }
	    
	    @PostMapping("/farmer/profile/update")
	    public ModelAndView updateProfile(
	            @ModelAttribute Farmer form,
	            @RequestParam("image") MultipartFile image,
	            HttpSession session)throws Exception{

	        Integer farmerId=(Integer)session.getAttribute("farmerId");

	        Farmer farmer=farmerService.findById(farmerId).orElseThrow();

	        farmer.setFirstname(form.getFirstname());
	        farmer.setLastname(form.getLastname());
	        farmer.setPhoneNumber(form.getPhoneNumber());
	        farmer.setAddress(form.getAddress());

	        if(!image.isEmpty()){

	            String fileName=
	                    System.currentTimeMillis()+"_"+image.getOriginalFilename();

	            Path uploadPath=
	                    Paths.get("src/main/resources/static/uploads/profile");

	            Files.createDirectories(uploadPath);

	            image.transferTo(uploadPath.resolve(fileName));

	            farmer.setProfileImagePath(fileName);
	        }

	        farmerService.save(farmer);

	        return new ModelAndView("redirect:/farmer/profile?success");
	    }
	    
	    @GetMapping("/farmer/registered-cycle/history/{registerId}")
	    public ModelAndView showFarmerCycleHistoryDetail(
	            @PathVariable("registerId") int registerId,
	            HttpSession session) {


	        Integer farmerId =
	                (Integer) session.getAttribute("farmerId");

	        if (farmerId == null) {
	            return new ModelAndView("redirect:/");
	        }

	        Farmer farmer =
	                farmerService
	                        .findById(farmerId)
	                        .orElse(null);

	        if (farmer == null) {
	            return new ModelAndView("redirect:/");
	        }

	        CycleRegister register =
	                cycleRegisterService
	                        .findHistoryRegisterForFarmer(
	                                registerId,
	                                farmerId
	                        )
	                        .orElse(null);


	        if (register == null) {

	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycles?tab=history"
	            );
	        }


	        CropCycle cycle =
	                register.getCycle();


	        int cycleId =
	                cycle.getCyleId();



	        FarmerCycleHistoryDetailDTO history =
	                farmerCycleHistoryDetailService
	                        .buildDetail(register);


	        List<Farmland> lands =
	                farmlandService.findByRegisterId(register.getRegisterId());



	        ItemRequisition initialAllocation =
	                itemRequisitionRepository
	                        .findByRegisterIdAndTypeWithDetails(
	                                register.getRegisterId(),
	                                "INITIAL_ALLOCATION"
	                        )
	                        .orElse(null);

	        List<CropMonitoring> monitorings =
	                cropMonitoringService
	                        .findByRegisterId(
	                                register.getRegisterId()
	                        );
	        
	        /* =====================================================
	         * ADDITIONAL REQUISITIONS
	         * ===================================================== */

	        List<ItemRequisition> requisitions =
	                itemRequisitionService
	                        .findFarmerRequisitions(
	                                farmerId,
	                                register.getRegisterId(),
	                                null
	                        );

	        if (requisitions == null) {
	            requisitions = new ArrayList<>();
	        }

	        /*
	         * ไม่เอา INITIAL_ALLOCATION
	         * เพราะอันนั้นคือปัจจัยการผลิตเริ่มต้น
	         */
	        requisitions =
	                requisitions
	                        .stream()
	                        .filter(req -> {

	                            if (req == null) {
	                                return false;
	                            }

	                            if (req.getRequisitionType() == null) {
	                                return true;
	                            }

	                            return !"INITIAL_ALLOCATION"
	                                    .equalsIgnoreCase(
	                                            String.valueOf(
	                                                    req.getRequisitionType()
	                                            )
	                                    );
	                        })
	                        .collect(Collectors.toList());


	        long requisitionDraftCount =
	                requisitions.stream()
	                        .filter(req ->
	                                "DRAFT".equalsIgnoreCase(
	                                        req.getStatus()
	                                )
	                        )
	                        .count();


	        long requisitionSubmittedCount =
	                requisitions.stream()
	                        .filter(req ->
	                                "SUBMITTED".equalsIgnoreCase(
	                                        req.getStatus()
	                                )
	                        )
	                        .count();


	        long requisitionApprovedCount =
	                requisitions.stream()
	                        .filter(req ->
	                                "APPROVED".equalsIgnoreCase(
	                                        req.getStatus()
	                                )
	                        )
	                        .count();


	        long requisitionRejectedCount =
	                requisitions.stream()
	                        .filter(req ->
	                                "REJECTED".equalsIgnoreCase(
	                                        req.getStatus()
	                                )
	                        )
	                        .count();


	        ModelAndView mav =
	                new ModelAndView(
	                        "farmer_cycle_history_detail"
	                );


	        mav.addObject(
	                "history",
	                history
	        );
	        
	        mav.addObject("farmer",farmer);
	        
	        mav.addObject(
	                "cycle",
	                cycle
	        );


	        mav.addObject(
	                "register",
	                register
	        );


	        mav.addObject(
	                "lands",
	                lands
	        );


	        mav.addObject(
	                "landCount",
	                lands.size()
	        );

	        mav.addObject(
	                "initialAllocation",
	                initialAllocation
	        );


	  
	        mav.addObject(
	                "monitorings",
	                monitorings
	        );


	  

	        mav.addObject(
	                "canMonitor",
	                false
	        );


	 
	        mav.addObject(
	                "firstname",
	                session.getAttribute("firstname")
	        );


	        mav.addObject(
	                "lastname",
	                session.getAttribute("lastname")
	        );
	        
	        mav.addObject(
	                "requisitions",
	                requisitions
	        );

	        mav.addObject(
	                "requisitionTotal",
	                requisitions.size()
	        );

	        mav.addObject(
	                "requisitionDraftCount",
	                requisitionDraftCount
	        );

	        mav.addObject(
	                "requisitionSubmittedCount",
	                requisitionSubmittedCount
	        );

	        mav.addObject(
	                "requisitionApprovedCount",
	                requisitionApprovedCount
	        );

	        mav.addObject(
	                "requisitionRejectedCount",
	                requisitionRejectedCount
	        );


	        return mav;
	    }
	    
	    @GetMapping("/farmer/requisitions")
	    public ModelAndView farmerRequisitionList(
	            @RequestParam(
	                    name = "registerId",
	                    required = false
	            ) Integer registerId,
	            @RequestParam(
	                    name = "status",
	                    required = false
	            ) String status,
	            HttpSession session) {

	        Integer farmerId =
	                (Integer) session.getAttribute("farmerId");

	        if (farmerId == null) {
	            return new ModelAndView("redirect:/");
	        }

	        List<ItemRequisition> requisitions =
	                itemRequisitionService
	                        .findFarmerRequisitions(
	                                farmerId,
	                                registerId,
	                                status
	                        );

	        ModelAndView mav =
	                new ModelAndView(
	                        "farmer_requisition_list"
	                );

	        mav.addObject(
	                "requisitions",
	                requisitions
	        );

	        mav.addObject(
	                "approvedCycles",
	                itemRequisitionService.findApprovedProgressCycles(farmerId)
	        );

	        mav.addObject("selectedRegisterId", registerId);
	        mav.addObject("selectedStatus", status);
	        mav.addObject("total", requisitions.size());

	        mav.addObject(
	                "success",
	                session.getAttribute(
	                        "requisitionSuccess"
	                )
	        );

	        session.removeAttribute("requisitionSuccess");

	        return mav;
	    }

	    @GetMapping("/farmer/requisition/add")
	    public ModelAndView showAddRequisition(
	            @RequestParam("registerId") int registerId,
	            HttpSession session) {

	        Integer farmerId =
	                (Integer) session.getAttribute("farmerId");

	        if (farmerId == null) {
	            return new ModelAndView("redirect:/");
	        }


	        Farmer farmer =
	                farmerService
	                        .findById(farmerId)
	                        .orElse(null);

	        if (farmer == null) {
	            return new ModelAndView("redirect:/");
	        }

	        List<CycleRegister> availableRegisters =
	                itemRequisitionService
	                        .findApprovedProgressCycles(farmerId);


	        CycleRegister register =
	                availableRegisters
	                        .stream()
	                        .filter(r ->
	                                r.getRegisterId() == registerId
	                        )
	                        .findFirst()
	                        .orElse(null);


	        if (register == null
	                || register.getCycle() == null) {

	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycles"
	            );
	        }


	        RequisitionFormDTO form =
	                new RequisitionFormDTO();

	        form.setRegisterId(registerId);


	
	        ModelAndView mav =
	                new ModelAndView(
	                        "farmer_requisition_form"
	                );


	        mav.addObject(
	                "requisitionForm",
	                form
	        );


	        // สำคัญ: ส่งข้อมูลเกษตรกรไปหน้า JSP
	        mav.addObject(
	                "farmer",
	                farmer
	        );


	        mav.addObject(
	                "chemicalItems",
	                itemRequisitionService
	                        .findChemicalItems()
	        );


	        mav.addObject(
	                "approvedCycles",
	                availableRegisters
	        );


	        mav.addObject(
	                "cycle",
	                register.getCycle()
	        );


	        mav.addObject(
	                "register",
	                register
	        );


	        mav.addObject(
	                "returnCycleId",
	                register
	                        .getCycle()
	                        .getCyleId()
	        );


	        mav.addObject(
	                "editMode",
	                false
	        );


	        return mav;
	    }

	    @PostMapping("/farmer/requisition/save-draft")
	    public ModelAndView saveRequisitionDraft(

	            @ModelAttribute("requisitionForm")
	            RequisitionFormDTO form,

	            @RequestParam(
	                    name = "plotImages",
	                    required = false
	            )
	            MultipartFile[] plotImages,

	            HttpSession session) {


	        Integer farmerId =
	                (Integer) session.getAttribute(
	                        "farmerId"
	                );


	        if (farmerId == null) {

	            return new ModelAndView(
	                    "redirect:/"
	            );
	        }


	        try {

	            ItemRequisition requisition =
	                    itemRequisitionService
	                            .createDraft(
	                                    form,
	                                    farmerId
	                            );


	            itemRequisitionImageService
	                    .saveImages(
	                            requisition,
	                            plotImages
	                    );


	            session.setAttribute(
	                    "requisitionSuccess",
	                    "บันทึกแบบร่างใบเบิกเรียบร้อยแล้ว"
	            );


	            return new ModelAndView(
	                    "redirect:/farmer/requisition/"
	                    + requisition.getRequisitionId()
	            );


	        } catch (IllegalArgumentException e) {


	            ModelAndView mav =
	                    new ModelAndView(
	                            "farmer_requisition_form"
	                    );


	            mav.addObject(
	                    "requisitionForm",
	                    form
	            );


	            mav.addObject(
	                    "approvedCycles",
	                    itemRequisitionService
	                            .findApprovedProgressCycles(
	                                    farmerId
	                            )
	            );


	            mav.addObject(
	                    "chemicalItems",
	                    itemRequisitionService
	                            .findChemicalItems()
	            );


	            Farmer farmer =
	                    farmerService
	                            .findById(
	                                    farmerId
	                            )
	                            .orElse(null);


	            mav.addObject(
	                    "farmer",
	                    farmer
	            );


	            mav.addObject(
	                    "error",
	                    e.getMessage()
	            );


	            mav.addObject(
	                    "editMode",
	                    false
	            );


	            if (form.getRegisterId() != null) {

	                cycleRegisterService
	                        .findById(
	                                form.getRegisterId()
	                        )
	                        .ifPresent(
	                                register -> {

	                                    if (register.getCycle() != null) {

	                                        mav.addObject(
	                                                "returnCycleId",
	                                                register
	                                                        .getCycle()
	                                                        .getCyleId()
	                                        );
	                                    }
	                                }
	                        );
	            }


	            return mav;
	        }
	    }
	    
	    @GetMapping("/farmer/requisition/{requisitionId}")
	    public ModelAndView requisitionDetail(
	            @PathVariable("requisitionId") int requisitionId,
	            @RequestParam(
	                    name = "from",
	                    required = false
	            ) String from,
	            HttpSession session) {

	        Integer farmerId =
	                (Integer) session.getAttribute("farmerId");

	        if (farmerId == null) {
	            return new ModelAndView("redirect:/");
	        }


	        try {

	            ItemRequisition requisition =
	                    itemRequisitionService
	                            .findOwnedRequisition(
	                                    requisitionId,
	                                    farmerId
	                            );


	            if (requisition.getCycle() == null
	                    || requisition.getCycle().getCycle() == null) {

	                return new ModelAndView(
	                        "redirect:/farmer/registered-cycles"
	                );
	            }


	            CycleRegister register =
	                    requisition.getCycle();


	            int cycleId =
	                    register
	                            .getCycle()
	                            .getCyleId();


	            int registerId =
	                    register.getRegisterId();


	        
	            Farmer farmer =
	                    farmerService
	                            .findById(farmerId)
	                            .orElse(null);


	   
	            String backUrl;


	            if ("history".equalsIgnoreCase(from)) {

	                backUrl =
	                        "/farmer/registered-cycle/history/"
	                        + registerId
	                        + "?tab=requisition";

	            } else {

	                backUrl =
	                        "/farmer/registered-cycle/detail/"
	                        + cycleId
	                        + "?tab=requisition";
	            }

	            List<String> requisitionImagePaths =
	                    itemRequisitionImageService
	                            .findByRequisitionId(
	                                    requisitionId
	                            )
	                            .stream()
	                            .map(
	                                    ItemRequisitionImage::getImagePath
	                            )
	                            .toList();

	            ModelAndView mav =
	                    new ModelAndView(
	                            "farmer_requisition_detail"
	                    );


	            mav.addObject(
	                    "requisition",
	                    requisition
	            );


	            mav.addObject(
	                    "farmer",
	                    farmer
	            );


	            mav.addObject(
	                    "totalPrice",
	                    itemRequisitionService
	                            .calculateTotal(
	                                    requisition
	                            )
	            );


	            mav.addObject(
	                    "requisitionImagePaths",
	                    requisitionImagePaths
	            );


	            mav.addObject(
	                    "backUrl",
	                    backUrl
	            );


	            mav.addObject(
	                    "fromHistory",
	                    "history".equalsIgnoreCase(from)
	            );


	            mav.addObject(
	                    "registerId",
	                    registerId
	            );


	            mav.addObject(
	                    "returnCycleId",
	                    cycleId
	            );


	            mav.addObject(
	                    "success",
	                    session.getAttribute(
	                            "requisitionSuccess"
	                    )
	            );
	            
	            mav.addObject(
	                    "requisitionImagePaths",
	                    requisitionImagePaths
	            );	


	            session.removeAttribute(
	                    "requisitionSuccess"
	            );


	            return mav;


	        } catch (IllegalArgumentException e) {

	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycles"
	            );
	        }
	    }
	    
	    @GetMapping("/farmer/requisition/edit/{requisitionId}")
	    public ModelAndView editRequisition(
	            @PathVariable("requisitionId")
	            int requisitionId,
	            HttpSession session) {


	        Integer farmerId =
	                (Integer) session.getAttribute(
	                        "farmerId"
	                );

	        Farmer farmer =
	                farmerService
	                        .findById(farmerId)
	                        .orElse(null);

	       
	        if (farmerId == null) {
	            return new ModelAndView(
	                    "redirect:/"
	            );
	        }


	        try {


	            ItemRequisition requisition =
	                    itemRequisitionService
	                            .findOwnedRequisition(
	                                    requisitionId,
	                                    farmerId
	                            );


	            if (!"DRAFT".equalsIgnoreCase(
	                    requisition.getStatus()
	            )) {

	                throw new IllegalArgumentException(
	                        "สามารถแก้ไขได้เฉพาะใบเบิกแบบร่าง"
	                );
	            }


	            RequisitionFormDTO form =
	                    itemRequisitionService
	                            .createEditForm(
	                                    requisition
	                            );


	            int cycleId =
	                    requisition
	                            .getCycle()
	                            .getCycle()
	                            .getCyleId();


	            ModelAndView mav =
	                    new ModelAndView(
	                            "farmer_requisition_form"
	                    );


	            mav.addObject(
	                    "requisitionForm",
	                    form
	            );


	            mav.addObject(
	                    "chemicalItems",
	                    itemRequisitionService
	                            .findChemicalItems()
	            );


	            mav.addObject(
	                    "approvedCycles",
	                    itemRequisitionService
	                            .findApprovedProgressCycles(
	                                    farmerId
	                            )
	            );


	            mav.addObject(
	                    "returnCycleId",
	                    cycleId
	            );
	            
	            mav.addObject(
	                    "farmer",
	                    farmer
	            );


	            mav.addObject(
	                    "editMode",
	                    true
	            );


	            return mav;


	        } catch (
	                IllegalArgumentException e
	        ) {

	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycles"
	            );
	        }
	    }

	    @PostMapping("/farmer/requisition/update-draft")
	    public ModelAndView updateRequisitionDraft(

	            @ModelAttribute("requisitionForm")
	            RequisitionFormDTO form,

	            HttpSession session) {


	        /* =====================================================
	         * LOGIN
	         * ===================================================== */

	        Integer farmerId =
	                (Integer) session.getAttribute(
	                        "farmerId"
	                );


	        if (farmerId == null) {

	            return new ModelAndView(
	                    "redirect:/"
	            );
	        }


	        /* =====================================================
	         * CHECK REQUISITION ID
	         * ===================================================== */

	        if (form.getRequisitionId() == null) {

	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycles"
	            );
	        }


	        try {


	            /* =====================================================
	             * UPDATE
	             * ===================================================== */

	            ItemRequisition requisition =
	                    itemRequisitionService
	                            .updateDraft(
	                                    form.getRequisitionId(),
	                                    form,
	                                    farmerId
	                            );


	            /* =====================================================
	             * GET CYCLE
	             * ===================================================== */

	            int cycleId =
	                    requisition
	                            .getCycle()
	                            .getCycle()
	                            .getCyleId();


	            /* =====================================================
	             * SUCCESS MESSAGE
	             * ===================================================== */

	            session.setAttribute(
	                    "requisitionSuccess",
	                    "แก้ไขแบบร่างใบเบิกเรียบร้อยแล้ว"
	            );


	            /* =====================================================
	             * BACK TO REGISTERED CYCLE -> REQUISITION TAB
	             * ===================================================== */

	            return new ModelAndView(

	                    "redirect:/farmer/registered-cycle/detail/"
	                    + cycleId
	                    + "?tab=requisition"

	            );


	        } catch (IllegalArgumentException e) {


	            /* =====================================================
	             * ERROR
	             * ===================================================== */

	            ModelAndView mav =
	                    new ModelAndView(
	                            "farmer_requisition_form"
	                    );


	            mav.addObject(
	                    "requisitionForm",
	                    form
	            );


	            mav.addObject(
	                    "chemicalItems",
	                    itemRequisitionService
	                            .findChemicalItems()
	            );


	            mav.addObject(
	                    "approvedCycles",
	                    itemRequisitionService
	                            .findApprovedProgressCycles(
	                                    farmerId
	                            )
	            );


	            /*
	             * หา cycleId กลับมาให้ปุ่มย้อนยังใช้ได้
	             */

	            try {

	                ItemRequisition requisition =
	                        itemRequisitionService
	                                .findOwnedRequisition(
	                                        form.getRequisitionId(),
	                                        farmerId
	                                );


	                if (requisition.getCycle() != null
	                        &&
	                        requisition.getCycle()
	                                .getCycle() != null) {

	                    mav.addObject(
	                            "returnCycleId",
	                            requisition
	                                    .getCycle()
	                                    .getCycle()
	                                    .getCyleId()
	                    );
	                }

	            } catch (Exception ignored) {

	            }


	            mav.addObject(
	                    "error",
	                    e.getMessage()
	            );


	            mav.addObject(
	                    "editMode",
	                    true
	            );


	            return mav;
	        }
	    }

	    @PostMapping(
	            "/farmer/requisition/delete/{requisitionId}"
	    )
	    public ModelAndView deleteRequisitionDraft(
	            @PathVariable("requisitionId")
	            int requisitionId,
	            HttpSession session) {


	        Integer farmerId =
	                (Integer) session.getAttribute(
	                        "farmerId"
	                );


	        if (farmerId == null) {
	            return new ModelAndView(
	                    "redirect:/"
	            );
	        }


	        try {


	            /*
	             * จำ Cycle ก่อนลบ
	             */

	            ItemRequisition requisition =
	                    itemRequisitionService
	                            .findOwnedRequisition(
	                                    requisitionId,
	                                    farmerId
	                            );


	            int cycleId =
	                    requisition
	                            .getCycle()
	                            .getCycle()
	                            .getCyleId();


	            itemRequisitionService
	                    .deleteDraft(
	                            requisitionId,
	                            farmerId
	                    );


	            session.setAttribute(
	                    "requisitionSuccess",
	                    "ลบแบบร่างใบเบิกเรียบร้อยแล้ว"
	            );


	            return new ModelAndView(

	                    "redirect:/farmer/registered-cycle/detail/"
	                    + cycleId
	                    + "?tab=requisition"

	            );


	        } catch (
	                IllegalArgumentException e
	        ) {


	            session.setAttribute(
	                    "requisitionError",
	                    e.getMessage()
	            );


	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycles"
	            );
	        }
	    }

	    @PostMapping(
	            "/farmer/requisition/submit/{requisitionId}"
	    )
	    public ModelAndView submitRequisition(
	            @PathVariable("requisitionId")
	            int requisitionId,
	            HttpSession session) {


	        Integer farmerId =
	                (Integer) session.getAttribute(
	                        "farmerId"
	                );


	        if (farmerId == null) {
	            return new ModelAndView(
	                    "redirect:/"
	            );
	        }


	        try {


	            ItemRequisition requisition =
	                    itemRequisitionService
	                            .findOwnedRequisition(
	                                    requisitionId,
	                                    farmerId
	                            );


	            int cycleId =
	                    requisition
	                            .getCycle()
	                            .getCycle()
	                            .getCyleId();


	            itemRequisitionService
	                    .submit(
	                            requisitionId,
	                            farmerId
	                    );


	            session.setAttribute(
	                    "requisitionSuccess",
	                    "ส่งใบเบิกให้โบรกเกอร์เรียบร้อยแล้ว"
	            );


	            return new ModelAndView(

	                    "redirect:/farmer/registered-cycle/detail/"
	                    + cycleId
	                    + "?tab=requisition"

	            );


	        } catch (
	                IllegalArgumentException e
	        ) {


	            session.setAttribute(
	                    "requisitionError",
	                    e.getMessage()
	            );


	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycles"
	            );
	        }
	    }
	    
	    @GetMapping("/broker/requisitions")
	    public ModelAndView brokerRequisitionList(
	            @RequestParam(
	                    name = "cycleId",
	                    required = false
	            ) Integer cycleId,
	            @RequestParam(
	                    name = "status",
	                    required = false
	            ) String status,
	            @RequestParam(
	                    name = "success",
	                    required = false
	            ) String success,
	            HttpSession session) {

	        if (session.getAttribute("brokerId") == null) {

	            return new ModelAndView(
	                    "redirect:/broker/login"
	            );
	        }

	        List<BrokerRequisitionListDTO> requisitions =
	                brokerRequisitionService
	                        .findRequisitions(
	                                cycleId,
	                                status
	                        );

	        ModelAndView mav =
	                new ModelAndView(
	                        "broker_requisition_list"
	                );

	        mav.addObject(
	                "requisitions",
	                requisitions
	        );

	        mav.addObject(
	                "cycles",
	                cropCycleService.findAll()
	        );

	        mav.addObject(
	                "selectedCycleId",
	                cycleId
	        );

	        mav.addObject(
	                "selectedStatus",
	                status
	        );

	        mav.addObject(
	                "total",
	                requisitions.size()
	        );

	        mav.addObject(
	                "success",
	                success
	        );

	        return mav;
	    }

	    /* =========================================================
	     * BROKER REQUISITION DETAIL
	     * ========================================================= */


@GetMapping("/broker/requisition/{requisitionId}")
public ModelAndView brokerRequisitionDetail(

        @PathVariable("requisitionId")
        int requisitionId,

        @RequestParam(
                name = "success",
                required = false
        )
        String success,

        @RequestParam(
                name = "from",
                required = false
        )
        String from,

        @RequestParam(
                name = "fromCycleId",
                required = false
        )
        Integer fromCycleId,

        HttpSession session) {

    // ตรวจสอบการเข้าสู่ระบบโบรกเกอร์
    if (session.getAttribute("brokerId") == null) {
        return new ModelAndView(
                "redirect:/broker/login"
        );
    }

    try {

        // ดึงรายละเอียดใบเบิก
        ItemRequisition requisition =
                brokerRequisitionService.findDetail(
                        requisitionId
                );

        if (requisition == null
                || requisition.getCycle() == null
                || requisition.getCycle().getCycle() == null) {

            return new ModelAndView(
                    "redirect:/broker/requisitions"
            );
        }

        // ดึงการลงทะเบียนและรอบเพาะปลูก
        CycleRegister register = requisition.getCycle();
        CropCycle cycle = register.getCycle();

        // ดึงข้อมูลเกษตรกร
        Farmer farmer =
                brokerRequisitionService.findFarmer(
                        requisition
                );

        if (farmer == null) {
            return new ModelAndView(
                    "redirect:/broker/requisitions"
            );
        }

        // รูปภาพประกอบใบเบิก
        List<String> requisitionImagePaths =
                itemRequisitionImageService
                        .findByRequisitionId(requisitionId)
                        .stream()
                        .map(ItemRequisitionImage::getImagePath)
                        .toList();

        // กำหนดเส้นทางย้อนกลับ
        String backUrl;
        boolean historyView = false;

        if ("list".equalsIgnoreCase(from)) {

            // มาจากหน้ารายการใบเบิกทั้งหมด
            backUrl = "/broker/requisitions";

        } else if (
                "history".equalsIgnoreCase(from)
                && "APPROVED".equalsIgnoreCase(
                        register.getRegStatus()
                )
                && (
                    "CLOSE".equalsIgnoreCase(
                            cycle.getStatus()
                    )
                    || "COMPLETED".equalsIgnoreCase(
                            cycle.getStatus()
                    )
                )
        ) {

            // มาจากหน้าประวัติการเพาะปลูก
            historyView = true;

            backUrl = "/broker/farmer/"
                    + farmer.getFarmerId()
                    + "/history/"
                    + register.getRegisterId()
                    + "?tab=requisition";

            if (fromCycleId != null && fromCycleId > 0) {
                backUrl += "&fromCycleId=" + fromCycleId;
            }

        } else {

            // มาจากหน้าเกษตรกรที่อนุมัติแล้ว
            backUrl = "/broker/cycle/"
                    + cycle.getCyleId()
                    + "/approved-farmer/"
                    + farmer.getFarmerId()
                    + "?tab=requisition";
        }

        // ส่งข้อมูลให้ JSP
        ModelAndView mav =
                new ModelAndView(
                        "broker_requisition_detail"
                );

        mav.addObject("requisition", requisition);
        mav.addObject("farmer", farmer);
        mav.addObject("register", register);
        mav.addObject("cycle", cycle);

        mav.addObject(
                "totalPrice",
                brokerRequisitionService.calculateTotal(
                        requisition
                )
        );

        mav.addObject(
                "requisitionImagePaths",
                requisitionImagePaths
        );

        mav.addObject("backUrl", backUrl);
        mav.addObject("historyView", historyView);
        mav.addObject("from", from);
        mav.addObject("success", success);

        return mav;

    } catch (IllegalArgumentException e) {

        return new ModelAndView(
                "redirect:/broker/requisitions"
        );
    }
}



	    /* =========================================================
	     * REVIEW REQUISITION
	     * ========================================================= */

	    @PostMapping("/broker/requisition/review")
	    public ModelAndView reviewRequisition(

	            @RequestParam("requisitionId")
	            int requisitionId,

	            @RequestParam("decision")
	            String decision,

	            @RequestParam(
	                    name = "brokerRemark",
	                    required = false
	            )
	            String brokerRemark,

	            @RequestParam(
	                    name = "from",
	                    required = false
	            )
	            String from,

	            HttpSession session) {


	        /* =====================================================
	         * LOGIN
	         * ===================================================== */

	        if (session.getAttribute("brokerId") == null) {

	            return new ModelAndView(
	                    "redirect:/broker/login"
	            );
	        }


	        try {

	            /* =================================================
	             * REVIEW
	             * ================================================= */

	            itemRequisitionService
	                    .reviewRequisition(
	                            requisitionId,
	                            decision,
	                            brokerRemark
	                    );


	            String result =
	                    "APPROVED"
	                            .equalsIgnoreCase(
	                                    decision
	                            )
	                            ? "approved"
	                            : "rejected";


	            /* =================================================
	             * RETURN
	             * ================================================= */

	            String redirectUrl =
	                    "redirect:/broker/requisition/"
	                    + requisitionId
	                    + "?success="
	                    + result;


	            if (from != null
	                    && !from.trim().isEmpty()) {

	                redirectUrl +=
	                        "&from="
	                        + from;
	            }


	            return new ModelAndView(
	                    redirectUrl
	            );


	        } catch (IllegalArgumentException e) {


	            String redirectUrl =
	                    "redirect:/broker/requisition/"
	                    + requisitionId
	                    + "?success=error";


	            if (from != null
	                    && !from.trim().isEmpty()) {

	                redirectUrl +=
	                        "&from="
	                        + from;
	            }


	            return new ModelAndView(
	                    redirectUrl
	            );
	        }
	    }
	    
	    @GetMapping("/logout")
	    public ModelAndView farmerLogout(HttpSession session) {
	        session.invalidate();
	        return new ModelAndView("redirect:/");
	    }
	    
	   
	    
	    @PostMapping("/farmer/crop-monitoring/save")
	    public ModelAndView saveCropMonitoring(CropMonitoringForm form, HttpSession session) {

	        Integer farmerId = (Integer) session.getAttribute("farmerId");

	        if (farmerId == null) {
	            return new ModelAndView("redirect:/");
	        }

	        CycleRegister register = cycleRegisterService.findById(form.getRegisterId())
	                .orElse(null);

	        if (register == null) {
	            return new ModelAndView("redirect:/farmer/registered-cycles");
	        }

	        int cycleId = register.getCycle().getCyleId();

	        try {
	            cropMonitoringService.create(form, farmerId);

	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycle/detail/" + cycleId
	                            + "?monitorSuccess=true#crop-monitoring"
	            );

	        } catch (IllegalArgumentException e) {

	            System.err.println("MONITORING VALIDATION ERROR: " + e.getMessage());
	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycle/detail/" + cycleId
	                            + "?monitorError=" + java.net.URLEncoder.encode(
	                                    e.getMessage(),
	                                    java.nio.charset.StandardCharsets.UTF_8
	                            )
	                            + "#crop-monitoring"
	            );

	        } catch (Exception e) {

	            System.err.println("===== CROP MONITORING DATABASE ERROR =====");
	            e.printStackTrace();

	            Throwable cause = e;
	            while (cause.getCause() != null) {
	                cause = cause.getCause();
	                System.err.println("CAUSE: " + cause.getClass().getName() + " : " + cause.getMessage());
	            }

	            return new ModelAndView(
	                    "redirect:/farmer/registered-cycle/detail/" + cycleId
	                            + "?monitorError=" + java.net.URLEncoder.encode(
	                                    "ไม่สามารถบันทึกข้อมูลได้ กรุณาตรวจสอบข้อมูลอีกครั้ง",
	                                    java.nio.charset.StandardCharsets.UTF_8
	                            )
	                            + "#crop-monitoring"
	            );
	        }
	    }
	    
	    @PostMapping("/broker/cycle/delete/{cycleId}")
	    public ModelAndView deleteCycle(@PathVariable("cycleId") int cycleId, HttpSession session) {
	        // ตรวจสอบสถานะการเข้าสู่ระบบของโบรกเกอร์
	        if (session.getAttribute("brokerId") == null) {
	            return new ModelAndView("redirect:/");
	        }

	        try {
	            cropCycleService.deleteCascade(cycleId);
	            return new ModelAndView("redirect:/broker/cycles?deleteSuccess=true");

	        } catch (IllegalArgumentException e) {
	            e.printStackTrace();
	            return new ModelAndView("redirect:/broker/cycles?deleteError=notFound");

	        } catch (Exception e) {
	            e.printStackTrace();
	            return new ModelAndView("redirect:/broker/cycles?deleteError=failed");
	        }
	    }
	    
	    @PostMapping("/broker/purchase/create")
	    public ModelAndView createPurchase(
	            @ModelAttribute PurchaseOrderForm form,
	            @RequestParam("cycleId") int cycleId,
	            @RequestParam("farmerId") int farmerId,
	            HttpSession session) {

	        if (session.getAttribute("brokerId") == null) {
	            return new ModelAndView("redirect:/broker/login");
	        }
	        
	        System.out.println("registerId = " + form.getRegisterId());
	        System.out.println("purchaseDate = " + form.getPurchaseDate());
	        System.out.println("quantity = " + form.getQuantity());
	        System.out.println("wasteQuantity = " + form.getWasteQuantity());
	        
	        try {
	            purchaseOrderService.createPurchase(form);

	            return new ModelAndView("redirect:/broker/cycle/" 
	                    + cycleId + "/approved-farmer/" + farmerId 
	                    + "?purchaseSuccess=true");

	        } catch (IllegalArgumentException e) {
	            String message = java.net.URLEncoder.encode(
	                    e.getMessage(), 
	                    java.nio.charset.StandardCharsets.UTF_8
	            );

	            return new ModelAndView("redirect:/broker/cycle/" 
	                    + cycleId + "/approved-farmer/" + farmerId 
	                    + "?purchaseError=" + message);
	        }
	    }
	    

		@PostMapping("/broker/cycle/sale")
		public ModelAndView createCycleSale(
		        @ModelAttribute SaleForm form,
		        BindingResult bindingResult,
		        HttpSession session) {
		
		    if (session.getAttribute("brokerId") == null) {
		        return new ModelAndView("redirect:/broker/login");
		    }
		
		    String redirectUrl =
		            "redirect:/broker/cycle/detail/" + form.getCycleId();
		
		    if (bindingResult.hasErrors()) {
		
		        String message = java.net.URLEncoder.encode(
		                "กรุณาตรวจสอบจำนวนผลผลิต ราคาขาย และวันที่ขาย",
		                java.nio.charset.StandardCharsets.UTF_8
		        );
		
		        return new ModelAndView(
		                redirectUrl + "?saleError=" + message
		        );
		    }
		
		    try {
		
		        saleService.createSale(form);
		
		        return new ModelAndView(
		                redirectUrl + "?saleSuccess=true"
		        );
		
		    } catch (IllegalArgumentException e) {
		
		        String message = java.net.URLEncoder.encode(
		                e.getMessage(),
		                java.nio.charset.StandardCharsets.UTF_8
		        );
		
		        return new ModelAndView(
		                redirectUrl + "?saleError=" + message
		        );
		    }
		}

	    
	    @PostMapping("/broker/crop-monitoring/reply")
	    public ModelAndView replyCropMonitoring(

	            @RequestParam("monitoringId")
	            int monitoringId,

	            @RequestParam("cycleId")
	            int cycleId,

	            @RequestParam("farmerId")
	            int farmerId,

	            @RequestParam("brokerReply")
	            String brokerReply,

	            HttpSession session) {


	        if (session.getAttribute("brokerId") == null) {

	            return new ModelAndView(
	                    "redirect:/broker/login"
	            );
	        }


	        try {


	            cropMonitoringService.replyByBroker(
	                    monitoringId,
	                    brokerReply
	            );


	            return new ModelAndView(

	                    "redirect:/broker/cycle/"
	                    + cycleId
	                    + "/approved-farmer/"
	                    + farmerId
	                    + "?tab=monitoring"
	                    + "&replySuccess=true"

	            );


	        } catch (IllegalArgumentException e) {


	            return new ModelAndView(

	                    "redirect:/broker/cycle/"
	                    + cycleId
	                    + "/approved-farmer/"
	                    + farmerId
	                    + "?tab=monitoring"
	                    + "&replyError="
	                    + java.net.URLEncoder.encode(
	                            e.getMessage(),
	                            java.nio.charset.StandardCharsets.UTF_8
	                    )

	            );
	        }
	    }
	    
	    
	   
	    
}



