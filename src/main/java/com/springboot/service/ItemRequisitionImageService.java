package com.springboot.service;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.List;
import java.util.UUID;

import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import com.springboot.model.ItemRequisition;
import com.springboot.model.ItemRequisitionImage;
import com.springboot.repository.ItemRequisitionImageRepository;
import com.springboot.repository.ItemRequisitionRepository;

@Service
public class ItemRequisitionImageService {

    private static final int MAX_IMAGES = 5;

    private static final long MAX_FILE_SIZE =
            5L * 1024 * 1024;

    private final ItemRequisitionImageRepository imageRepository;

    private final ItemRequisitionRepository requisitionRepository;


    public ItemRequisitionImageService(
            ItemRequisitionImageRepository imageRepository,
            ItemRequisitionRepository requisitionRepository) {

        this.imageRepository = imageRepository;
        this.requisitionRepository = requisitionRepository;
    }


    /* =====================================================
     * SAVE IMAGES
     * ===================================================== */
    public void saveImages(
            ItemRequisition requisition,
            MultipartFile[] files) {

        if (requisition == null
                || files == null
                || files.length == 0) {

            return;
        }


        long existingCount =
                imageRepository
                        .countByRequisitionRequisitionId(
                                requisition.getRequisitionId()
                        );


        int newFileCount = 0;


        for (MultipartFile file : files) {

            if (file != null
                    && !file.isEmpty()) {

                newFileCount++;
            }
        }


        if (existingCount + newFileCount > MAX_IMAGES) {

            throw new IllegalArgumentException(
                    "สามารถแนบรูปภาพได้สูงสุด 5 รูป"
            );
        }


        for (MultipartFile file : files) {

            if (file == null
                    || file.isEmpty()) {

                continue;
            }


            validateImage(file);


            String fileName =
                    saveFile(file);


            ItemRequisitionImage image =
                    new ItemRequisitionImage();


            image.setImagePath(
                    fileName
            );


            image.setRequisition(
                    requisition
            );


            imageRepository.save(
                    image
            );
        }
    }


    /* =====================================================
     * GET IMAGES
     * ===================================================== */
    public List<ItemRequisitionImage>
            findByRequisitionId(
                    int requisitionId) {

        return imageRepository
                .findByRequisitionRequisitionIdOrderByImageIdAsc(
                        requisitionId
                );
    }


    /* =====================================================
     * VALIDATION
     * ===================================================== */
    private void validateImage(
            MultipartFile file) {

        if (file.getSize() > MAX_FILE_SIZE) {

            throw new IllegalArgumentException(
                    "รูปภาพแต่ละไฟล์ต้องมีขนาดไม่เกิน 5 MB"
            );
        }


        String contentType =
                file.getContentType();


        if (contentType == null
                ||
                !(
                    contentType.equals("image/jpeg")
                    ||
                    contentType.equals("image/png")
                    ||
                    contentType.equals("image/webp")
                )) {

            throw new IllegalArgumentException(
                    "รองรับเฉพาะไฟล์ JPG, JPEG, PNG และ WEBP"
            );
        }
    }


    /* =====================================================
     * SAVE FILE
     * ===================================================== */
    private String saveFile(
            MultipartFile file) {

        try {

            Path uploadDir =
                    Paths.get(
                            System.getProperty("user.dir"),
                            "uploads",
                            "requisition"
                    );


            Files.createDirectories(
                    uploadDir
            );


            String originalName =
                    file.getOriginalFilename();


            String extension =
                    getExtension(
                            originalName
                    );


            String newFileName =
                    UUID.randomUUID()
                            .toString()
                    + extension;


            Path targetPath =
                    uploadDir.resolve(
                            newFileName
                    );


            Files.copy(
                    file.getInputStream(),
                    targetPath,
                    StandardCopyOption.REPLACE_EXISTING
            );


            return newFileName;


        } catch (IOException e) {

            throw new IllegalArgumentException(
                    "ไม่สามารถบันทึกรูปภาพได้"
            );
        }
    }


    private String getExtension(
            String fileName) {

        if (fileName == null
                || !fileName.contains(".")) {

            return ".jpg";
        }


        return fileName.substring(
                fileName.lastIndexOf(".")
        ).toLowerCase();
    }
}