<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>พื้นที่เพาะปลูกของฉัน - Potato Smart Farm</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_navbar.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_footer.css?v=1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_farmland.css?v=5">
    <script defer src="${pageContext.request.contextPath}/js/farmer_navbar.js?v=2"></script>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/fragments/farmer_navbar.jsp">
    <jsp:param name="activePage" value="farmlands"/>
</jsp:include>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="isEditing" value="${formMode eq 'edit' and not empty editingLand}" />
<c:choose>
    <c:when test="${isEditing}">
        <c:set var="formAction" value="/farmer/farmlands/${editingLand.landId}/edit"/>
    </c:when>
    <c:otherwise>
        <c:set var="formAction" value="/farmer/farmlands"/>
    </c:otherwise>
</c:choose>

<%-- คำนวณหน่วยรวมแบบเดียวกับหน้ารายละเอียดรอบ (1 ไร่ = 400 ตร.ว.) --%>
<c:set var="totalSquareWah" value="0" />
<c:forEach items="${lands}" var="sumLand">
    <c:set var="totalSquareWah" value="${totalSquareWah + sumLand.rai * 400 + sumLand.ngan * 100 + sumLand.squreWah}" />
</c:forEach>

<main class="farm-page container py-4 py-lg-5">
    <header class="farm-page-heading">
        <div class="farm-page-title">
            <span class="farm-eyebrow"><i class="fa-solid fa-map-location-dot"></i> MY FARMLANDS</span>
            <h1>พื้นที่เพาะปลูกของฉัน</h1>
            <p>จัดการข้อมูลแปลง ดูรูปโฉนด และตรวจสอบรอบเพาะปลูกที่เคยลงทะเบียน</p>
        </div>
        <button type="button" class="farm-btn farm-btn-primary" id="openCreateForm">
            <i class="fa-solid fa-plus"></i> เพิ่มพื้นที่เพาะปลูก
        </button>
    </header>

    <c:if test="${param.saved eq 'created'}">
        <div class="alert alert-success farm-notice" role="status"><i class="fa-solid fa-circle-check"></i> เพิ่มพื้นที่เพาะปลูกสำเร็จ</div>
    </c:if>
    <c:if test="${param.saved eq 'updated'}">
        <div class="alert alert-success farm-notice" role="status"><i class="fa-solid fa-circle-check"></i> แก้ไขข้อมูลพื้นที่เพาะปลูกสำเร็จ</div>
    </c:if>
    <c:if test="${not empty pageError}">
        <div class="alert alert-warning farm-notice" role="alert"><c:out value="${pageError}"/></div>
    </c:if>

    <section class="farm-overview" aria-label="สรุปพื้นที่เพาะปลูก">
        <div class="farm-overview-copy">
            <span class="farm-overview-icon"><i class="fa-solid fa-map-location-dot"></i></span>
            <div>
                <span class="farm-eyebrow">FARMLAND OVERVIEW</span>
                <h2>รายการพื้นที่เพาะปลูก</h2>
                <p>ข้อมูลเอกสารสิทธิ์ ที่ตั้ง ขนาดพื้นที่ และประวัติแต่ละแปลง</p>
            </div>
        </div>
        <div class="farm-overview-stats">
            <span><i class="fa-solid fa-ruler-combined"></i> พื้นที่เพาะปลูกรวม</span>
            <strong>
                <fmt:formatNumber value="${(totalSquareWah - (totalSquareWah mod 400)) div 400}" pattern="#,##0"/> ไร่
                <fmt:formatNumber value="${((totalSquareWah mod 400) - (totalSquareWah mod 100)) div 100}" pattern="#,##0"/> งาน
                <fmt:formatNumber value="${totalSquareWah mod 100}" pattern="#,##0.##"/> ตร.ว.
            </strong>
            <small><i class="fa-solid fa-layer-group"></i> ทั้งหมด ${fn:length(lands)} แปลง</small>
        </div>
    </section>

    <section class="farm-land-list" id="land-list" aria-label="รายการแปลงเพาะปลูก">
        <c:choose>
            <c:when test="${empty lands}">
                <div class="farm-empty">
                    <span><i class="fa-solid fa-seedling"></i></span>
                    <h2>ยังไม่มีพื้นที่เพาะปลูก</h2>
                    <p>เพิ่มแปลงแรกของคุณแล้วนำไปเลือกร่วมรอบเพาะปลูกได้ทันที</p>
                    <button type="button" class="farm-btn farm-btn-primary create-land-trigger">
                        <i class="fa-solid fa-plus"></i> เพิ่มพื้นที่แรกของฉัน
                    </button>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach items="${lands}" var="land" varStatus="st">
                    <c:set var="landHistory" value="${historyByLandId[land.landId]}"/>
                    <article class="farm-land-card" id="land-${land.landId}">
                        <div class="farm-land-card-heading">
                            <div class="farm-land-ident">
                                <span class="farm-land-number-icon"><i class="fa-solid fa-map-pin"></i></span>
                                <div>
                                    <small>FARMLAND ${st.count} <span class="farm-land-id">· #${land.landId}</span></small>
                                    <h3>แปลงที่ ${st.count}</h3>
                                </div>
                            </div>
                            <div class="farm-land-heading-actions">
                                <span class="farm-area-pill"><i class="fa-solid fa-ruler-combined"></i>
                                    <fmt:formatNumber value="${land.rai}" pattern="#,##0.##"/> ไร่
                                    <fmt:formatNumber value="${land.ngan}" pattern="#,##0.##"/> งาน
                                    <fmt:formatNumber value="${land.squreWah}" pattern="#,##0.##"/> ตร.ว.
                                </span>
                                <c:if test="${empty landHistory}">
                                    <button type="button" class="farm-btn farm-btn-edit farm-edit-trigger"
                                            data-edit-action="${ctx}/farmer/farmlands/${land.landId}/edit"
                                            data-deed="<c:out value='${land.titleDeedNo}'/>"
                                            data-location="<c:out value='${land.location}'/>"
                                            data-rai="${land.rai}" data-ngan="${land.ngan}"
                                            data-wah="${land.squreWah}">
                                        <i class="fa-solid fa-pen"></i> แก้ไข
                                    </button>
                                </c:if>
                            </div>
                        </div>

                        <div class="farm-land-info-grid">
                            <div class="farm-land-info-item">
                                <span class="farm-info-icon blue"><i class="fa-solid fa-file-lines"></i></span>
                                <div>
                                    <small>เลขโฉนด / เอกสารสิทธิ์</small>
                                    <strong><c:out value="${land.titleDeedNo}"/></strong>
                                </div>
                            </div>
                            <div class="farm-land-info-item">
                                <span class="farm-info-icon indigo"><i class="fa-solid fa-location-dot"></i></span>
                                <div>
                                    <small>ที่ตั้งแปลง</small>
                                    <strong><c:out value="${land.location}"/></strong>
                                </div>
                            </div>
                            <div class="farm-land-document">
                                <div class="farm-document-heading">
                                    <span class="farm-info-icon green"><i class="fa-regular fa-images"></i></span>
                                    <div>
                                        <strong>เอกสารสิทธิ์แปลงที่ดิน</strong>
                                        <small>ภาพโฉนดด้านหน้าและด้านหลัง</small>
                                    </div>
                                </div>
                                <button type="button" class="farm-view-deed"
                                        data-id="${land.landId}"
                                        data-front="<c:out value='${land.titleDeedImagePath}'/>"
                                        data-back="<c:out value='${land.titleDeedBackImagePath}'/>">
                                    <i class="fa-regular fa-images"></i> ดูรูปโฉนด
                                    <i class="fa-solid fa-arrow-up-right-from-square"></i>
                                </button>
                            </div>
                        </div>

                        <%-- Bootstrap Collapse: ประวัติแต่ละแปลงพับ/ขยายได้เป็นอิสระ --%>
                        <div class="farm-history-wrap">
                            <button type="button" class="farm-history-toggle collapsed"
                                    data-bs-toggle="collapse"
                                    data-bs-target="#farmHistory${land.landId}"
                                    aria-expanded="false"
                                    aria-controls="farmHistory${land.landId}">
                                <span class="farm-history-toggle-left">
                                    <i class="fa-solid fa-clock-rotate-left"></i>
                                    ประวัติการลงทะเบียน
                                    <span class="farm-history-count">${fn:length(landHistory)} รอบ</span>
                                </span>
                                <span class="farm-history-toggle-right">ดูประวัติ <i class="fa-solid fa-chevron-down"></i></span>
                            </button>
                            <div class="collapse" id="farmHistory${land.landId}">
                                <div class="farm-history-content">
                                    <c:choose>
                                        <c:when test="${empty landHistory}">
                                            <div class="farm-history-empty">
                                                <i class="fa-regular fa-calendar-xmark"></i>
                                                ยังไม่เคยนำแปลงนี้ลงทะเบียนรอบเพาะปลูก
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach items="${landHistory}" var="reg">
                                                <div class="farm-history-row">
                                                    <div class="farm-history-details">
                                                        <strong><c:out value="${reg.cycle.cycleName}"/></strong>
                                                        <div class="farm-history-meta">
                                                            <span><i class="fa-solid fa-leaf"></i> <c:out value="${reg.cycle.potatoType}"/></span>
                                                            <span><i class="fa-regular fa-calendar"></i> <c:out value="${reg.registerDate}"/></span>
                                                        </div>
                                                        <div class="farm-status-list">
                                                            <c:choose>
                                                                <c:when test="${reg.regStatus eq 'APPROVED'}">
                                                                    <span class="farm-status approved">อนุมัติแล้ว</span>
                                                                </c:when>
                                                                <c:when test="${reg.regStatus eq 'PENDING'}">
                                                                    <span class="farm-status pending">รออนุมัติ</span>
                                                                </c:when>
                                                                <c:when test="${reg.regStatus eq 'REJECTED'}">
                                                                    <span class="farm-status rejected">ไม่อนุมัติ</span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="farm-status"><c:out value="${reg.regStatus}"/></span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                            <span class="farm-cycle-status">สถานะรอบ: <c:out value="${reg.cycle.status}"/></span>
                                                        </div>
                                                        <c:if test="${reg.regStatus eq 'REJECTED' and not empty reg.brokerRemark}">
                                                            <p class="farm-rejection-note">เหตุผล: <c:out value="${reg.brokerRemark}"/></p>
                                                        </c:if>
                                                    </div>
                                                    <c:choose>
                                                        <c:when test="${reg.regStatus eq 'APPROVED' and (reg.cycle.status eq 'CLOSE' or reg.cycle.status eq 'COMPLETED')}">
                                                            <a href="${ctx}/farmer/registered-cycle/history/${reg.registerId}"
                                                               class="farm-btn farm-btn-outline farm-history-link">
                                                                <i class="fa-regular fa-eye"></i> ดูรายละเอียดรอบ
                                                            </a>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <a href="${ctx}/farmer/registered-cycle/detail/${reg.cycle.cyleId}"
                                                               class="farm-btn farm-btn-outline farm-history-link">
                                                                <i class="fa-regular fa-eye"></i> ดูรายละเอียดรอบ
                                                            </a>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </section>
</main>

<%-- Modal ฟอร์มเพิ่มและแก้ไขแปลง: ใช้ action/field เดิมตาม Controller ปัจจุบัน --%>
<div class="modal fade farm-form-modal" id="land-form" tabindex="-1"
     aria-labelledby="landFormTitle" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <form id="farmlandForm" method="post" enctype="multipart/form-data"
                  action="${ctx}${formAction}" data-create-action="${ctx}/farmer/farmlands">
                <c:if test="${not empty _csrf}">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                </c:if>
                <input type="hidden" name="returnCycleId" id="returnCycleId"
                       value="<c:out value='${returnCycleId}'/>">

                <div class="modal-header farm-modal-header">
                    <div class="farm-modal-heading">
                        <span class="farm-modal-heading-icon"><i class="fa-solid fa-map-location-dot"></i></span>
                        <div>
                            <small id="formEyebrow">${isEditing ? 'EDIT FARMLAND' : 'NEW FARMLAND'}</small>
                            <h2 class="modal-title" id="landFormTitle">${isEditing ? 'แก้ไขข้อมูลพื้นที่เพาะปลูก' : 'เพิ่มพื้นที่เพาะปลูก'}</h2>
                            <p id="landFormDescription">${isEditing ? 'แก้ไขข้อมูลแปลงที่ยังไม่มีประวัติลงทะเบียน' : 'บันทึกพื้นที่ครั้งเดียว เลือกใช้ลงทะเบียนได้หลายรอบ'}</p>
                        </div>
                    </div>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="ปิด"></button>
                </div>

                <div class="modal-body farm-modal-body">
                    <c:if test="${not empty formError}">
                        <div class="alert alert-danger farm-form-error" id="farmFormServerError" role="alert">
                            <i class="fa-solid fa-triangle-exclamation"></i>
                            <c:out value="${formError}"/>
                        </div>
                        <p class="farm-upload-warning" id="farmRetryPhotoNote">
                            <i class="fa-solid fa-images"></i>
                            ระบบไม่ได้เก็บไฟล์ที่เลือกไว้เมื่อการบันทึกไม่สำเร็จ
                            <c:choose>
                                <c:when test="${isEditing}">หากต้องการเปลี่ยนรูป ให้เลือกไฟล์ใหม่อีกครั้ง</c:when>
                                <c:otherwise>กรุณาเลือกรูปด้านหน้าและด้านหลังใหม่ทั้งสองรูป</c:otherwise>
                            </c:choose>
                        </p>
                    </c:if>
                    <div class="farm-form-section-title"><i class="fa-solid fa-map-pin"></i> ข้อมูลเอกสารสิทธิ์และที่ตั้งแปลง</div>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label" for="titleDeedNo">เลขโฉนด / เอกสารสิทธิ์ <em>*</em></label>
                            <input type="text" id="titleDeedNo" name="titleDeedNo" class="form-control"
                                   minlength="1" maxlength="50" required autocomplete="off"
                                   value="<c:out value='${not empty titleDeedNo ? titleDeedNo : editingLand.titleDeedNo}'/>"
                                   placeholder="เช่น 12345 หรือ น.ส.3ก 12345"
                                   aria-describedby="deedHelp deedValidation" spellcheck="false">
                            <div id="deedHelp" class="farm-field-hint">
                                <i class="fa-solid fa-circle-info"></i>
                                เลขโฉนดดูจากหัวเอกสาร (ไม่ใช่เลขที่ดิน/เลขหน้าสำรวจ) กรอกตัวเลข 1–10 หลัก
                                หรือรูปแบบ น.ส.3ก ตามเอกสาร โดยไม่ใส่ขีดคั่น
                            </div>
                            <div id="deedValidation" class="farm-field-error" role="status" aria-live="polite"></div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="location">ที่ตั้งแปลง <em>*</em></label>
                            <input type="text" id="location" name="location" class="form-control"
                                   minlength="8" maxlength="255" required
                                   value="<c:out value='${not empty location ? location : editingLand.location}'/>"
                                   placeholder="เช่น หมู่ 2 ต.ริมใต้ อ.แม่ริม จ.เชียงใหม่">
                            <div class="farm-field-hint">ระบุหมู่บ้าน/หมู่ที่ ตำบล อำเภอ และจังหวัดให้ตรวจสอบได้</div>
                            <div id="farmLocationValidation" class="farm-field-error" role="status" aria-live="polite"></div>
                        </div>
                        <div class="col-12">
                            <div class="farm-area-section-head">
                                <strong><i class="fa-solid fa-ruler-combined"></i> ขนาดพื้นที่ตามเอกสารสิทธิ์</strong>
                                <small>1 ไร่ = 4 งาน = 400 ตารางวา</small>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label" for="rai">ไร่ <em>*</em></label>
                            <div class="farm-unit-input">
                                <input type="number" id="rai" name="rai" class="form-control farm-area-input"
                                       min="0" max="100" step="1" inputmode="numeric" required
                                       value="${not empty rai ? rai : (isEditing ? editingLand.rai : 0)}">
                                <span>ไร่</span>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label" for="ngan">งาน <em>*</em></label>
                            <div class="farm-unit-input">
                                <input type="number" id="ngan" name="ngan" class="form-control farm-area-input"
                                       min="0" max="3" step="1" inputmode="numeric" required
                                       value="${not empty ngan ? ngan : (isEditing ? editingLand.ngan : 0)}">
                                <span>งาน</span>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label" for="squreWah">ตารางวา <em>*</em></label>
                            <div class="farm-unit-input">
                                <input type="number" id="squreWah" name="squreWah" class="form-control farm-area-input"
                                       min="0" max="99.99" step="0.01" inputmode="decimal" required
                                       value="${not empty squreWah ? squreWah : (isEditing ? editingLand.squreWah : 0)}">
                                <span>ตร.ว.</span>
                            </div>
                        </div>
                    </div>
                    <div class="farm-area-preview" id="farmAreaPreviewBox">
                        <span>พื้นที่ที่กรอกทั้งหมด</span>
                        <strong id="totalAreaPreview" aria-live="polite">0 ไร่ 0 งาน 0 ตร.ว.</strong>
                    </div>
                    <div class="farm-field-hint farm-area-guidance">
                        เพื่อความเหมาะสมกับการลงทะเบียนแปลงเพาะปลูก ระบบกำหนดพื้นที่รวมอย่างน้อย 1 งาน
                        และไม่เกิน 100 ไร่ต่อแปลง (เช่น 5 ตร.ว. จะไม่ผ่านเงื่อนไข)
                    </div>
                    <div id="farmAreaValidation" class="farm-field-error" role="status" aria-live="polite"></div>
                    <div class="farm-form-section-title mt-4"><i class="fa-regular fa-images"></i> เอกสารสิทธิ์แปลงที่ดิน</div>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label" for="frontImage">รูปโฉนดด้านหน้า <em id="frontRequiredMark">${isEditing ? '' : '*'}</em></label>
                            <input type="file" id="frontImage" name="frontImage" class="form-control"
                                   accept="image/jpeg,image/png" ${isEditing ? '' : 'required'} data-preview="frontPreview">
                            <div class="farm-upload-preview"><img id="frontPreview" alt="ตัวอย่างรูปโฉนดด้านหน้า" hidden><span>ตัวอย่างด้านหน้า</span></div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="backImage">รูปโฉนดด้านหลัง <em id="backRequiredMark">${isEditing ? '' : '*'}</em></label>
                            <input type="file" id="backImage" name="backImage" class="form-control"
                                   accept="image/jpeg,image/png" ${isEditing ? '' : 'required'} data-preview="backPreview">
                            <div class="farm-upload-preview"><img id="backPreview" alt="ตัวอย่างรูปโฉนดด้านหลัง" hidden><span>ตัวอย่างด้านหลัง</span></div>
                        </div>
                    </div>
                    <div class="farm-modal-note"><i class="fa-solid fa-circle-info"></i> รองรับไฟล์ JPG/PNG ขนาดไม่เกิน 5 MB ต่อภาพ • หากบันทึกไม่สำเร็จต้องเลือกไฟล์ใหม่</div>
                    <div id="existingPhotoNote" class="farm-modal-note ${isEditing ? '' : 'd-none'}">
                        <i class="fa-solid fa-circle-check"></i> ไม่เลือกรูปใหม่จะคงรูปโฉนดเดิมไว้
                    </div>
                </div>
                <div class="modal-footer farm-modal-footer">
                    <button type="button" class="farm-btn farm-btn-outline" data-bs-dismiss="modal">ยกเลิก</button>
                    <button type="submit" class="farm-btn farm-btn-primary" id="saveLandButton">
                        <i class="fa-solid fa-floppy-disk"></i> ${isEditing ? 'บันทึกการแก้ไข' : 'บันทึกพื้นที่เพาะปลูก'}
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<%-- รูปขยายเต็มจอพร้อมปุ่มเลื่อน (โครงสร้างและพฤติกรรมเดียวกับหน้ารายละเอียดรอบ) --%>
<div id="imageViewer" class="farm-image-viewer" role="dialog" aria-modal="true"
     aria-label="ดูรูปโฉนดขนาดใหญ่" aria-hidden="true" tabindex="-1">
    <button type="button" class="farm-viewer-close" id="viewerClose" aria-label="ปิดรูปโฉนด">
        <i class="fa-solid fa-xmark"></i>
    </button>
    <button type="button" class="farm-viewer-arrow farm-viewer-prev" id="viewerPrev" aria-label="รูปก่อนหน้า">
        <i class="fa-solid fa-chevron-left"></i>
    </button>
    <div class="farm-viewer-content">
        <img id="viewerImage" alt="รูปโฉนดขนาดใหญ่">
        <div id="imageCounter" class="farm-image-counter" aria-live="polite">1 / 2</div>
    </div>
    <button type="button" class="farm-viewer-arrow farm-viewer-next" id="viewerNext" aria-label="รูปถัดไป">
        <i class="fa-solid fa-chevron-right"></i>
    </button>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
(function () {
    'use strict';

    const ctx = '${pageContext.request.contextPath}';
    const formModalElement = document.getElementById('land-form');
    const formModal = bootstrap.Modal.getOrCreateInstance(formModalElement);
    const form = document.getElementById('farmlandForm');
    const frontInput = document.getElementById('frontImage');
    const backInput = document.getElementById('backImage');
    const returnCycleInput = document.getElementById('returnCycleId');
    const formTitle = document.getElementById('landFormTitle');
    const formEyebrow = document.getElementById('formEyebrow');
    const formDescription = document.getElementById('landFormDescription');
    const saveButton = document.getElementById('saveLandButton');
    const existingPhotoNote = document.getElementById('existingPhotoNote');
    const deedInput = document.getElementById('titleDeedNo');
    const locationInput = document.getElementById('location');
    const locationValidation = document.getElementById('farmLocationValidation');
    const areaPreviewBox = document.getElementById('farmAreaPreviewBox');
    const areaValidation = document.getElementById('farmAreaValidation');
    const deedValidation = document.getElementById('deedValidation');
    const SERVER_ERROR = document.getElementById('farmFormServerError');
    const RETRY_PHOTO_NOTE = document.getElementById('farmRetryPhotoNote');
    const MIN_SQUARE_WAH = 100;      // 1 งาน: กฎธุรกิจ ปรับให้ตรงนโยบายได้
    const MAX_SQUARE_WAH = 40000;    // 100 ไร่: กฎธุรกิจ ปรับให้ตรงนโยบายได้
    const originalReturnCycleId = returnCycleInput.value;
    let isEditMode = ${isEditing ? 'true' : 'false'};

    function clearServerMessages() {
        if (SERVER_ERROR) SERVER_ERROR.classList.add('d-none');
        if (RETRY_PHOTO_NOTE) RETRY_PHOTO_NOTE.classList.add('d-none');
    }

    function validateDeed(showMessage) {
        const value = deedInput.value.trim().replace(/\s+/g, ' ');
        // โฉนดเลขอารบิก 1-10 หลัก หรือ น.ส.3 ก. ตามด้วยเลขเอกสาร
        const valid = /^(?:[0-9]{1,10}|น\.?\s*ส\.?\s*3\s*ก\.?\s*[0-9]{1,10})$/.test(value)
                && !/^(0+)$/.test(value);
        const message = !value ? 'กรุณากรอกเลขโฉนด/เอกสารสิทธิ์'
                : 'กรุณากรอกเลขโฉนด 1–10 หลัก หรือ น.ส.3ก ตามด้วยหมายเลข (ไม่ใช้เลขที่ดิน)';
        deedInput.setCustomValidity(valid ? '' : message);
        deedValidation.textContent = showMessage && !valid ? message : '';
        deedInput.classList.toggle('is-invalid', showMessage && !valid);
        return valid;
    }

    function validateLocation(showMessage) {
        const value = locationInput.value.trim();
        const valid = value.length >= 8 && value.length <= 255 && !/^[0-9]+$/.test(value);
        const message = 'กรุณาระบุที่ตั้งอย่างน้อย 8 ตัวอักษร พร้อมตำบล อำเภอ และจังหวัด';
        locationInput.setCustomValidity(valid ? '' : message);
        locationInput.classList.toggle('is-invalid', showMessage && !valid);
        locationValidation.textContent = showMessage && !valid ? message : '';
        return valid;
    }

    function validateArea(showMessage) {
        const raiInput = form.elements['rai'];
        const nganInput = form.elements['ngan'];
        const wahInput = form.elements['squreWah'];
        const values = [raiInput, nganInput, wahInput].map(el =>
            el.value.trim() === '' ? NaN : Number(el.value));
        const [rai, ngan, wah] = values;
        const numbersValid = values.every(Number.isFinite)
            && Number.isInteger(rai) && rai >= 0 && rai <= 100
            && Number.isInteger(ngan) && ngan >= 0 && ngan <= 3
            && wah >= 0 && wah < 100 && Math.abs(Math.round(wah * 100) - wah * 100) < 1e-7;
        const total = numbersValid ? rai * 400 + ngan * 100 + wah : 0;
        let message = '';
        if (!numbersValid) {
            message = 'กรุณากรอกไร่ 0–100 (จำนวนเต็ม), งาน 0–3 (จำนวนเต็ม), ตารางวา 0–99.99';
        } else if (total < MIN_SQUARE_WAH) {
            message = 'พื้นที่เพาะปลูกต้องมีอย่างน้อย 1 งาน (100 ตร.ว.)';
        } else if (total > MAX_SQUARE_WAH) {
            message = 'พื้นที่ต่อแปลงต้องไม่เกิน 100 ไร่';
        }
        const valid = message === '';
        areaPreviewBox.classList.toggle('is-invalid', showMessage && !valid);
        areaValidation.textContent = showMessage && !valid ? message : '';
        // แสดงเป็นหน่วยไร่-งาน-ตารางวา ไม่ปัดรวมเป็นไร่จนสับสน
        document.getElementById('totalAreaPreview').textContent =
            numbersValid ? rai + ' ไร่ ' + ngan + ' งาน ' + wah.toLocaleString('th-TH', {maximumFractionDigits: 2}) + ' ตร.ว.'
            : 'กรุณาตรวจสอบจำนวนที่กรอก';
        // เมื่อผ่านแล้วล้าง custom validity ที่เคยตั้ง
        raiInput.setCustomValidity(valid ? '' : message);
        return valid;
    }

    function clearPreviews() {
        ['frontPreview', 'backPreview'].forEach(function (id) {
            const img = document.getElementById(id);
            if (img.dataset.objectUrl) URL.revokeObjectURL(img.dataset.objectUrl);
            img.dataset.objectUrl = '';
            img.removeAttribute('src');
            img.hidden = true;
        });
    }

    function setEditMode(isEdit) {
        isEditMode = isEdit;
        frontInput.required = !isEdit;
        backInput.required = !isEdit;
        document.getElementById('frontRequiredMark').textContent = isEdit ? '' : '*';
        document.getElementById('backRequiredMark').textContent = isEdit ? '' : '*';
        existingPhotoNote.classList.toggle('d-none', !isEdit);
        formEyebrow.textContent = isEdit ? 'EDIT FARMLAND' : 'NEW FARMLAND';
        formTitle.textContent = isEdit ? 'แก้ไขข้อมูลพื้นที่เพาะปลูก' : 'เพิ่มพื้นที่เพาะปลูก';
        formDescription.textContent = isEdit
            ? 'แก้ไขข้อมูลแปลงที่ยังไม่มีประวัติลงทะเบียน'
            : 'บันทึกพื้นที่ครั้งเดียว เลือกใช้ลงทะเบียนได้หลายรอบ';
        saveButton.innerHTML = isEdit
            ? '<i class="fa-solid fa-floppy-disk"></i> บันทึกการแก้ไข'
            : '<i class="fa-solid fa-floppy-disk"></i> บันทึกพื้นที่เพาะปลูก';
    }

    function resetAllFields() {
        form.reset();
        // reset() คืนค่าเริ่มต้นจาก JSP ซึ่งอาจเป็นข้อมูลที่กรอกผิดครั้งก่อน
        // จึงต้องล้างค่าด้วยตัวเองหลังการยกเลิก
        form.elements['titleDeedNo'].value = '';
        form.elements['location'].value = '';
        form.elements['rai'].value = '0';
        form.elements['ngan'].value = '0';
        form.elements['squreWah'].value = '0';
        frontInput.value = '';
        backInput.value = '';
        clearPreviews();
        clearServerMessages();
        deedInput.setCustomValidity('');
        locationInput.setCustomValidity('');
        locationInput.classList.remove('is-invalid');
        locationValidation.textContent = '';
        form.elements['rai'].setCustomValidity('');
        deedInput.classList.remove('is-invalid');
        deedValidation.textContent = '';
        areaPreviewBox.classList.remove('is-invalid');
        areaValidation.textContent = '';
        saveButton.disabled = false;
        setEditMode(false);
        form.action = form.dataset.createAction;
        returnCycleInput.value = '';
        validateArea(false);
    }

    function openNewForm() {
        resetAllFields();
        // หากเปิดจากหน้า Home ให้เก็บรหัสรอบไว้สำหรับนำทางหลังบันทึกสำเร็จ
        returnCycleInput.value = originalReturnCycleId;
        formModal.show();
    }

    function openEditForm(button) {
        resetAllFields();
        form.action = button.dataset.editAction;
        form.elements['titleDeedNo'].value = button.dataset.deed || '';
        form.elements['location'].value = button.dataset.location || '';
        form.elements['rai'].value = button.dataset.rai || '0';
        form.elements['ngan'].value = button.dataset.ngan || '0';
        form.elements['squreWah'].value = button.dataset.wah || '0';
        setEditMode(true);
        validateArea(false);
        formModal.show();
    }

    document.getElementById('openCreateForm').addEventListener('click', openNewForm);
    document.querySelectorAll('.create-land-trigger').forEach(function (button) {
        button.addEventListener('click', openNewForm);
    });
    document.querySelectorAll('.farm-edit-trigger').forEach(function (button) {
        button.addEventListener('click', function () { openEditForm(button); });
    });

    deedInput.addEventListener('input', function () {
        validateDeed(deedInput.value.trim() !== '');
    });
    locationInput.addEventListener('input', function () {
        validateLocation(locationInput.value.trim() !== '');
    });
    document.querySelectorAll('.farm-area-input').forEach(function (input) {
        input.addEventListener('input', function () { validateArea(true); });
    });

    [frontInput, backInput].forEach(function (input) {
        input.addEventListener('change', function () {
            const preview = document.getElementById(input.dataset.preview);
            if (preview.dataset.objectUrl) URL.revokeObjectURL(preview.dataset.objectUrl);
            preview.dataset.objectUrl = '';
            preview.removeAttribute('src');
            preview.hidden = true;
            const file = input.files && input.files[0];
            if (!file) return;
            if (!['image/jpeg', 'image/png'].includes(file.type) || file.size > 5 * 1024 * 1024) {
                alert('รองรับภาพ JPG หรือ PNG ขนาดไม่เกิน 5 MB');
                input.value = '';
                return;
            }
            preview.dataset.objectUrl = URL.createObjectURL(file);
            preview.src = preview.dataset.objectUrl;
            preview.hidden = false;
        });
    });

    form.addEventListener('submit', function (event) {
        const deedOk = validateDeed(true);
        const locationOk = validateLocation(true);
        const areaOk = validateArea(true);
        if (!deedOk || !locationOk || !areaOk || !form.checkValidity()) {
            event.preventDefault();
            form.reportValidity();
            return;
        }
        saveButton.disabled = true;
        saveButton.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> กำลังบันทึก...';
    });

    // กดยกเลิก / X / คลิกฉากหลัง / Escape -> ล้างข้อมูล รวมไฟล์และ preview
    formModalElement.addEventListener('hidden.bs.modal', resetAllFields);

    // ถ้า Server ส่ง Error กลับมา คงข้อมูลช่องข้อความ แต่ไฟล์ต้องเลือกใหม่
    const initialMode = '<c:out value="${formMode}"/>';
    if (initialMode === 'edit' || initialMode === 'create') {
        setEditMode(initialMode === 'edit');
        if (initialMode === 'edit') returnCycleInput.value = '';
        frontInput.value = '';
        backInput.value = '';
        clearPreviews();
        validateArea(false);
        formModal.show();
    } else if (window.location.hash === '#land-form') {
        openNewForm();
    }

    // ดูรูปโฉนดแบบเต็มจอเหมือนหน้ารายละเอียดรอบ
    const viewer = document.getElementById('imageViewer');
    const viewerImage = document.getElementById('viewerImage');
    const imageCounter = document.getElementById('imageCounter');
    const prevButton = document.getElementById('viewerPrev');
    const nextButton = document.getElementById('viewerNext');
    let galleryImages = [];
    let galleryIndex = 0;
    let previousFocus = null;

    function showCurrentImage() {
        if (!galleryImages.length) return;
        viewerImage.src = galleryImages[galleryIndex];
        imageCounter.textContent = (galleryIndex + 1) + ' / ' + galleryImages.length;
    }

    function openGallery(button) {
        galleryImages = [button.dataset.front, button.dataset.back]
            .filter(function (name) { return name && name !== 'null' && name !== 'undefined'; })
            .map(function (name) { return ctx + '/uploads/titledeed/' + encodeURIComponent(name); });
        if (galleryImages.length === 0) {
            alert('ยังไม่มีรูปโฉนดของแปลงนี้');
            return;
        }
        previousFocus = document.activeElement;
        galleryIndex = 0;
        showCurrentImage();
        viewer.classList.add('is-open');
        viewer.setAttribute('aria-hidden', 'false');
        document.body.classList.add('farm-viewer-open');
        viewer.focus();
        updateGalleryNavigation();
    }

    function updateGalleryNavigation() {
        const oneImage = galleryImages.length <= 1;
        prevButton.hidden = oneImage;
        nextButton.hidden = oneImage;
    }

    function closeGallery() {
        viewer.classList.remove('is-open');
        viewer.setAttribute('aria-hidden', 'true');
        viewerImage.removeAttribute('src');
        document.body.classList.remove('farm-viewer-open');
        galleryImages = [];
        if (previousFocus && typeof previousFocus.focus === 'function') previousFocus.focus();
    }

    function moveGallery(direction) {
        if (!galleryImages.length) return;
        galleryIndex = (galleryIndex + direction + galleryImages.length) % galleryImages.length;
        showCurrentImage();
    }

    document.querySelectorAll('.farm-view-deed').forEach(function (button) {
        button.addEventListener('click', function () { openGallery(button); });
    });
    document.getElementById('viewerClose').addEventListener('click', closeGallery);
    prevButton.addEventListener('click', function () { moveGallery(-1); });
    nextButton.addEventListener('click', function () { moveGallery(1); });
    viewer.addEventListener('click', function (event) {
        if (event.target === viewer) closeGallery();
    });
    document.addEventListener('keydown', function (event) {
        if (!viewer.classList.contains('is-open')) return;
        if (event.key === 'Escape') { event.preventDefault(); closeGallery(); }
        if (event.key === 'ArrowLeft') { event.preventDefault(); moveGallery(-1); }
        if (event.key === 'ArrowRight') { event.preventDefault(); moveGallery(1); }
    });
})();
</script>
</body>
</html>
