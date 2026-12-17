package com.springboot.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Locale;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import com.springboot.model.CycleRegister;
import com.springboot.model.Farmer;
import com.springboot.model.Farmland;
import com.springboot.repository.CycleRegisterRepository;
import com.springboot.repository.FarmlandRepository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

@Service
public class FarmerFarmlandManagementService {

    private final FarmlandRepository farmlandRepository;
    private final CycleRegisterRepository registerRepository;
    private final TitleDeedStorageService deedStorage;
    private final EntityManager entityManager;

    public FarmerFarmlandManagementService(FarmlandRepository farmlandRepository,
            CycleRegisterRepository registerRepository,
            TitleDeedStorageService deedStorage, EntityManager entityManager) {
        this.farmlandRepository = farmlandRepository;
        this.registerRepository = registerRepository;
        this.deedStorage = deedStorage;
        this.entityManager = entityManager;
    }


	@Transactional(readOnly = true)
	public List<Farmland> list(int farmerId) {
	    return farmlandRepository
	            .findByFarmerOrderByCreatedAtDesc(farmerId);
	}


    @Transactional(readOnly = true)
    public Farmland owned(int farmerId, int landId) {
        return farmlandRepository.findByLandIdAndFarmerFarmerId(landId, farmerId)
                .orElseThrow(() -> new IllegalArgumentException("ไม่พบแปลงของเกษตรกร"));
    }

    @Transactional(readOnly = true)
    public List<CycleRegister> history(int farmerId, int landId) {
        owned(farmerId, landId); // Authorization: no access to someone else's history.
        return registerRepository.findByFarmlandLandIdOrderByRegisterDateDesc(landId);
    }

    @Transactional
    public Farmland create(int farmerId, String titleDeedNo, String location,
            BigDecimal rai, BigDecimal ngan, BigDecimal squreWah,
            MultipartFile frontImage, MultipartFile backImage) {
        validate(titleDeedNo, location, rai, ngan, squreWah);
        // Serialize simultaneous inserts by the same farmer to avoid duplicate deed numbers.
        Farmer farmer = entityManager.find(Farmer.class, farmerId, LockModeType.PESSIMISTIC_WRITE);
        if (farmer == null) throw new IllegalArgumentException("ไม่พบข้อมูลเกษตรกร");
        assertNoDuplicate(farmerId, 0, titleDeedNo);

        String frontName = deedStorage.store(frontImage);
        String backName = deedStorage.store(backImage);

        Farmland land = new Farmland();
        land.setFarmer(farmer);
        assignFields(land, titleDeedNo, location, rai, ngan, squreWah);
        land.setTitleDeedImagePath(frontName);
        land.setTitleDeedBackImagePath(backName);
        return farmlandRepository.saveAndFlush(land);
    }

    /** Only unused parcels can be edited; historical allocations stay unchanged. */
    @Transactional
    public Farmland update(int farmerId, int landId, String titleDeedNo, String location,
            BigDecimal rai, BigDecimal ngan, BigDecimal squreWah,
            MultipartFile frontImage, MultipartFile backImage) {
        validate(titleDeedNo, location, rai, ngan, squreWah);
        // Use the same per-farmer lock as create(), preventing concurrent deed duplicates.
        Farmer farmer = entityManager.find(Farmer.class, farmerId, LockModeType.PESSIMISTIC_WRITE);
        if (farmer == null) throw new IllegalArgumentException("ไม่พบข้อมูลเกษตรกร");
        Farmland land = farmlandRepository.findOwnedForUpdate(landId, farmerId)
                .orElseThrow(() -> new IllegalArgumentException("ไม่พบแปลงของเกษตรกร"));
        if (!registerRepository.findByFarmlandLandIdOrderByRegisterDateDesc(landId).isEmpty()) {
            throw new IllegalStateException("แปลงนี้มีประวัติลงทะเบียนแล้ว ไม่อนุญาตให้แก้ไขข้อมูลหลัก");
        }
        assertNoDuplicate(farmerId, landId, titleDeedNo);
        assignFields(land, titleDeedNo, location, rai, ngan, squreWah);
        if (frontImage != null && !frontImage.isEmpty()) {
            String oldName = land.getTitleDeedImagePath();
            land.setTitleDeedImagePath(deedStorage.store(frontImage));
            deedStorage.deleteAfterCommit(oldName);
        }
        if (backImage != null && !backImage.isEmpty()) {
            String oldName = land.getTitleDeedBackImagePath();
            land.setTitleDeedBackImagePath(deedStorage.store(backImage));
            deedStorage.deleteAfterCommit(oldName);
        }
        return farmlandRepository.saveAndFlush(land);
    }

    public static String normalizeDeed(String value) {
        return value == null ? "" : value.replaceAll("\\s+", "")
                .toLowerCase(Locale.ROOT);
    }

    private void assertNoDuplicate(int farmerId, int excludedLandId, String deedNo) {
        String normalized = normalizeDeed(deedNo);
        for (Farmland land : farmlandRepository.findByFarmerFarmerId(farmerId)) {
            if (land.getLandId() != excludedLandId
                    && normalized.equals(normalizeDeed(land.getTitleDeedNo()))) {
                throw new IllegalStateException("เลขโฉนดนี้มีอยู่ในรายการพื้นที่ของคุณแล้ว");
            }
        }
    }

    private static void assignFields(Farmland land, String titleDeedNo, String location,
            BigDecimal rai, BigDecimal ngan, BigDecimal squreWah) {
        land.setTitleDeedNo(titleDeedNo.trim());
        land.setLocation(location.trim());
        land.setRai(rai);
        land.setNgan(ngan);
        land.setSqureWah(squreWah);
    }

    private static void validate(String deed, String location, BigDecimal rai,
            BigDecimal ngan, BigDecimal wah) {
        if (deed == null || deed.isBlank() || deed.trim().length() > 50
                || location == null || location.isBlank() || location.trim().length() > 255) {
            throw new IllegalArgumentException("กรุณาระบุเลขโฉนดและที่ตั้งให้ถูกต้อง");
        }
        if (rai == null || ngan == null || wah == null
                || rai.signum() < 0 || ngan.signum() < 0 || wah.signum() < 0
                || rai.scale() > 0 || ngan.scale() > 0
                || ngan.compareTo(new BigDecimal("3")) > 0
                || wah.compareTo(new BigDecimal("100")) >= 0
                || rai.compareTo(new BigDecimal("9999")) > 0
                || wah.scale() > 2
                || rai.multiply(new BigDecimal("400"))
                      .add(ngan.multiply(new BigDecimal("100")))
                      .add(wah).signum() <= 0) {
            throw new IllegalArgumentException("ขนาดพื้นที่ไม่ถูกต้อง (ไร่ ≥ 0, งาน 0–3, ตารางวา 0–99.99 และพื้นที่รวมต้องมากกว่า 0)");
        }
    }
}
