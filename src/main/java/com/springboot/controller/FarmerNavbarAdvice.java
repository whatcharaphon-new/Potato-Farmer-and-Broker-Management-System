package com.springboot.controller;

import java.util.Collections;
import java.util.List;

import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.springboot.model.FarmerNotification;
import com.springboot.service.FarmerNotificationService;

import jakarta.servlet.http.HttpSession;

@ControllerAdvice
public class FarmerNavbarAdvice {

    private final FarmerNotificationService
            farmerNotificationService;


    public FarmerNavbarAdvice(
            FarmerNotificationService
                    farmerNotificationService) {

        this.farmerNotificationService =
                farmerNotificationService;
    }


    /*
     * =========================================
     * FARMER NOTIFICATIONS
     * =========================================
     */

    @ModelAttribute("farmerNotifications")
    public List<FarmerNotification>
            farmerNotifications(
                    HttpSession session) {

        Integer farmerId =
                (Integer) session.getAttribute(
                        "farmerId"
                );


        if(farmerId == null){

            return Collections.emptyList();
        }


        return farmerNotificationService
                .findLatest(
                        farmerId
                );
    }


    /*
     * =========================================
     * UNREAD COUNT
     * =========================================
     */

    @ModelAttribute("unreadNotificationCount")
    public long unreadNotificationCount(
            HttpSession session) {

        Integer farmerId =
                (Integer) session.getAttribute(
                        "farmerId"
                );


        if(farmerId == null){

            return 0;
        }


        return farmerNotificationService
                .countUnread(
                        farmerId
                );
    }


    /*
     * =========================================
     * FIRSTNAME
     * =========================================
     */

    @ModelAttribute("firstname")
    public String firstname(
            HttpSession session) {

        Object firstname =
                session.getAttribute(
                        "firstname"
                );


        return firstname != null
                ? firstname.toString()
                : "";
    }


    /*
     * =========================================
     * LASTNAME
     * =========================================
     */

    @ModelAttribute("lastname")
    public String lastname(
            HttpSession session) {

        Object lastname =
                session.getAttribute(
                        "lastname"
                );


        return lastname != null
                ? lastname.toString()
                : "";
    }
}