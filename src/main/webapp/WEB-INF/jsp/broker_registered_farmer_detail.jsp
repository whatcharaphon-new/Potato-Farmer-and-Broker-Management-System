<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>รายละเอียดเกษตรกรที่ลงทะเบียน - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_registered_farmer_detail.css?v=2">
    <script defer src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>
</head>

<body class="broker-farmer-detail-page">

<!-- Navbar -->
<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="cycle"/>
</jsp:include>

<!-- Page Container -->
<main class="page-container brf-page">
    <%-- Page title and original review action --%>
    <header class="brf-page-header">
        <div class="brf-header-left">
            <a class="brf-back-btn" href="${pageContext.request.contextPath}/broker/cycle/${cycle.cyleId}/farmers" title="กลับไปหน้ารายชื่อผู้ลงทะเบียน" aria-label="กลับไปหน้ารายชื่อผู้ลงทะเบียน">
                <i class="fa-solid fa-arrow-left"></i>
            </a>
            <div class="brf-page-identity">
                <div class="brf-overline"><span class="brf-overline-dot"></span> BROKER / REGISTRATION REVIEW</div>
                <h1>รายละเอียดเกษตรกรที่ลงทะเบียน</h1>
                <p>ตรวจสอบข้อมูลเกษตรกร พื้นที่เพาะปลูก และเอกสารสิทธิ์ก่อนพิจารณาคำขอ</p>
                <div class="brf-header-chips">
                    <span class="brf-header-chip"><i class="fa-solid fa-seedling"></i> <c:out value="${cycle.cycleName}"/></span>
                    <span class="brf-header-chip muted">รหัสรอบ CC<c:out value="${cycle.cyleId}"/></span>
                </div>
            </div>
        </div>
        <button type="button" class="brf-primary-action btn-open-review" data-bs-toggle="modal" data-bs-target="#reviewModal">
            <i class="fa-solid fa-clipboard-check"></i> พิจารณาการลงทะเบียน
        </button>
    </header>

    <%-- Status changes according to the actual registration record --%>
    <section class="brf-status-panel" aria-label="สถานะการลงทะเบียน">
        <div class="brf-status-symbol">
            <c:choose>
                <c:when test="${register.regStatus eq 'APPROVED'}"><i class="fa-solid fa-circle-check"></i></c:when>
                <c:when test="${register.regStatus eq 'REJECTED'}"><i class="fa-solid fa-circle-xmark"></i></c:when>
                <c:otherwise><i class="fa-regular fa-clock"></i></c:otherwise>
            </c:choose>
        </div>
        <div class="brf-status-copy">
            <span class="brf-eyebrow">สถานะคำขอลงทะเบียน</span>
            <c:choose>
                <c:when test="${register.regStatus eq 'APPROVED'}">
                    <h2>อนุมัติการลงทะเบียนแล้ว</h2>
                    <p>เกษตรกรได้รับอนุมัติให้เข้าร่วมรอบเพาะปลูกนี้</p>
                </c:when>
                <c:when test="${register.regStatus eq 'REJECTED'}">
                    <h2>ไม่อนุมัติการลงทะเบียน</h2>
                    <p>คำขอนี้ไม่ได้รับการอนุมัติ</p>
                    <c:if test="${not empty register.brokerRemark}">
                        <p class="brf-decision-reason"><b>เหตุผล:</b> <c:out value="${register.brokerRemark}"/></p>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <h2>รอการพิจารณาจากโบรกเกอร์</h2>
                    <p>โปรดตรวจสอบข้อมูลผู้สมัครและภาพโฉนดทั้งสองด้านก่อนอนุมัติหรือปฏิเสธ</p>
                </c:otherwise>
            </c:choose>
        </div>
        <span class="brf-status-chip ${register.regStatus eq 'APPROVED' ? 'approved' : register.regStatus eq 'REJECTED' ? 'rejected' : 'pending'}">
            <c:choose>
                <c:when test="${register.regStatus eq 'APPROVED'}">อนุมัติแล้ว</c:when>
                <c:when test="${register.regStatus eq 'REJECTED'}">ไม่อนุมัติ</c:when>
                <c:otherwise>รอดำเนินการ</c:otherwise>
            </c:choose>
        </span>
    </section>

    <%-- Core farmer and cycle information --%>
    <div class="brf-info-grid">
        <article class="brf-panel brf-farmer-panel">
            <div class="brf-panel-heading">
                <span class="brf-panel-icon blue"><i class="fa-solid fa-id-card"></i></span>
                <div>
                    <span class="brf-eyebrow">FARMER PROFILE</span>
                    <h2>ข้อมูลเกษตรกร</h2>
                    <p>ข้อมูลส่วนตัวสำหรับตรวจสอบการลงทะเบียน</p>
                </div>
            </div>
            <div class="brf-profile-strip">
                <div class="brf-avatar">
                    <c:choose>
                        <c:when test="${not empty farmer.profileImagePath and farmer.profileImagePath ne 'default-profile.png'}">
                            <img src="${pageContext.request.contextPath}/uploads/profile/${farmer.profileImagePath}" alt="รูปประจำตัวเกษตรกร" onerror="this.style.display='none';this.nextElementSibling.style.display='grid'">
                            <span class="brf-avatar-fallback" style="display:none"><i class="fa-solid fa-user"></i></span>
                        </c:when>
                        <c:otherwise><span class="brf-avatar-fallback"><i class="fa-solid fa-user"></i></span></c:otherwise>
                    </c:choose>
                </div>
                <div class="brf-profile-title">
                    <span>ผู้สมัครเข้าร่วมรอบเพาะปลูก</span>
                    <h3><c:out value="${farmer.firstname}"/> <c:out value="${farmer.lastname}"/></h3>
                    <small><i class="fa-solid fa-at"></i> <c:out value="${farmer.userName}"/></small>
                </div>
            </div>
            <div class="brf-data-list">
                <div class="brf-data-row"><span><i class="fa-solid fa-user"></i> ชื่อผู้ใช้งาน</span><strong><c:out value="${farmer.userName}"/></strong></div>
                <div class="brf-data-row"><span><i class="fa-solid fa-phone"></i> เบอร์โทรศัพท์</span><strong><c:out value="${farmer.phoneNumber}"/></strong></div>
                <div class="brf-data-row brf-data-address"><span><i class="fa-solid fa-location-dot"></i> ที่อยู่</span><strong><c:out value="${farmer.address}"/></strong></div>
            </div>
        </article>
        <article class="brf-panel brf-cycle-panel">
            <div class="brf-panel-heading">
                <span class="brf-panel-icon green"><i class="fa-solid fa-seedling"></i></span>
                <div>
                    <span class="brf-eyebrow">CROP CYCLE</span>
                    <h2>ข้อมูลรอบเพาะปลูก</h2>
                    <p>รายละเอียดรอบที่เกษตรกรยื่นสมัคร</p>
                </div>
            </div>
            <div class="brf-cycle-highlight">
                <span>รอบเพาะปลูกที่ลงทะเบียน</span>
                <strong><c:out value="${cycle.cycleName}"/></strong>
                <small>CC<c:out value="${cycle.cyleId}"/> · <c:out value="${cycle.potatoType}"/></small>
            </div>
            <div class="brf-cycle-facts">
                <div class="brf-fact">
                    <span class="brf-fact-icon"><i class="fa-regular fa-calendar-check"></i></span>
                    <div><small>วันที่ลงทะเบียน</small><strong><time class="brf-thai-date" data-date="${register.registerDate}"><c:out value="${register.registerDate}"/></time></strong></div>
                </div>
                <div class="brf-fact">
                    <span class="brf-fact-icon green"><i class="fa-solid fa-leaf"></i></span>
                    <div><small>สายพันธุ์มันฝรั่ง</small><strong><c:out value="${cycle.potatoType}"/></strong></div>
                </div>
                <div class="brf-fact">
                    <span class="brf-fact-icon orange"><i class="fa-solid fa-baht-sign"></i></span>
                    <div><small>ราคารับซื้อประกัน</small><strong><fmt:formatNumber value="${cycle.purchasePrice}" pattern="#,##0.00"/> บาท/กก.</strong></div>
                </div>
                <div class="brf-fact">
                    <span class="brf-fact-icon purple"><i class="fa-solid fa-layer-group"></i></span>
                    <div><small>พื้นที่ที่ยื่นลงทะเบียน</small><strong><c:out value="${landCount}"/> แปลง</strong></div>
                </div>
            </div>
        </article>
    </div>

    <%-- Total area in rai-ngan-square-wah, one compact summary like the Farmer page --%>
    <c:set var="brfTotalWah" value="0"/>
    <c:forEach items="${lands}" var="brfLandArea">
        <c:set var="brfTotalWah" value="${brfTotalWah + brfLandArea.rai * 400 + brfLandArea.ngan * 100 + brfLandArea.squreWah}"/>
    </c:forEach>
    <section class="brf-panel brf-land-section" aria-label="รายละเอียดพื้นที่เพาะปลูก">
        <div class="brf-land-section-header">
            <div class="brf-panel-heading">
                <span class="brf-panel-icon blue"><i class="fa-solid fa-map-location-dot"></i></span>
                <div>
                    <span class="brf-eyebrow">REGISTERED FARMLANDS</span>
                    <h2>รายละเอียดพื้นที่เพาะปลูก</h2>
                    <p>ตรวจสอบเลขโฉนด ที่ตั้ง และรูปเอกสารสิทธิ์ของแต่ละแปลง</p>
                </div>
            </div>
            <div class="brf-area-total">
                <span><i class="fa-solid fa-ruler-combined"></i> พื้นที่เพาะปลูกรวม</span>
                <strong>
                    <fmt:formatNumber value="${(brfTotalWah - (brfTotalWah mod 400)) div 400}" pattern="#,##0"/> ไร่
                    <fmt:formatNumber value="${((brfTotalWah mod 400) - (brfTotalWah mod 100)) div 100}" pattern="#,##0"/> งาน
                    <fmt:formatNumber value="${brfTotalWah mod 100}" pattern="#,##0.##"/> ตร.ว.
                </strong>
                <small><i class="fa-solid fa-layer-group"></i> ทั้งหมด <c:out value="${landCount}"/> แปลง</small>
            </div>
        </div>
        <c:choose>
            <c:when test="${not empty lands}">
                <div class="brf-land-grid ${landCount eq 1 ? 'single' : ''}">
                    <c:forEach items="${lands}" var="land" varStatus="st">
                        <article class="brf-land-card">
                            <div class="brf-land-card-head">
                                <div class="brf-land-name">
                                    <span class="brf-land-pin"><i class="fa-solid fa-map-pin"></i></span>
                                    <div><small>REGISTERED LAND ${st.count}</small><h3>แปลงที่ ${st.count}</h3></div>
                                </div>
                                <span class="brf-land-size"><i class="fa-solid fa-ruler-combined"></i>
                                    <fmt:formatNumber value="${land.rai}" pattern="#,##0.##"/> ไร่
                                    <fmt:formatNumber value="${land.ngan}" pattern="#,##0.##"/> งาน
                                    <fmt:formatNumber value="${land.squreWah}" pattern="#,##0.##"/> ตร.ว.
                                </span>
                            </div>
                            <div class="brf-land-card-body">
                                <div class="brf-land-data">
                                    <div class="brf-land-data-item"><span class="brf-land-data-icon"><i class="fa-regular fa-file-lines"></i></span><div><small>เลขโฉนด / เอกสารสิทธิ์</small><strong><c:out value="${land.titleDeedNo}"/></strong></div></div>
                                    <div class="brf-land-data-item"><span class="brf-land-data-icon location"><i class="fa-solid fa-location-dot"></i></span><div><small>ที่ตั้งแปลง</small><strong><c:out value="${land.location}"/></strong></div></div>
                                </div>
                                <div class="brf-deed-action-box">
                                    <div class="brf-deed-text"><span class="brf-deed-icon"><i class="fa-regular fa-images"></i></span><div><strong>เอกสารสิทธิ์แปลงที่ดิน</strong><small>ตรวจสอบรูปโฉนดด้านหน้าและด้านหลัง</small></div></div>
                                    <c:choose>
                                        <c:when test="${not empty land.titleDeedImagePath or not empty land.titleDeedBackImagePath}">
                                            <button type="button" class="brf-btn-view-deed" data-front="${pageContext.request.contextPath}/uploads/titledeed/${land.titleDeedImagePath}" data-back="${pageContext.request.contextPath}/uploads/titledeed/${land.titleDeedBackImagePath}" onclick="openLandGallery(this.dataset.front, this.dataset.back)">
                                                <i class="fa-regular fa-images"></i> ดูรูปโฉนด <i class="fa-solid fa-arrow-up-right-from-square"></i>
                                            </button>
                                        </c:when>
                                        <c:otherwise><span class="brf-no-deed">ไม่มีรูปเอกสารแนบ</span></c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="brf-empty-land"><i class="fa-solid fa-map-location-dot"></i><h3>ยังไม่มีข้อมูลพื้นที่เพาะปลูก</h3><p>ไม่พบรายการแปลงที่ดินของคำขอนี้</p></div>
            </c:otherwise>
        </c:choose>
    </section>
    <div class="brf-page-bottom-note"><i class="fa-solid fa-circle-info"></i> ควรตรวจสอบข้อมูลและเอกสารสิทธิ์ให้ถูกต้องก่อนบันทึกผลการพิจารณา</div>
</main>

<!-- Review Modal (พิจารณาอนุมัติ / ปฏิเสธ) -->
<div class="modal fade" id="reviewModal" tabindex="-1" aria-labelledby="reviewModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content review-modal">

            <div class="modal-header review-header">
                <div>
                    <span class="modal-sub-tag">DECISION PORTAL</span>
                    <h4 class="mb-0" id="reviewModalLabel"><i class="fa-solid fa-clipboard-check me-2"></i>พิจารณาการลงทะเบียนรอบเพาะปลูก</h4>
                    <p class="mb-0 text-white-50">${cycle.cycleName}</p>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <form action="${pageContext.request.contextPath}/broker/register/update-status" method="post">
                <input type="hidden" name="registerId" value="${register.registerId}">
                <input type="hidden" name="cycleId" value="${cycle.cyleId}">
                <input type="hidden" name="farmerId" value="${farmer.farmerId}">
                <input type="hidden" id="brokerRemark" name="brokerRemark">

                <div class="modal-body p-4">
                    <!-- Applicant Summary -->
                    <div class="review-summary-grid mb-4">
                        <div class="review-summary-item">
                            <span>ชื่อเกษตรกร</span>
                            <strong>${farmer.firstname} ${farmer.lastname}</strong>
                        </div>
                        <div class="review-summary-item">
                            <span>รอบเพาะปลูก</span>
                            <strong>${cycle.cycleName}</strong>
                        </div>
                        <div class="review-summary-item">
                            <span>จำนวนพื้นที่</span>
                            <strong>${landCount} แปลง</strong>
                        </div>
                        <div class="review-summary-item">
                            <span>สถานะปัจจุบัน</span>
                            <strong class="text-amber">${register.regStatus}</strong>
                        </div>
                    </div>

                    <label class="form-label-choice mb-2">ผลการพิจารณา <span class="text-danger">*</span></label>

                    <div class="review-choice-grid">
                        <label class="choice-card approve">
                            <input type="radio" name="status" value="APPROVED" checked onchange="toggleRejectReason()">
                            <div class="choice-content">
                                <div class="choice-icon approve-icon">
                                    <i class="fa-solid fa-circle-check"></i>
                                </div>
                                <div>
                                    <b>อนุมัติ</b>
                                    <p>อนุมัติเข้าร่วมโครงการและจัดสรรปัจจัยการผลิต</p>
                                </div>
                            </div>
                        </label>

                        <label class="choice-card reject">
                            <input type="radio" name="status" value="REJECTED" onchange="toggleRejectReason()">
                            <div class="choice-content">
                                <div class="choice-icon reject-icon">
                                    <i class="fa-solid fa-circle-xmark"></i>
                                </div>
                                <div>
                                    <b>ไม่อนุมัติ</b>
                                    <p>ปฏิเสธการลงทะเบียนของเกษตรกรรายนี้</p>
                                </div>
                            </div>
                        </label>
                    </div>

                    <!-- Reject Reason Accordion / Container -->
                    <div class="reject-reason-box" id="rejectReasonBox">
                        <div class="reject-reason-header">
                            <div class="reject-reason-icon">
                                <i class="fa-solid fa-triangle-exclamation"></i>
                            </div>
                            <div>
                                <h5>ระบุเหตุผลที่ไม่อนุมัติ</h5>
                                <p>เลือกเหตุผลสำคัญเพื่อให้เกษตรกรเข้าใจและแก้ไขเอกสาร</p>
                            </div>
                        </div>

                        <div class="reject-form-group">
                            <label for="rejectReasonSelect">เหตุผลหลัก <span>*</span></label>
                            <div class="reject-select-wrapper">
                                <i class="fa-solid fa-list-check"></i>
                                <select id="rejectReasonSelect" class="reject-select" onchange="handleRejectReasonChange()">
                                    <option value="">-- เลือกเหตุผลที่ไม่อนุมัติ --</option>
                                    <option value="เอกสารสิทธิ์ไม่ชัดเจน">เอกสารสิทธิ์ไม่ชัดเจน</option>
                                    <option value="ข้อมูลพื้นที่ไม่ครบถ้วน">ข้อมูลพื้นที่ไม่ครบถ้วน</option>
                                    <option value="ข้อมูลพื้นที่ไม่ตรงกับเอกสารสิทธิ์">ข้อมูลพื้นที่ไม่ตรงกับเอกสารสิทธิ์</option>
                                    <option value="รูปเอกสารสิทธิ์ไม่ครบถ้วน">รูปเอกสารสิทธิ์ไม่ครบถ้วน</option>
                                    <option value="พื้นที่ไม่ผ่านเงื่อนไขการเข้าร่วมรอบ">พื้นที่ไม่ผ่านเงื่อนไขการเข้าร่วมรอบ</option>
                                    <option value="จำนวนเกษตรกรในรอบครบแล้ว">จำนวนเกษตรกรในรอบครบแล้ว</option>
                                    <option value="ข้อมูลผู้สมัครไม่ครบถ้วน">ข้อมูลผู้สมัครไม่ครบถ้วน</option>
                                    <option value="OTHER">อื่น ๆ</option>
                                </select>
                            </div>
                        </div>

                        <div class="reject-form-group other-reason-group" id="otherReasonGroup">
                            <label for="otherRejectReason">ระบุเหตุผลอื่น <span>*</span></label>
                            <textarea id="otherRejectReason"
                                      rows="3"
                                      maxlength="400"
                                      class="reject-textarea"
                                      placeholder="กรุณาระบุรายละเอียดเพิ่มเติมที่ต้องการแจ้งเกษตรกร..."></textarea>
                        </div>

                        <div class="reject-visible-note">
                            <i class="fa-solid fa-circle-info"></i>
                            <span>ข้อความและเหตุผลนี้จะแสดงให้เกษตรกรเห็นในหน้ารายละเอียดรอบที่ลงทะเบียนทันที</span>
                        </div>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn-cancel" data-bs-dismiss="modal">ยกเลิก</button>
                    <button type="submit" class="btn-confirm">
                        <i class="fa-solid fa-floppy-disk me-1"></i> บันทึกการพิจารณา
                    </button>
                </div>
            </form>

        </div>
    </div>
</div>

<!-- Fullscreen Image Viewer Modal -->
<div id="imageViewer" class="image-viewer">
    <button type="button" class="viewer-close" onclick="closeGallery()" title="ปิด" aria-label="ปิดภาพขยาย">
        <i class="fa-solid fa-xmark"></i>
    </button>
    <button type="button" class="viewer-arrow left" onclick="prevImage()" title="รูปก่อนหน้า" aria-label="รูปก่อนหน้า">
        <i class="fa-solid fa-chevron-left"></i>
    </button>
    <div class="viewer-content">
        <img id="viewerImage" src="" alt="ภาพขยาย">
        <div id="imageCounter" class="image-counter">1 / 1</div>
    </div>
    <button type="button" class="viewer-arrow right" onclick="nextImage()" title="รูปถัดไป" aria-label="รูปถัดไป">
        <i class="fa-solid fa-chevron-right"></i>
    </button>
</div>

<c:if test="${success eq 'approved'}">
    <script>
        alert("อนุมัติการลงทะเบียนสำเร็จ");
        window.location.href = "${pageContext.request.contextPath}/broker/cycle/${cycle.cyleId}/farmers";
    </script>
</c:if>

<c:if test="${success eq 'rejected'}">
    <script>
        alert("ปฏิเสธการลงทะเบียนสำเร็จ");
        window.location.href = "${pageContext.request.contextPath}/broker/cycle/${cycle.cyleId}/farmers";
    </script>
</c:if>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
// Format ISO dates to readable Thai Buddhist years without changing server data.
function brfFormatThaiDates() {
    const months = ["ม.ค.", "ก.พ.", "มี.ค.", "เม.ย.", "พ.ค.", "มิ.ย.", "ก.ค.", "ส.ค.", "ก.ย.", "ต.ค.", "พ.ย.", "ธ.ค."];
    document.querySelectorAll(".brf-thai-date[data-date]").forEach(function (node) {
        const match = /^([0-9]{4})-([0-9]{2})-([0-9]{2})$/.exec(node.dataset.date || "");
        if (!match) return;
        const month = Number(match[2]);
        if (month < 1 || month > 12) return;
        node.textContent = Number(match[3]) + " " + months[month - 1] + " " + (Number(match[1]) + 543);
    });
}
if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", brfFormatThaiDates);
} else {
    brfFormatThaiDates();
}

let galleryImages = [];
let currentIndex = 0;

function openLandGallery(frontImage, backImage) {
    galleryImages = [];
    if (frontImage && !frontImage.includes("null") && !frontImage.endsWith("/") && !frontImage.endsWith("/undefined")) {
        galleryImages.push(frontImage);
    }
    if (backImage && !backImage.includes("null") && !backImage.endsWith("/") && !backImage.endsWith("/undefined")) {
        galleryImages.push(backImage);
    }
    if (galleryImages.length === 0) {
        alert("ไม่พบรูปโฉนด");
        return;
    }
    currentIndex = 0;
    showCurrentImage();
    document.getElementById("imageViewer").style.display = "flex";
}

function showCurrentImage() {
    document.getElementById("viewerImage").src = galleryImages[currentIndex];
    document.getElementById("imageCounter").innerText = (currentIndex + 1) + " / " + galleryImages.length;
}

function closeGallery() {
    document.getElementById("imageViewer").style.display = "none";
    document.getElementById("viewerImage").src = "";
}

function nextImage() {
    if (galleryImages.length === 0) return;
    currentIndex = (currentIndex + 1) % galleryImages.length;
    showCurrentImage();
}

function prevImage() {
    if (galleryImages.length === 0) return;
    currentIndex = (currentIndex - 1 + galleryImages.length) % galleryImages.length;
    showCurrentImage();
}

document.addEventListener("keydown", function(e) {
    const viewer = document.getElementById("imageViewer");
    if (viewer && viewer.style.display === "flex") {
        if (e.key === "Escape") closeGallery();
        if (e.key === "ArrowRight") nextImage();
        if (e.key === "ArrowLeft") prevImage();
    }
});

function toggleRejectReason() {
    const selected = document.querySelector('input[name="status"]:checked');
    const box = document.getElementById("rejectReasonBox");
    const reasonSelect = document.getElementById("rejectReasonSelect");

    if (!selected || !box) return;

    if (selected.value === "REJECTED") {
        box.classList.add("show");
        if (reasonSelect) reasonSelect.required = true;
    } else {
        box.classList.remove("show");
        clearRejectReasonForm();
    }
}

function handleRejectReasonChange() {
    const select = document.getElementById("rejectReasonSelect");
    const otherGroup = document.getElementById("otherReasonGroup");
    const otherInput = document.getElementById("otherRejectReason");

    if (!select || !otherGroup || !otherInput) return;

    if (select.value === "OTHER") {
        otherGroup.classList.add("show");
        otherInput.required = true;
        setTimeout(() => otherInput.focus(), 100);
    } else {
        otherGroup.classList.remove("show");
        otherInput.required = false;
        otherInput.value = "";
    }
}

function clearRejectReasonForm() {
    const reasonSelect = document.getElementById("rejectReasonSelect");
    const otherInput = document.getElementById("otherRejectReason");
    const brokerRemark = document.getElementById("brokerRemark");
    const otherGroup = document.getElementById("otherReasonGroup");

    if (reasonSelect) {
        reasonSelect.value = "";
        reasonSelect.required = false;
    }
    if (otherInput) {
        otherInput.value = "";
        otherInput.required = false;
    }
    if (brokerRemark) {
        brokerRemark.value = "";
    }
    if (otherGroup) {
        otherGroup.classList.remove("show");
    }
}

function buildBrokerRemark() {
    const reasonSelect = document.getElementById("rejectReasonSelect");
    const otherReason = document.getElementById("otherRejectReason");
    const brokerRemark = document.getElementById("brokerRemark");

    if (!reasonSelect || !brokerRemark) return false;

    let reason = reasonSelect.value;
    if (reason === "") {
        alert("กรุณาเลือกเหตุผลที่ไม่อนุมัติ");
        reasonSelect.focus();
        return false;
    }

    if (reason === "OTHER") {
        const customReason = otherReason ? otherReason.value.trim() : "";
        if (customReason === "") {
            alert("กรุณาระบุเหตุผลอื่น");
            if (otherReason) otherReason.focus();
            return false;
        }
        reason = customReason;
    }

    brokerRemark.value = reason;
    return true;
}

document.addEventListener("DOMContentLoaded", function() {
    toggleRejectReason();
    handleRejectReasonChange();

    const reviewForm = document.querySelector('form[action$="/broker/register/update-status"]');
    if (!reviewForm) return;

    reviewForm.addEventListener("submit", function(event) {
        const selected = document.querySelector('input[name="status"]:checked');
        if (!selected) {
            event.preventDefault();
            alert("กรุณาเลือกผลการพิจารณา");
            return;
        }

        if (selected.value === "APPROVED") {
            const brokerRemark = document.getElementById("brokerRemark");
            if (brokerRemark) brokerRemark.value = "";
            return;
        }

        if (selected.value === "REJECTED") {
            const valid = buildBrokerRemark();
            if (!valid) {
                event.preventDefault();
            }
        }
    });
});
</script>

</body>
</html>