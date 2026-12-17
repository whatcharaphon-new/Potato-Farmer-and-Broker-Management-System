package com.springboot.controller;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import com.springboot.model.CycleRegister;
import com.springboot.model.Farmland;
import com.springboot.service.FarmerFarmlandManagementService;

import jakarta.servlet.http.HttpSession;

@Controller
public class FarmerFarmlandController {

    private final FarmerFarmlandManagementService farmlandService;

    public FarmerFarmlandController(FarmerFarmlandManagementService farmlandService) {
        this.farmlandService = farmlandService;
    }

    // The ONLY view used for farmland list / details / create / edit.
    @GetMapping("/farmer/farmlands")
    public ModelAndView list(
            @RequestParam(name = "mode", required = false) String mode,
            @RequestParam(name = "editLandId", required = false) Integer editLandId,
            @RequestParam(name = "returnCycleId", required = false) Integer returnCycleId,
            HttpSession session) {

        Integer farmerId = loggedInFarmerId(session);
        if (farmerId == null) return loginRedirect();

        ModelAndView mav = listModel(farmerId);
        if (returnCycleId != null && returnCycleId > 0) {
            mav.addObject("returnCycleId", returnCycleId);
        }

        if (editLandId != null) {
            try {
                Farmland editingLand = farmlandService.owned(farmerId, editLandId);
                if (!farmlandService.history(farmerId, editLandId).isEmpty()) {
                    mav.addObject("pageError", "แปลงที่เคยลงทะเบียนแล้วไม่สามารถแก้ไขข้อมูลหลักได้");
                } else {
                    mav.addObject("editingLand", editingLand);
                    mav.addObject("formMode", "edit");
                }
            } catch (IllegalArgumentException ex) {
                mav.addObject("pageError", ex.getMessage());
            }
        } else if ("new".equalsIgnoreCase(mode) || returnCycleId != null) {
            mav.addObject("formMode", "create");
        }

        return mav;
    }

    // Keep old links working; no separate form page anymore.
    @GetMapping("/farmer/farmlands/new")
    public ModelAndView showCreate(
            @RequestParam(name = "returnCycleId", required = false) Integer returnCycleId,
            HttpSession session) {
        if (loggedInFarmerId(session) == null) return loginRedirect();
        String url = "redirect:/farmer/farmlands?mode=new";
        if (returnCycleId != null && returnCycleId > 0) {
            url += "&returnCycleId=" + returnCycleId;
        }
        return new ModelAndView(url + "#land-form");
    }

    // Receives the new-land form embedded in farmer_farmland_list.jsp.
    @PostMapping("/farmer/farmlands")
    public ModelAndView create(
            @RequestParam("titleDeedNo") String titleDeedNo,
            @RequestParam("location") String location,
            @RequestParam("rai") BigDecimal rai,
            @RequestParam("ngan") BigDecimal ngan,
            @RequestParam("squreWah") BigDecimal squreWah,
            @RequestParam("frontImage") MultipartFile frontImage,
            @RequestParam("backImage") MultipartFile backImage,
            @RequestParam(name = "returnCycleId", required = false) Integer returnCycleId,
            HttpSession session) {

        Integer farmerId = loggedInFarmerId(session);
        if (farmerId == null) return loginRedirect();

        try {
            Farmland land = farmlandService.create(farmerId, titleDeedNo, location,
                    rai, ngan, squreWah, frontImage, backImage);

            if (returnCycleId != null && returnCycleId > 0) {
                return new ModelAndView(
                        "redirect:/farmer/home?registerCycle=" + returnCycleId + "#cycles");
            }
            return new ModelAndView("redirect:/farmer/farmlands?saved=created#land-" + land.getLandId());
        } catch (IllegalArgumentException | IllegalStateException ex) {
            ModelAndView mav = listModel(farmerId);
            mav.addObject("formMode", "create");
            mav.addObject("formError", ex.getMessage());
            mav.addObject("titleDeedNo", titleDeedNo);
            mav.addObject("location", location);
            mav.addObject("rai", rai);
            mav.addObject("ngan", ngan);
            mav.addObject("squreWah", squreWah);
            if (returnCycleId != null && returnCycleId > 0) {
                mav.addObject("returnCycleId", returnCycleId);
            }
            return mav;
        }
    }

    // Legacy detail and edit links lead back to the single list page.
    @GetMapping("/farmer/farmlands/{landId}")
    public ModelAndView detail(@PathVariable("landId") int landId, HttpSession session) {
        Integer farmerId = loggedInFarmerId(session);
        if (farmerId == null) return loginRedirect();
        try {
            farmlandService.owned(farmerId, landId);
            return new ModelAndView("redirect:/farmer/farmlands#land-" + landId);
        } catch (IllegalArgumentException ex) {
            return new ModelAndView("redirect:/farmer/farmlands");
        }
    }

    @GetMapping("/farmer/farmlands/{landId}/edit")
    public ModelAndView showEdit(@PathVariable("landId") int landId, HttpSession session) {
        Integer farmerId = loggedInFarmerId(session);
        if (farmerId == null) return loginRedirect();
        try {
            farmlandService.owned(farmerId, landId);
            return new ModelAndView("redirect:/farmer/farmlands?editLandId=" + landId + "#land-form");
        } catch (IllegalArgumentException ex) {
            return new ModelAndView("redirect:/farmer/farmlands");
        }
    }

    // Receives an edit from the SAME embedded form.
    @PostMapping("/farmer/farmlands/{landId}/edit")
    public ModelAndView edit(
            @PathVariable("landId") int landId,
            @RequestParam("titleDeedNo") String titleDeedNo,
            @RequestParam("location") String location,
            @RequestParam("rai") BigDecimal rai,
            @RequestParam("ngan") BigDecimal ngan,
            @RequestParam("squreWah") BigDecimal squreWah,
            @RequestParam(name = "frontImage", required = false) MultipartFile frontImage,
            @RequestParam(name = "backImage", required = false) MultipartFile backImage,
            HttpSession session) {

        Integer farmerId = loggedInFarmerId(session);
        if (farmerId == null) return loginRedirect();

        // Check ownership before displaying any form state on errors.
        Farmland editingLand;
        try {
            editingLand = farmlandService.owned(farmerId, landId);
        } catch (IllegalArgumentException ex) {
            return new ModelAndView("redirect:/farmer/farmlands");
        }

        try {
            farmlandService.update(farmerId, landId, titleDeedNo, location,
                    rai, ngan, squreWah, frontImage, backImage);
            return new ModelAndView("redirect:/farmer/farmlands?saved=updated#land-" + landId);
        } catch (IllegalArgumentException | IllegalStateException ex) {
            ModelAndView mav = listModel(farmerId);
            mav.addObject("formMode", "edit");
            mav.addObject("editingLand", editingLand);
            mav.addObject("formError", ex.getMessage());
            mav.addObject("titleDeedNo", titleDeedNo);
            mav.addObject("location", location);
            mav.addObject("rai", rai);
            mav.addObject("ngan", ngan);
            mav.addObject("squreWah", squreWah);
            return mav;
        }
    }

    private ModelAndView listModel(int farmerId) {
        List<Farmland> lands = farmlandService.list(farmerId);
        Map<Integer, List<CycleRegister>> historyByLandId = new HashMap<>();
        BigDecimal squareWah = BigDecimal.ZERO;

        for (Farmland land : lands) {
            historyByLandId.put(land.getLandId(),
                    farmlandService.history(farmerId, land.getLandId()));
            squareWah = squareWah
                    .add(land.getRai().multiply(BigDecimal.valueOf(400)))
                    .add(land.getNgan().multiply(BigDecimal.valueOf(100)))
                    .add(land.getSqureWah());
        }

        ModelAndView mav = new ModelAndView("farmer_farmland_list");
        mav.addObject("lands", lands);
        mav.addObject("historyByLandId", historyByLandId);
        mav.addObject("totalRai", squareWah.divide(BigDecimal.valueOf(400), 2, RoundingMode.HALF_UP));
        return mav;
    }
    
    
    
    private Integer loggedInFarmerId(HttpSession session) {
        return (Integer) session.getAttribute("farmerId");
    }

    private ModelAndView loginRedirect() {
        return new ModelAndView("redirect:/farmer/login");
    }
}
