<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ระบบเกษตรกร - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_home.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_navbar.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_footer.css?v=1">
    <script src="${pageContext.request.contextPath}/js/farmer_navbar.js"> </script>




<style>
.farm-choice-list{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px;margin-top:16px}
.farm-land-choice{display:flex;align-items:flex-start;gap:12px;border:1px solid #d9e5db;border-radius:14px;padding:15px;cursor:pointer;background:#fff}
.farm-land-choice:has(input:checked){background:#effaf3;border-color:#2b9553}
.farm-land-choice input{margin-top:5px;flex-shrink:0}.farm-land-choice-copy{display:flex;flex-direction:column;gap:6px;min-width:0}
.farm-land-choice-copy strong{font-size:.94rem;overflow-wrap:anywhere}.farm-land-choice-copy small{font-size:.82rem;color:#66746b;overflow-wrap:anywhere}
.farm-choice-total{display:flex;justify-content:space-between;gap:15px;background:#eff7f1;padding:14px;border-radius:12px;margin:15px 0}
.farm-add-link{display:inline-flex;align-items:center;gap:10px;text-decoration:none;margin-top:10px}
@media(max-width:700px){.farm-choice-list{grid-template-columns:1fr}.farm-choice-total{flex-direction:column}}
</style>
</head>
<body>

<jsp:include
    page="/WEB-INF/jsp/fragments/farmer_navbar.jsp">

    <jsp:param
        name="activePage"
        value="home"/>

</jsp:include>

<!-- Hero Section -->
<section class="hero-section">
    <div class="hero-carousel">
        <div class="hero-slide active" style="background-image: url('${pageContext.request.contextPath}/images/hero/farm-1.jpg');"></div>
        <div class="hero-slide" style="background-image: url('${pageContext.request.contextPath}/images/hero/farm-2.jpg');"></div>
        <div class="hero-slide" style="background-image: url('${pageContext.request.contextPath}/images/hero/farm-3.jpg');"></div>
        <div class="hero-slide" style="background-image: url('${pageContext.request.contextPath}/images/hero/farm-4.jpg');"></div>
    </div>

    <div class="hero-overlay"></div>

    <div class="hero-content">
        <div class="welcome-badge">
            <i class="fa-solid fa-tractor"></i> สวัสดีคุณเกษตรกร
        </div>

        <h1>
            ยินดีต้อนรับสู่ระบบ,<br>
            <span>คุณ <c:out value="${firstname}"/></span>
        </h1>

        <p>
            ตรวจสอบรอบโควตาที่เปิดรับสมัคร ลงทะเบียนแปลงที่ดิน และติดตามกำหนดการแจกจ่ายหัวพันธุ์มันฝรั่งได้อย่างเป็นระบบ
        </p>

        <div class="hero-actions">
            <a href="#cycles" class="primary-btn">
                <i class="fa-solid fa-magnifying-glass"></i> ดูรอบที่เปิดรับสมัคร
            </a>
            <a href="${pageContext.request.contextPath}/farmer/registered-cycles" class="secondary-btn">
                <i class="fa-solid fa-clipboard-list"></i> รอบที่ลงทะเบียนแล้ว
            </a>
            <a href="${pageContext.request.contextPath}/farmer/farmlands" class="secondary-btn">
                <i class="fa-solid fa-map-location-dot"></i> พื้นที่เพาะปลูกของฉัน
            </a>
        </div>
    </div>

    <div class="hero-card">
        <div class="hero-card-header">
            <div class="hero-card-icon">
                <i class="fa-solid fa-list-check"></i>
            </div>
            <div>
                <h3>3 ขั้นตอนง่ายๆ</h3>
                <small>ในการเข้าร่วมโครงการ</small>
            </div>
        </div>

        <div class="step-item step-1">
            <div class="step-num">1</div>
            <div class="step-text">
                <strong>เลือกรอบเพาะปลูก</strong>
                <small>เลือกโซนและพันธุ์มันฝรั่งที่ต้องการ</small>
            </div>
        </div>
        <div class="step-item step-2">
            <div class="step-num">2</div>
            <div class="step-text">
                <strong>เลือกพื้นที่เพาะปลูก</strong>
                <small>เพิ่มพื้นที่ครั้งเดียวและเลือกใช้ซ้ำได้</small>
            </div>
        </div>
        <div class="step-item step-3">
            <div class="step-num">3</div>
            <div class="step-text">
                <strong>รอโบรกเกอร์อนุมัติ</strong>
                <small>รับการแจ้งเตือนสิทธิ์ผ่านระบบ</small>
            </div>
        </div>
    </div>

    <div class="carousel-dots">
        <button type="button" class="carousel-dot active" onclick="showHeroSlide(0)"></button>
        <button type="button" class="carousel-dot" onclick="showHeroSlide(1)"></button>
        <button type="button" class="carousel-dot" onclick="showHeroSlide(2)"></button>
        <button type="button" class="carousel-dot" onclick="showHeroSlide(3)"></button>
    </div>
</section>

<!-- Cycles Section -->
<main class="cycle-section" id="cycles">
    <div class="cycle-section-header">
        <div class="cycle-section-title">
            <div class="section-icon">
                <i class="fa-solid fa-seedling"></i>
            </div>
            <div>
                <h2>รอบการเพาะปลูกที่เปิดรับ</h2>
                <p>ค้นหาและลงทะเบียนเข้าร่วมรอบเพาะปลูกมันฝรั่งประจำฤดูกาล</p>
            </div>
        </div>

        <div class="cycle-help">
            <i class="fa-solid fa-circle-info"></i> กด "ลงทะเบียน" เพื่อเลือกแปลงและส่งคำขอเข้าร่วมรอบ
        </div>
    </div>

    <!-- Search Box -->
    <section class="search-card">
        <form method="get" action="${pageContext.request.contextPath}/farmer/home#cycles">
            <div class="search-box">
                <i class="fa-solid fa-magnifying-glass"></i>
                <input type="text" name="keyword" value="${keyword}" placeholder="ค้นหาตามชื่อรอบ หรือชนิดหัวพันธุ์มันฝรั่ง...">
                <c:if test="${not empty keyword}">
                    <a href="${pageContext.request.contextPath}/farmer/home#cycles" class="clear-search" title="ล้างการค้นหา">
                        <i class="fa-solid fa-xmark"></i>
                    </a>
                </c:if>
                <button type="submit">ค้นหา</button>
            </div>
        </form>
    </section>

    <!-- Cycle List -->
    <section class="cycle-list">
        <c:choose>
            <c:when test="${not empty cycles}">
                <c:forEach items="${cycles}" var="cycle">
                    <article class="cycle-card">
                        <div class="cycle-card-top">
                            <div class="cycle-card-title">
                                <div class="mini-icon">
                                     <i class="fa-solid fa-seedling"></i>
                                </div>
                                <div>
                                    <div class="cycle-name-row">
                                        <h3>${cycle.cycleName}</h3>
                                        <c:choose>
                                            <c:when test="${cycle.status eq 'OPEN'}">
                                                <span class="cycle-status open">
                                                    <i class="fa-solid fa-circle"></i> เปิดรับสมัคร
                                                </span>
                                            </c:when>
                                            <c:when test="${cycle.status eq 'PROGRESS'}">
                                                <span class="cycle-status progress">
                                                    <i class="fa-solid fa-spinner fa-spin"></i> กำลังดำเนินการ
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="cycle-status close">
                                                    <i class="fa-solid fa-lock"></i> ปิดรอบแล้ว
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <span class="cycle-code"><i class="fa-solid fa-hashtag"></i> รหัสรอบ: CC${cycle.cyleId}</span>
                                </div>
                            </div>

                            <div class="cycle-action">
                                <c:choose>
                                    <c:when test="${registeredCycleIds.contains(cycle.cyleId)}">
                                        <button type="button" class="register-button registered" disabled>
                                            <i class="fa-solid fa-circle-check"></i> ลงทะเบียนแล้ว
                                        </button>
                                    </c:when>

                                    <c:when test="${cycle.status eq 'OPEN' && registeredCount[cycle.cyleId] lt cycle.maxpeople}">
                                        <button type="button" class="register-button" 
                                                data-register-cycle-id="${cycle.cyleId}" data-cycle-name="<c:out value='${cycle.cycleName}'/>"
                                                onclick="openRegisterModal(${cycle.cyleId}, this.dataset.cycleName)">
                                            <i class="fa-solid fa-pen-to-square"></i> ลงทะเบียนรอบนี้
                                        </button>
                                    </c:when>

                                    <c:when test="${registeredCount[cycle.cyleId] ge cycle.maxpeople}">
                                        <button type="button" class="register-button full" disabled>
                                            <i class="fa-solid fa-users-slash"></i> โควตาเต็มแล้ว
                                        </button>
                                    </c:when>

                                    <c:otherwise>
                                        <button type="button" class="register-button disabled" disabled>
                                            <i class="fa-solid fa-lock"></i> ปิดรับสมัคร
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <!-- Details Grid -->
                        <div class="cycle-details">
                            <div class="cycle-detail-item">
                                <div class="detail-icon green"><i class="fa-solid fa-leaf"></i></div>
                                <div>
                                    <span>ชนิดหัวพันธุ์</span>
                                    <b>${cycle.potatoType}</b>
                                </div>
                            </div>

                            <div class="cycle-detail-item">
                                <div class="detail-icon blue"><i class="fa-solid fa-calendar-plus"></i></div>
                                <div>
                                    <span>วันเริ่มลงแปลง</span>
                                    <b>${cycle.plantDate}</b>
                                </div>
                            </div>

                            <div class="cycle-detail-item">
                                <div class="detail-icon orange"><i class="fa-solid fa-boxes-packing"></i></div>
                                <div>
                                    <span>วันเก็บเกี่ยว</span>
                                    <b>${cycle.harvestDate}</b>
                                </div>
                            </div>

                            <div class="cycle-detail-item">
                                <div class="detail-icon red"><i class="fa-regular fa-clock"></i></div>
                                <div>
                                    <span>ปิดรับสมัคร</span>
                                    <b>${cycle.endRegDate}</b>
                                </div>
                            </div>

                            <div class="cycle-detail-item">
                                <div class="detail-icon purple"><i class="fa-solid fa-users"></i></div>
                                <div>
                                    <span>รับจำนวน</span>
                                    <b>${registeredCount[cycle.cyleId]} / ${cycle.maxpeople} ราย</b>
                                </div>
                            </div>

                            <div class="cycle-detail-item">
                                <div class="detail-icon yellow"><i class="fa-solid fa-coins"></i></div>
                                <div>
                                    <span>ราคารับซื้อประกัน</span>
                                    <b class="text-orange">${cycle.purchasePrice} บาท/กก.</b>
                                </div>
                            </div>
                        </div>

                        <div class="capacity-row">
                            <span>ความจุโควตาผู้เข้าร่วมโครงการ</span>
                            <div class="capacity-info">
                                <b>${registeredCount[cycle.cyleId]}</b>
                                <span>/ ${cycle.maxpeople} คน</span>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </c:when>

            <c:otherwise>
                <div class="empty-cycle">
                    <div class="empty-cycle-icon">
                        <i class="fa-solid fa-magnifying-glass"></i>
                    </div>
                    <h3>ไม่พบรอบเพาะปลูก</h3>
                    <c:choose>
                        <c:when test="${not empty keyword}">
                            <p>ไม่พบรายการรอบที่ตรงกับคำค้นหา "<strong><c:out value="${keyword}"/></strong>"</p>
                            <a href="${pageContext.request.contextPath}/farmer/home#cycles" class="btn-reset-search">
                                <i class="fa-solid fa-rotate-left"></i> แสดงรอบทั้งหมด
                            </a>
                        </c:when>
                        <c:otherwise>
                            <p>ขณะนี้ยังไม่มีรอบการเพาะปลูกที่เปิดรับสมัคร</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:otherwise>
        </c:choose>
    </section>
</main>

<!-- Modal: เลือกพื้นที่เพาะปลูกที่บันทึกไว้ -->
<div class="modal fade" id="registerLandModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-xl modal-dialog-centered">
        <div class="modal-content register-modal">
            <form id="registerLandForm" onsubmit="return false;">
                <input type="hidden" id="registerCycleId">
                <div class="modal-header register-modal-header">
                    <div>
                        <h4><i class="fa-solid fa-map-location-dot"></i> เลือกพื้นที่เพาะปลูก</h4>
                        <p id="modalCycleName"></p>
                    </div>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="ปิด"></button>
                </div>
                <div class="modal-body">
                    <div class="notice-box" id="landRegistrationNotice" role="status" aria-live="polite">
                        <i class="fa-solid fa-circle-info"></i>
                        <span>เลือกพื้นที่ที่บันทึกไว้แล้วได้มากกว่า 1 แปลง ระบบจะใช้ข้อมูลโฉนดและที่ตั้งเดิมโดยอัตโนมัติ</span>
                    </div>
                    <div id="registerLandError" class="alert alert-danger d-none mt-3" role="alert"></div>
                    <c:choose>
                        <c:when test="${empty ownedFarmlands}">
                            <div class="text-center py-4">
                                <i class="fa-solid fa-map-location-dot fa-2x text-success"></i>
                                <h5 class="mt-3">คุณยังไม่มีพื้นที่เพาะปลูก</h5>
                                <p>กรุณาเพิ่มพื้นที่ก่อนลงทะเบียนรอบนี้</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div id="landContainer" class="farm-choice-list">
                                <c:forEach items="${ownedFarmlands}" var="land">
                                    <label class="farm-land-choice">
                                        <input type="checkbox" class="form-check-input select-owned-land"
                                            value="${land.landId}"
                                            data-square-wah="${land.rai * 400 + land.ngan * 100 + land.squreWah}">
                                        <span class="farm-land-choice-copy">
                                            <strong>แปลง #${land.landId} — โฉนด <c:out value="${land.titleDeedNo}"/></strong>
                                            <small><c:out value="${land.location}"/></small>
                                            <small><i class="fa-solid fa-ruler-combined"></i>
                                                ${land.rai} ไร่ ${land.ngan} งาน ${land.squreWah} ตร.ว.</small>
                                        </span>
                                    </label>
                                </c:forEach>
                            </div>
                            <div class="farm-choice-total">
                                <span>เลือกแล้ว <strong id="selectedLandCount">0</strong> แปลง</span>
                                <span>รวม <strong id="selectedLandArea">0 ไร่ 0 งาน 0 ตร.ว.</strong></span>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    <a id="addFarmlandFromModal" class="add-land-btn farm-add-link"
                       href="${pageContext.request.contextPath}/farmer/farmlands/new">
                        <i class="fa-solid fa-plus-circle"></i> เพิ่มพื้นที่เพาะปลูกใหม่
                    </a>
                </div>
                <div class="modal-footer">
                    <button type="button" class="modal-cancel-btn" data-bs-dismiss="modal">ยกเลิก</button>
                    <button type="button" class="modal-submit-btn" id="submitRegisterButton"
                            onclick="submitSelectedLands()" disabled>
                        <i class="fa-solid fa-paper-plane"></i> ยืนยันการลงทะเบียน
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/fragments/farmer_footer.jsp"/>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
/* Hero Carousel */
let currentHeroSlide = 0;
const heroSlides = document.querySelectorAll(".hero-slide");
const heroDots = document.querySelectorAll(".carousel-dot");
let heroInterval;

function showHeroSlide(index) {
    if (heroSlides.length === 0) return;
    heroSlides.forEach(slide => slide.classList.remove("active"));
    heroDots.forEach(dot => dot.classList.remove("active"));

    currentHeroSlide = index;
    heroSlides[currentHeroSlide].classList.add("active");
    if (heroDots[currentHeroSlide]) {
        heroDots[currentHeroSlide].classList.add("active");
    }
}

function nextHeroSlide() {
    if (heroSlides.length === 0) return;
    let nextIndex = (currentHeroSlide + 1) % heroSlides.length;
    showHeroSlide(nextIndex);
}

function startHeroCarousel() {
    if (heroSlides.length === 0) return;
    heroInterval = setInterval(nextHeroSlide, 5000);
}

function resetHeroCarousel() {
    clearInterval(heroInterval);
    startHeroCarousel();
}

heroDots.forEach((dot, index) => {
    dot.addEventListener("click", () => {
        showHeroSlide(index);
        resetHeroCarousel();
    });
});

startHeroCarousel();

/* Registration: choose existing farmland IDs instead of uploading a new parcel */
function openRegisterModal(cycleId, cycleName) {
    document.getElementById("registerCycleId").value = cycleId;
    document.getElementById("modalCycleName").textContent = cycleName;
    document.getElementById("registerLandError").classList.add("d-none");
    const addLink = document.getElementById("addFarmlandFromModal");
    addLink.href = "${pageContext.request.contextPath}/farmer/farmlands/new?returnCycleId=" + encodeURIComponent(cycleId);
    document.querySelectorAll(".select-owned-land").forEach(box => box.checked = false);
    updateSelectedLands();
    bootstrap.Modal.getOrCreateInstance(document.getElementById("registerLandModal")).show();
}
function updateSelectedLands() {
    const boxes = Array.from(document.querySelectorAll(".select-owned-land:checked"));
    const total = boxes.reduce((sum, box) => sum + Number(box.dataset.squareWah || 0), 0);
    const rai = Math.floor(total / 400);
    const ngan = Math.floor((total % 400) / 100);
    const wah = Math.round((total % 100) * 100) / 100;
    const count = document.getElementById("selectedLandCount");
    const area = document.getElementById("selectedLandArea");
    if (count) count.textContent = String(boxes.length);
    if (area) area.textContent = rai + " ไร่ " + ngan + " งาน " + wah + " ตร.ว.";
    document.getElementById("submitRegisterButton").disabled = boxes.length === 0;
}
document.querySelectorAll(".select-owned-land").forEach(box =>
    box.addEventListener("change", updateSelectedLands));

async function submitSelectedLands() {
    const selected = Array.from(document.querySelectorAll(".select-owned-land:checked"));
    if (selected.length === 0) return;
    const button = document.getElementById("submitRegisterButton");
    const errorBox = document.getElementById("registerLandError");
    errorBox.classList.add("d-none");
    const payload = new URLSearchParams();
    payload.append("cycleId", document.getElementById("registerCycleId").value);
    selected.forEach(box => payload.append("landIds", box.value));
    <c:if test="${not empty _csrf}">
    payload.append("${_csrf.parameterName}", "${_csrf.token}");
    </c:if>
    button.disabled = true;
    button.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> กำลังบันทึก...';
    try {
        const response = await fetch("${pageContext.request.contextPath}/farmer/register-cycle", {
            method: "POST",
            headers: {"Content-Type": "application/x-www-form-urlencoded; charset=UTF-8", "Accept": "application/json"},
            body: payload.toString()
        });
        const result = await response.json();
        if (!response.ok || !result.success) throw new Error(result.message || "ลงทะเบียนไม่สำเร็จ");
        window.location.href = "${pageContext.request.contextPath}/farmer/registered-cycles";
    } catch (e) {
        errorBox.textContent = e.message || "เกิดข้อผิดพลาด กรุณาลองอีกครั้ง";
        errorBox.classList.remove("d-none");
        button.disabled = false;
        button.innerHTML = '<i class="fa-solid fa-paper-plane"></i> ยืนยันการลงทะเบียน';
    }
}

// Return from /farmer/farmlands/new and open the cycle the farmer originally selected.
document.addEventListener("DOMContentLoaded", () => {
    const cycle = new URLSearchParams(window.location.search).get("registerCycle");
    if (!cycle || !/^\d+$/.test(cycle)) return;
    const button = document.querySelector('[data-register-cycle-id="' + cycle + '"]');
    if (button && !button.disabled) button.click();
});

/* Notification Dropdown */
document.addEventListener("DOMContentLoaded", function() {
    const button = document.getElementById("notificationButton");
    const dropdown = document.getElementById("notificationDropdown");

    if (button && dropdown) {
        button.addEventListener("click", function(e) {
            e.stopPropagation();
            dropdown.classList.toggle("show");
        });
        dropdown.addEventListener("click", function(e) {
            e.stopPropagation();
        });
        document.addEventListener("click", function() {
            dropdown.classList.remove("show");
        });
    }
});
</script>

</body>
</html>
