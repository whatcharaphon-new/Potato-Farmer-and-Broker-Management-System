
package com.springboot.service;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Locale;
import java.util.UUID;

import javax.imageio.ImageIO;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.support.TransactionSynchronizationManager;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.web.multipart.MultipartFile;

@Service
public class TitleDeedStorageService {

    private static final long MAX_IMAGE_BYTES = 5L * 1024 * 1024;

    private final Path uploadDirectory;

    public TitleDeedStorageService(
            @Value("${app.title-deed-upload-dir:src/main/resources/static/uploads/titledeed}")
            String uploadDirectory) {

        this.uploadDirectory = Paths.get(uploadDirectory)
                .toAbsolutePath()
                .normalize();
    }

    public String store(MultipartFile file) {

        if (file == null || file.isEmpty()
                || file.getSize() > MAX_IMAGE_BYTES) {

            throw new IllegalArgumentException(
                    "กรุณาเลือกภาพโฉนดขนาดไม่เกิน 5 MB");
        }

        String contentType = file.getContentType() == null
                ? ""
                : file.getContentType().toLowerCase(Locale.ROOT);

        if (!"image/jpeg".equals(contentType)
                && !"image/png".equals(contentType)) {

            throw new IllegalArgumentException(
                    "รองรับภาพ JPG หรือ PNG เท่านั้น");
        }

        // ตรวจสอบว่าเป็นไฟล์ภาพจริง
        try (var stream = file.getInputStream()) {

            if (ImageIO.read(stream) == null) {
                throw new IllegalArgumentException(
                        "ไฟล์ภาพโฉนดไม่ถูกต้อง");
            }

        } catch (IOException e) {

            throw new IllegalArgumentException(
                    "ไม่สามารถอ่านไฟล์ภาพโฉนดได้", e);
        }

        // สร้างชื่อไฟล์แบบ UUID ป้องกันชื่อซ้ำ
        String suffix = "image/png".equals(contentType)
                ? ".png"
                : ".jpg";

        String filename = UUID.randomUUID().toString() + suffix;

        Path destination = uploadDirectory
                .resolve(filename)
                .normalize();

        // บันทึกไฟล์ภาพ
        try {

            Files.createDirectories(uploadDirectory);

            try (var input = file.getInputStream()) {
                Files.copy(input, destination);
            }

        } catch (IOException e) {

            throw new IllegalStateException(
                    "บันทึกไฟล์โฉนดไม่สำเร็จ", e);
        }

        // หาก Transaction Rollback ให้ลบรูปที่เพิ่งอัปโหลด
        if (TransactionSynchronizationManager.isActualTransactionActive()
                && TransactionSynchronizationManager.isSynchronizationActive()) {

        	TransactionSynchronizationManager.registerSynchronization(
                    new TransactionSynchronization() {

                        @Override
                        public void afterCompletion(int status) {

                            if (status != STATUS_COMMITTED) {
                                deleteQuietly(filename);
                            }
                        }
                    }
            );
        }

        return filename;
    }

    // ลบภาพเก่าหลังจาก Transaction Commit สำเร็จ
    public void deleteAfterCommit(String filename) {

        if (filename == null || filename.isBlank()) {
            return;
        }

        if (TransactionSynchronizationManager.isActualTransactionActive()
                && TransactionSynchronizationManager.isSynchronizationActive()) {

        	TransactionSynchronizationManager.registerSynchronization(
                    new TransactionSynchronization() {

                        @Override
                        public void afterCommit() {
                            deleteQuietly(filename);
                        }
                    }
            );

        } else {
            deleteQuietly(filename);
        }
    }

    // ลบไฟล์โดยไม่ให้ Exception กระทบการบันทึก DB
    private void deleteQuietly(String filename) {

        if (filename == null
                || !filename.matches(
                        "[a-fA-F0-9-]{36}\\.(jpg|png)")) {
            return;
        }

        try {

            Files.deleteIfExists(
                    uploadDirectory.resolve(filename));

        } catch (IOException ignored) {
            // ไม่ให้การลบไฟล์ล้มเหลวกระทบ Transaction
        }
    }
}
