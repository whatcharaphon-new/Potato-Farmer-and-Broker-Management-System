package com.springboot.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.springboot.model.FarmerNotification;
import com.springboot.service.FarmerNotificationService;

import jakarta.servlet.http.HttpSession;

@Controller
public class FarmerNotificationController {

    private final FarmerNotificationService notificationService;

    public FarmerNotificationController(
            FarmerNotificationService notificationService) {

        this.notificationService = notificationService;
    }


    @GetMapping("/farmer/notification/{notificationId}")
    public String openNotification(
            @PathVariable("notificationId")
            int notificationId,

            HttpSession session) {

        /*
         * ================================
         * CHECK LOGIN
         * ================================
         */

        Integer farmerId =
                (Integer) session.getAttribute(
                        "farmerId"
                );

        if (farmerId == null) {

            return "redirect:/";
        }


        /*
         * ================================
         * MARK AS READ
         * ================================
         */

        FarmerNotification notification;

        try {

            notification =
                    notificationService
                            .markAsRead(
                                    notificationId,
                                    farmerId
                            );

        } catch (Exception e) {

            /*
             * ไม่พบ notification
             * หรือ notification ไม่ใช่ของ farmer คนนี้
             */

            return "redirect:/farmer/home";
        }


        /*
         * ================================
         * TARGET URL
         * ================================
         */

        String targetUrl =
                notification.getTargetUrl();


        /*
         * ไม่มีปลายทาง
         */

        if (targetUrl == null
                || targetUrl.trim().isEmpty()) {

            return "redirect:/farmer/home";
        }


        /*
         * ================================
         * SAFETY
         * ================================
         *
         * อนุญาตเฉพาะ URL ภายในระบบ Farmer
         */

        if (!targetUrl.startsWith("/farmer/")) {

            return "redirect:/farmer/home";
        }


        /*
         * Spring redirect ต้องใส่ redirect:
         */

        return "redirect:" + targetUrl;
    }
}