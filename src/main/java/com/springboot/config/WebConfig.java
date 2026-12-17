package com.springboot.config;

import java.nio.file.Path;
import java.nio.file.Paths;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.ViewResolver;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Bean
    public ViewResolver viewResolver() {

        InternalResourceViewResolver resolver =
                new InternalResourceViewResolver();

        resolver.setPrefix("/WEB-INF/jsp/");
        resolver.setSuffix(".jsp");

        return resolver;
    }


    @Override
    public void addResourceHandlers(
            ResourceHandlerRegistry registry) {
    	
    	   Path requisitionUploadDir =
                   Paths.get(
                           System.getProperty("user.dir"),
                           "uploads",
                           "requisition"
                   );


           String requisitionLocation =
                   requisitionUploadDir
                           .toUri()
                           .toString();


           registry
               .addResourceHandler(
                       "/uploads/requisition/**"
               )
               .addResourceLocations(
                       requisitionLocation
               );
    	
    	
        /*
         * =====================================================
         * 1. MONITORING IMAGES
         * =====================================================
         */

        Path monitoringPath =
                Paths.get(
                        System.getProperty("user.dir"),
                        "uploads",
                        "monitoring"
                );

        String monitoringLocation =
                monitoringPath
                        .toUri()
                        .toString();


        registry
                .addResourceHandler(
                        "/uploads/monitoring/**"
                )
                .addResourceLocations(
                        monitoringLocation,
                        "classpath:/static/uploads/monitoring/"
                );


        /*
         * =====================================================
         * 2. TITLE DEED IMAGES
         * =====================================================
         */

     // โฟลเดอร์สำหรับเก็บรูปแบบใหม่
        Path titleDeedPath = Paths.get(
                System.getProperty("user.dir"),
                "uploads",
                "titledeed"
        ).toAbsolutePath().normalize();

        // โฟลเดอร์ที่ใช้เก็บรูปอยู่ในปัจจุบัน
        Path titleDeedSourcePath = Paths.get(
                "C:/Users/Asus/eclipse-workspace/Project_Potato_Web/"
                + "src/main/resources/static/uploads/titledeed"
        ).toAbsolutePath().normalize();

        String titleDeedLocation =
                titleDeedPath.toUri().toString();

        String titleDeedSourceLocation =
                titleDeedSourcePath.toUri().toString();

        registry
                .addResourceHandler("/uploads/titledeed/**")
                .addResourceLocations(
                        titleDeedSourceLocation,
                        titleDeedLocation,
                        "classpath:/static/uploads/titledeed/"
                );

        System.out.println(
                "TitleDeed Source: " + titleDeedSourceLocation
        );

        System.out.println(
                "TitleDeed Folder Exists: "
                + java.nio.file.Files.isDirectory(titleDeedSourcePath)
        );


        /*
         * =====================================================
         * 3. PROFILE IMAGES
         * =====================================================
         */

        Path profileSourcePath = Paths.get(
                "C:/Users/Asus/eclipse-workspace/Project_Potato_Web/"
                + "src/main/resources/static/uploads/profile"
        ).toAbsolutePath().normalize();

        // โฟลเดอร์ uploads ภายนอกโปรเจกต์
        Path profilePath = Paths.get(
                System.getProperty("user.dir"),
                "uploads",
                "profile"
        ).toAbsolutePath().normalize();

        String profileSourceLocation =
                profileSourcePath.toUri().toString();

        String profileLocation =
                profilePath.toUri().toString();

        // ให้ URL directory ลงท้ายด้วย /
        if (!profileSourceLocation.endsWith("/")) {
            profileSourceLocation += "/";
        }

        if (!profileLocation.endsWith("/")) {
            profileLocation += "/";
        }

        registry
                .addResourceHandler("/uploads/profile/**")
                .addResourceLocations(
                        profileSourceLocation,
                        profileLocation,
                        "classpath:/static/uploads/profile/"
                );


        /*
         * =====================================================
         * DEBUG
         * =====================================================
         */

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "Monitoring Path : "
                + monitoringLocation
        );

        System.out.println(
                "TitleDeed Path  : "
                + titleDeedLocation
        );

        System.out.println(
                "Profile Path    : "
                + profileLocation
        );

        System.out.println(
                "=========================================="
        );
    }
}