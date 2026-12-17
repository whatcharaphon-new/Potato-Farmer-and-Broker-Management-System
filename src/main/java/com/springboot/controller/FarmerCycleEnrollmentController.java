package com.springboot.controller;

import java.util.List;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.springboot.model.CycleRegister;
import com.springboot.service.FarmerCycleEnrollmentService;

import jakarta.servlet.http.HttpSession;

@Controller
public class FarmerCycleEnrollmentController {

    private final FarmerCycleEnrollmentService enrollmentService;

    public FarmerCycleEnrollmentController(FarmerCycleEnrollmentService enrollmentService) {
        this.enrollmentService = enrollmentService;
    }

    @PostMapping("/farmer/register-cycle")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> enroll(
            @RequestParam("cycleId") int cycleId,
            @RequestParam("landIds") List<Integer> landIds,
            HttpSession session) {
        Integer farmerId = (Integer) session.getAttribute("farmerId");
        if (farmerId == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("success", false, "message", "กรุณาเข้าสู่ระบบใหม่"));
        }
        try {
            CycleRegister register = enrollmentService.enroll(farmerId, cycleId, landIds);
            return ResponseEntity.ok(Map.of("success", true,
                    "registerId", register.getRegisterId(),
                    "message", "ส่งคำขอลงทะเบียนเรียบร้อยแล้ว"));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest()
                    .body(Map.of("success", false, "message", e.getMessage()));
        } catch (IllegalStateException e) {
            return ResponseEntity.status(HttpStatus.CONFLICT)
                    .body(Map.of("success", false, "message", e.getMessage()));
        }
    }
}
