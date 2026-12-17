
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>รายละเอียดใบเบิกยาและสารเคมี - โบรกเกอร์</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/broker_requisition_detail.css?v=7">

    <script defer
            src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>
</head>

<body class="official-requisition-detail-page broker-requisition-page">

<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="requisition"/>
</jsp:include>

<main class="official-detail-page">

    <!-- HEADER -->
    <header class="official-detail-header">

        <div class="official-detail-header-left">

            <a href="${pageContext.request.contextPath}${backUrl}"
               class="official-back"
               aria-label="ย้อนกลับ">
                <i class="fa-solid fa-arrow-left"></i>
            </a>

            <div class="official-title">

                <div class="official-title-mark">
                    <i class="fa-solid fa-file-invoice"></i>
                </div>

                <div>
                    <span class="document-type">
                        FARM INPUT REQUISITION
                    </span>

                    <h1>รายละเอียดใบเบิกยาและสารเคมี</h1>

                    <p>คำขอเบิกปัจจัยการผลิตเพิ่มเติมของเกษตรกร</p>
                </div>
            </div>
        </div>

        <div class="header-right">

            <div class="document-meta-box">

                <div class="document-meta-item">
                    <span>เลขที่ใบเบิก</span>
                    <strong>REQ${requisition.requisitionId}</strong>
                </div>

                <div class="document-meta-item status-box ${requisition.status eq 'DRAFT' ? 'draft' : requisition.status eq 'SUBMITTED' ? 'submitted' : requisition.status eq 'APPROVED' ? 'approved' : requisition.status eq 'REJECTED' ? 'rejected' : ''}">

                    <span>สถานะเอกสาร</span>

                    <strong>
                        <c:choose>
                            <c:when test="${requisition.status eq 'DRAFT'}">
                                แบบร่าง
                            </c:when>
                            <c:when test="${requisition.status eq 'SUBMITTED'}">
                                รอพิจารณา
                            </c:when>
                            <c:when test="${requisition.status eq 'APPROVED'}">
                                อนุมัติแล้ว
                            </c:when>
                            <c:when test="${requisition.status eq 'REJECTED'}">
                                ไม่อนุมัติ
                            </c:when>
                            <c:otherwise>
                                <c:out value="${requisition.status}"/>
                            </c:otherwise>
                        </c:choose>
                    </strong>

                </div>
            </div>

            <!-- ไม่แสดงปุ่มพิจารณาเมื่อมาจากประวัติ -->
            <c:if test="${requisition.status eq 'SUBMITTED' and not historyView}">
                <button type="button"
                        class="header-review-button"
                        data-bs-toggle="modal"
                        data-bs-target="#reviewModal">
                    <i class="fa-solid fa-clipboard-check"></i>
                    พิจารณาใบเบิก
                </button>
            </c:if>

        </div>
    </header>

    <!-- ALERTS -->
    <c:if test="${success eq 'approved'}">
        <div class="official-alert success">
            <i class="fa-solid fa-circle-check"></i>
            <div>
                <strong>อนุมัติใบเบิกเรียบร้อยแล้ว</strong>
                <p>ระบบบันทึกผลการพิจารณาเรียบร้อยแล้ว</p>
            </div>
        </div>
    </c:if>

    <c:if test="${success eq 'rejected'}">
        <div class="official-alert rejected">
            <i class="fa-solid fa-circle-xmark"></i>
            <div>
                <strong>ไม่อนุมัติใบเบิกเรียบร้อยแล้ว</strong>
                <p>ระบบบันทึกเหตุผลการไม่อนุมัติเรียบร้อยแล้ว</p>
            </div>
        </div>
    </c:if>

    <c:if test="${success eq 'error'}">
        <div class="official-alert error">
            <i class="fa-solid fa-triangle-exclamation"></i>
            <div>
                <strong>ไม่สามารถพิจารณาใบเบิกได้</strong>
                <p>ใบเบิกอาจได้รับการพิจารณาไปแล้ว กรุณาตรวจสอบสถานะล่าสุด</p>
            </div>
        </div>
    </c:if>

    <!-- RESULT -->
    <c:if test="${requisition.status eq 'REJECTED'}">
        <section class="decision-result rejected">

            <div class="decision-result-icon">
                <i class="fa-solid fa-circle-xmark"></i>
            </div>

            <div>
                <span class="decision-label">
                    ผลการพิจารณาจากโบรกเกอร์
                </span>

                <h2>ใบเบิกไม่ได้รับการอนุมัติ</h2>

                <p>
                    <c:choose>
                        <c:when test="${not empty requisition.brokerRemark}">
                            <c:out value="${requisition.brokerRemark}"/>
                        </c:when>
                        <c:otherwise>
                            ไม่ได้ระบุเหตุผลเพิ่มเติม
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>
        </section>
    </c:if>

    <c:if test="${requisition.status eq 'APPROVED'}">
        <section class="decision-result approved">

            <div class="decision-result-icon">
                <i class="fa-solid fa-circle-check"></i>
            </div>

            <div>
                <span class="decision-label">
                    ผลการพิจารณาจากโบรกเกอร์
                </span>

                <h2>ใบเบิกได้รับการอนุมัติแล้ว</h2>

                <c:if test="${not empty requisition.brokerRemark}">
                    <p><c:out value="${requisition.brokerRemark}"/></p>
                </c:if>
            </div>
        </section>
    </c:if>

    <!-- CYCLE -->
    <section class="official-detail-card">

        <div class="official-section-heading with-icon">

            <div class="section-title-icon blue">
                <i class="fa-solid fa-seedling"></i>
            </div>

            <div>
                <h2>ข้อมูลรอบเพาะปลูก</h2>
                <p>ข้อมูลรอบเพาะปลูกที่ใบเบิกฉบับนี้อ้างอิงถึง</p>
            </div>

            <span class="readonly-label">
                <i class="fa-solid fa-lock"></i>
                ข้อมูลจากระบบ
            </span>
        </div>

        <div class="official-data-grid cycle-data-grid">

            <div class="official-data-item emphasis">
                <span>ชื่อรอบเพาะปลูก</span>
                <strong>
                    <c:out value="${cycle.cycleName}"/>
                </strong>
            </div>

            <div class="official-data-item">
                <span>สถานะรอบ</span>

                <strong class="cycle-status-text">
                    <c:choose>
                        <c:when test="${cycle.status eq 'PROGRESS'}">
                            กำลังดำเนินการ
                        </c:when>
                        <c:when test="${cycle.status eq 'OPEN'}">
                            เปิดรับลงทะเบียน
                        </c:when>
                        <c:when test="${cycle.status eq 'CLOSE' or cycle.status eq 'COMPLETED'}">
                            สิ้นสุดแล้ว
                        </c:when>
                        <c:otherwise>
                            <c:out value="${cycle.status}"/>
                        </c:otherwise>
                    </c:choose>
                </strong>
            </div>

            <div class="official-data-item">
                <span>วันที่ส่งใบเบิก</span>

                <strong>
                    <c:choose>
                        <c:when test="${not empty requisition.submitDate}">
                            <time class="broker-thai-date"
                                  data-date="${requisition.submitDate}">
                                <c:out value="${requisition.submitDate}"/>
                            </time>
                        </c:when>
                        <c:otherwise>
                            ยังไม่ได้ส่งใบเบิก
                        </c:otherwise>
                    </c:choose>
                </strong>
            </div>

        </div>
    </section>

    <!-- FARMER -->
    <section class="official-detail-card">

        <div class="official-section-heading with-icon">

            <div class="section-title-icon sky">
                <i class="fa-solid fa-user"></i>
            </div>

            <div>
                <h2>ข้อมูลเกษตรกรผู้ขอเบิก</h2>
                <p>ข้อมูลผู้ยื่นคำขอที่บันทึกอยู่ในระบบ</p>
            </div>

            <span class="readonly-label">
                <i class="fa-solid fa-user-check"></i>
                ผู้ยื่นคำขอ
            </span>
        </div>

        <div class="farmer-formal-layout">

            <div class="farmer-identity">

                <div class="farmer-official-avatar">
                    <c:choose>
                        <c:when test="${not empty farmer.profileImagePath}">
                            <img src="${pageContext.request.contextPath}/uploads/profile/${farmer.profileImagePath}"
                                 alt="รูปโปรไฟล์เกษตรกร">
                        </c:when>
                        <c:otherwise>
                            <i class="fa-solid fa-user"></i>
                        </c:otherwise>
                    </c:choose>
                </div>

                <div>
                    <span>ชื่อ - นามสกุล</span>

                    <strong>
                        <c:out value="${farmer.firstname}"/>
                        <c:out value="${farmer.lastname}"/>
                    </strong>

                    <small>
                        @<c:out value="${farmer.userName}"/>
                    </small>
                </div>

            </div>

            <div class="farmer-contact-data">

                <div class="official-data-item">
                    <span>เบอร์โทรศัพท์</span>
                    <strong>
                        <c:out value="${farmer.phoneNumber}" default="-"/>
                    </strong>
                </div>

                <div class="official-data-item address">
                    <span>ที่อยู่</span>
                    <strong>
                        <c:out value="${farmer.address}" default="-"/>
                    </strong>
                </div>

            </div>
        </div>
    </section>

    <!-- REQUISITION ITEMS -->
    <section class="official-detail-card">

        <div class="official-section-heading with-icon">

            <div class="section-title-icon orange">
                <i class="fa-solid fa-flask-vial"></i>
            </div>

            <div>
                <h2>รายการยาและสารเคมีที่ขอเบิก</h2>
                <p>รายการและจำนวนที่เกษตรกรยื่นขอเบิก</p>
            </div>

            <span class="item-count-label">
                ${requisition.details.size()} รายการ
            </span>

        </div>

        <div class="detail-table-wrapper">

            <table class="official-detail-table">
                <thead>
                    <tr>
                        <th class="col-no">ลำดับ</th>
                        <th>รายการ</th>
                        <th class="col-qty">จำนวน</th>
                        <th class="col-unit">หน่วย</th>
                        <th class="col-price">ราคาต่อหน่วย</th>
                        <th class="col-total">รวม</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach items="${requisition.details}"
                               var="detail"
                               varStatus="st">

                        <tr>
                            <td>
                                <span class="table-row-number">
                                    ${st.count}
                                </span>
                            </td>

                            <td class="item-name">
                                <c:out value="${detail.item.itemName}"/>
                            </td>

                            <td>
                                <fmt:formatNumber
                                        value="${detail.qty}"
                                        pattern="#,##0.##"/>
                            </td>

                            <td>
                                <c:out value="${detail.item.unit}"/>
                            </td>

                            <td>
                                ฿<fmt:formatNumber
                                        value="${detail.unitPrice}"
                                        pattern="#,##0.00"/>
                            </td>

                            <td class="money-cell">
                                ฿<fmt:formatNumber
                                        value="${detail.totalPrice}"
                                        pattern="#,##0.00"/>
                            </td>
                        </tr>

                    </c:forEach>
                </tbody>

                <tfoot>
                    <tr>
                        <td colspan="5">รวมทั้งหมด</td>
                        <td class="grand-total">
                            ฿<fmt:formatNumber
                                    value="${totalPrice}"
                                    pattern="#,##0.00"/>
                        </td>
                    </tr>
                </tfoot>

            </table>
        </div>

        <!-- REASON -->
        <div class="requisition-reason">

            <div class="reason-title">
                <div class="reason-icon">
                    <i class="fa-solid fa-clipboard-list"></i>
                </div>

                <div>
                    <strong>เหตุผลและความจำเป็นในการเบิก</strong>
                    <span>ข้อมูลประกอบคำขอจากเกษตรกร</span>
                </div>
            </div>

            <c:set var="requisitionReason" value=""/>

            <c:forEach items="${requisition.details}" var="detail">
                <c:if test="${empty requisitionReason and not empty detail.cause}">
                    <c:set var="requisitionReason"
                           value="${detail.cause}"/>
                </c:if>
            </c:forEach>

            <div class="reason-list">

                <c:choose>
                    <c:when test="${not empty requisitionReason}">
                        <div class="reason-item reason-single-item">
                            <p>
                                <c:out value="${requisitionReason}"/>
                            </p>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <div class="no-reason">
                            <i class="fa-solid fa-circle-info"></i>
                            ไม่ได้ระบุเหตุผลเพิ่มเติม
                        </div>
                    </c:otherwise>
                </c:choose>

            </div>
        </div>
    </section>

    <!-- FIELD IMAGES -->
    <section class="official-detail-card">

        <div class="official-section-heading with-icon">

            <div class="section-title-icon blue">
                <i class="fa-solid fa-images"></i>
            </div>

            <div>
                <h2>ภาพประกอบสภาพแปลง</h2>
                <p>ภาพถ่ายที่เกษตรกรแนบมาเพื่อประกอบการพิจารณา</p>
            </div>

            <span class="image-count-label">
                <c:choose>
                    <c:when test="${not empty requisitionImagePaths}">
                        ${requisitionImagePaths.size()} รูป
                    </c:when>
                    <c:otherwise>
                        0 รูป
                    </c:otherwise>
                </c:choose>
            </span>
        </div>

        <c:choose>

            <c:when test="${not empty requisitionImagePaths}">

                <div class="detail-image-grid">

                    <c:forEach items="${requisitionImagePaths}"
                               var="imagePath"
                               varStatus="imgSt">

                        <button type="button"
                                class="detail-image-card"
                                aria-label="ดูภาพประกอบที่ ${imgSt.count}"
                                onclick="openRequisitionGallery(${imgSt.index})">

                            <img src="${pageContext.request.contextPath}/uploads/requisition/${imagePath}"
                                 alt="ภาพประกอบสภาพแปลง ${imgSt.count}">

                            <span>
                                <i class="fa-solid fa-magnifying-glass-plus"></i>
                                ดูภาพ
                            </span>
                        </button>

                    </c:forEach>

                </div>
            </c:when>

            <c:otherwise>
                <div class="image-empty-detail">

                    <div class="image-empty-detail-icon">
                        <i class="fa-regular fa-images"></i>
                    </div>

                    <strong>ไม่มีภาพประกอบ</strong>

                    <p>ใบเบิกฉบับนี้ไม่ได้แนบภาพสภาพแปลง</p>
                </div>
            </c:otherwise>

        </c:choose>
    </section>

    <!-- BOTTOM ACTIONS -->
    <section class="official-detail-actions">

        <a href="${pageContext.request.contextPath}${backUrl}"
           class="action-button secondary">
            <i class="fa-solid fa-arrow-left"></i>
            ย้อนกลับ
        </a>

        <c:if test="${requisition.status eq 'SUBMITTED' and not historyView}">
            <button type="button"
                    class="action-button primary review-action"
                    data-bs-toggle="modal"
                    data-bs-target="#reviewModal">

                <i class="fa-solid fa-clipboard-check"></i>
                พิจารณาใบเบิก
            </button>
        </c:if>
    </section>

</main>

<!-- IMAGE VIEWER -->
<div id="requisitionImageViewer" class="image-viewer">

    <button type="button"
            class="viewer-close"
            onclick="closeRequisitionGallery()"
            title="ปิด">
        <i class="fa-solid fa-xmark"></i>
    </button>

    <button type="button"
            class="viewer-arrow left"
            onclick="prevRequisitionImage()"
            title="รูปก่อนหน้า">
        <i class="fa-solid fa-chevron-left"></i>
    </button>

    <div class="viewer-content">

        <img id="requisitionViewerImage"
             src=""
             alt="ภาพประกอบสภาพแปลง">

        <div id="requisitionImageCounter"
             class="image-counter">
            1 / 1
        </div>
    </div>

    <button type="button"
            class="viewer-arrow right"
            onclick="nextRequisitionImage()"
            title="รูปถัดไป">
        <i class="fa-solid fa-chevron-right"></i>
    </button>
</div>

<!-- REVIEW MODAL -->
<!-- ห้ามเปิดฟอร์มแก้ไขในโหมดประวัติ -->
<c:if test="${requisition.status eq 'SUBMITTED' and not historyView}">

    <div class="modal fade"
         id="reviewModal"
         tabindex="-1"
         aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content review-modal">

                <div class="modal-header review-header">

                    <div>
                        <span class="review-eyebrow">
                            REQUISITION REVIEW
                        </span>

                        <h2>
                            <i class="fa-solid fa-clipboard-check"></i>
                            พิจารณาใบเบิก
                        </h2>

                        <p>
                            REQ${requisition.requisitionId}
                            · ${farmer.firstname} ${farmer.lastname}
                        </p>
                    </div>

                    <button type="button"
                            class="btn-close"
                            data-bs-dismiss="modal"
                            aria-label="Close">
                    </button>
                </div>

                <form method="post"
                      action="${pageContext.request.contextPath}/broker/requisition/review"
                      id="reviewForm">

                    <input type="hidden"
                           name="requisitionId"
                           value="${requisition.requisitionId}">

                    <input type="hidden"
                           name="from"
                           value="${from}">

                    <div class="modal-body">

                        <!-- SUMMARY -->
                        <div class="modal-summary">

                            <div>
                                <span>เกษตรกร</span>
                                <strong>
                                    ${farmer.firstname} ${farmer.lastname}
                                </strong>
                            </div>

                            <div>
                                <span>รอบเพาะปลูก</span>
                                <strong>${cycle.cycleName}</strong>
                            </div>

                            <div>
                                <span>จำนวนรายการ</span>
                                <strong>
                                    ${requisition.details.size()} รายการ
                                </strong>
                            </div>

                            <div>
                                <span>ยอดรวม</span>
                                <strong class="modal-total">
                                    ฿<fmt:formatNumber
                                            value="${totalPrice}"
                                            pattern="#,##0.00"/>
                                </strong>
                            </div>
                        </div>

                        <!-- DECISION -->
                        <div class="decision-section">

                            <label class="decision-title">
                                ผลการพิจารณา <span>*</span>
                            </label>

                            <div class="decision-grid">

                                <label class="decision-option approve">

                                    <input type="radio"
                                           name="decision"
                                           value="APPROVED"
                                           required>

                                    <div class="decision-option-icon">
                                        <i class="fa-solid fa-circle-check"></i>
                                    </div>

                                    <div>
                                        <strong>อนุมัติ</strong>
                                        <p>
                                            อนุมัติการเบิกยาและสารเคมีรายการนี้
                                        </p>
                                    </div>
                                </label>

                                <label class="decision-option reject">

                                    <input type="radio"
                                           name="decision"
                                           value="REJECTED"
                                           required>

                                    <div class="decision-option-icon">
                                        <i class="fa-solid fa-circle-xmark"></i>
                                    </div>

                                    <div>
                                        <strong>ไม่อนุมัติ</strong>
                                        <p>
                                            ปฏิเสธคำขอและระบุเหตุผลให้เกษตรกร
                                        </p>
                                    </div>
                                </label>

                            </div>
                        </div>

                        <!-- REJECT REASON -->
                        <div class="requisition-reject-box"
                             id="requisitionRejectBox">

                            <div class="reject-box-heading">

                                <div class="reject-box-icon">
                                    <i class="fa-solid fa-circle-exclamation"></i>
                                </div>

                                <div>
                                    <h3>เหตุผลที่ไม่อนุมัติ</h3>
                                    <p>
                                        เหตุผลนี้จะแสดงให้เกษตรกรเห็นในหน้ารายละเอียดใบเบิก
                                    </p>
                                </div>
                            </div>

                            <div class="reject-field">

                                <label for="requisitionRejectReason">
                                    เหตุผล <span>*</span>
                                </label>

                                <div class="reject-select-wrapper">

                                    <i class="fa-solid fa-list-check"></i>

                                    <select id="requisitionRejectReason"
                                            class="reject-select"
                                            onchange="handleRequisitionRejectReason()">

                                        <option value="">
                                            -- เลือกเหตุผลที่ไม่อนุมัติ --
                                        </option>

                                        <option value="รายการที่ขอเบิกไม่เหมาะสมกับการใช้งาน">
                                            รายการที่ขอเบิกไม่เหมาะสมกับการใช้งาน
                                        </option>

                                        <option value="จำนวนที่ขอเบิกมากเกินความจำเป็น">
                                            จำนวนที่ขอเบิกมากเกินความจำเป็น
                                        </option>

                                        <option value="เหตุผลการเบิกไม่ชัดเจน">
                                            เหตุผลการเบิกไม่ชัดเจน
                                        </option>

                                        <option value="รายการที่ขอเบิกไม่ตรงกับปัญหาที่พบ">
                                            รายการที่ขอเบิกไม่ตรงกับปัญหาที่พบ
                                        </option>

                                        <option value="รายการดังกล่าวไม่มีในคลังหรือไม่พร้อมจัดสรร">
                                            รายการดังกล่าวไม่มีในคลังหรือไม่พร้อมจัดสรร
                                        </option>

                                        <option value="มีการเบิกรายการเดียวกันไปแล้ว">
                                            มีการเบิกรายการเดียวกันไปแล้ว
                                        </option>

                                        <option value="ใบเบิกมีข้อมูลไม่ครบถ้วน">
                                            ใบเบิกมีข้อมูลไม่ครบถ้วน
                                        </option>

                                        <option value="OTHER">
                                            อื่น ๆ
                                        </option>

                                    </select>
                                </div>
                            </div>

                            <div class="reject-field other-requisition-reason"
                                 id="otherRequisitionReasonBox">

                                <label for="otherRequisitionReason">
                                    ระบุเหตุผลอื่น <span>*</span>
                                </label>

                                <textarea id="otherRequisitionReason"
                                          class="reject-textarea"
                                          rows="4"
                                          maxlength="350"
                                          placeholder="กรุณาระบุเหตุผลที่ไม่อนุมัติ"></textarea>
                            </div>

                            <input type="hidden"
                                   name="brokerRemark"
                                   id="requisitionBrokerRemark">

                        </div>

                        <div class="review-warning">
                            <i class="fa-solid fa-circle-info"></i>

                            <span>
                                หลังจากยืนยันผลการพิจารณาแล้ว
                                จะไม่สามารถเปลี่ยนสถานะได้
                            </span>
                        </div>

                    </div>

                    <div class="modal-footer review-footer">

                        <button type="button"
                                class="modal-cancel"
                                data-bs-dismiss="modal">
                            ยกเลิก
                        </button>

                        <button type="submit"
                                class="modal-confirm"
                                id="confirmReviewButton"
                                disabled>
                            <i class="fa-solid fa-check"></i>
                            ยืนยันการพิจารณา
                        </button>

                    </div>
                </form>

            </div>
        </div>
    </div>
</c:if>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
/* IMAGE GALLERY */

const requisitionImages = [
    <c:forEach items="${requisitionImagePaths}"
               var="imagePath"
               varStatus="imgSt">
        "${pageContext.request.contextPath}/uploads/requisition/${imagePath}"${not imgSt.last ? ',' : ''}
    </c:forEach>
];

let requisitionImageIndex = 0;

function openRequisitionGallery(index) {
    if (requisitionImages.length === 0) return;

    requisitionImageIndex = index;
    showRequisitionImage();

    document.getElementById(
        "requisitionImageViewer"
    ).style.display = "flex";
}

function showRequisitionImage() {
    if (requisitionImages.length === 0) return;

    document.getElementById(
        "requisitionViewerImage"
    ).src = requisitionImages[requisitionImageIndex];

    document.getElementById(
        "requisitionImageCounter"
    ).textContent =
        (requisitionImageIndex + 1)
        + " / " + requisitionImages.length;
}

function closeRequisitionGallery() {
    const viewer = document.getElementById(
        "requisitionImageViewer"
    );

    viewer.style.display = "none";

    document.getElementById(
        "requisitionViewerImage"
    ).src = "";
}

function nextRequisitionImage() {
    if (requisitionImages.length === 0) return;

    requisitionImageIndex =
        (requisitionImageIndex + 1)
        % requisitionImages.length;

    showRequisitionImage();
}

function prevRequisitionImage() {
    if (requisitionImages.length === 0) return;

    requisitionImageIndex =
        (requisitionImageIndex - 1 + requisitionImages.length)
        % requisitionImages.length;

    showRequisitionImage();
}

/* REVIEW FORM */

document.addEventListener("DOMContentLoaded", function () {

    const decisionRadios =
        document.querySelectorAll(
            "input[name='decision']"
        );

    const confirmButton =
        document.getElementById(
            "confirmReviewButton"
        );

    const rejectBox =
        document.getElementById(
            "requisitionRejectBox"
        );

    decisionRadios.forEach(function (radio) {

        radio.addEventListener("change", function () {

            if (confirmButton) {
                confirmButton.disabled = false;
            }

            if (this.value === "APPROVED") {

                if (confirmButton) {
                    confirmButton.classList.remove("reject-mode");
                    confirmButton.innerHTML =
                        '<i class="fa-solid fa-check"></i> ยืนยันการอนุมัติ';
                }

                if (rejectBox) {
                    rejectBox.classList.remove("show");
                }

                clearRequisitionRejectForm();

            } else {

                if (confirmButton) {
                    confirmButton.classList.add("reject-mode");
                    confirmButton.innerHTML =
                        '<i class="fa-solid fa-xmark"></i> ยืนยันการไม่อนุมัติ';
                }

                if (rejectBox) {
                    rejectBox.classList.add("show");
                }
            }
        });
    });

    const reviewForm =
        document.getElementById("reviewForm");

    if (reviewForm) {

        reviewForm.addEventListener("submit", function (event) {

            const selected =
                document.querySelector(
                    "input[name='decision']:checked"
                );

            if (!selected) {
                event.preventDefault();
                alert("กรุณาเลือกผลการพิจารณา");
                return;
            }

            if (selected.value === "REJECTED") {

                if (!buildRequisitionBrokerRemark()) {
                    event.preventDefault();
                    return;
                }
            }

            if (selected.value === "APPROVED") {

                const remark =
                    document.getElementById(
                        "requisitionBrokerRemark"
                    );

                if (remark) remark.value = "";
            }

            const message =
                selected.value === "APPROVED"
                    ? "ยืนยันการอนุมัติใบเบิกนี้หรือไม่?"
                    : "ยืนยันการไม่อนุมัติใบเบิกนี้หรือไม่?";

            if (!confirm(message)) {
                event.preventDefault();
            }
        });
    }
});

function handleRequisitionRejectReason() {

    const select =
        document.getElementById(
            "requisitionRejectReason"
        );

    const otherBox =
        document.getElementById(
            "otherRequisitionReasonBox"
        );

    const otherInput =
        document.getElementById(
            "otherRequisitionReason"
        );

    if (!select || !otherBox) return;

    if (select.value === "OTHER") {

        otherBox.classList.add("show");

        if (otherInput) {
            otherInput.required = true;
            setTimeout(function () {
                otherInput.focus();
            }, 100);
        }

    } else {

        otherBox.classList.remove("show");

        if (otherInput) {
            otherInput.required = false;
            otherInput.value = "";
        }
    }
}

function buildRequisitionBrokerRemark() {

    const select =
        document.getElementById(
            "requisitionRejectReason"
        );

    const other =
        document.getElementById(
            "otherRequisitionReason"
        );

    const remark =
        document.getElementById(
            "requisitionBrokerRemark"
        );

    if (!select || !remark) return false;

    let reason = select.value;

    if (reason === "") {
        alert("กรุณาเลือกเหตุผลที่ไม่อนุมัติ");
        select.focus();
        return false;
    }

    if (reason === "OTHER") {

        const custom =
            other ? other.value.trim() : "";

        if (custom === "") {
            alert("กรุณาระบุเหตุผลอื่น");
            if (other) other.focus();
            return false;
        }

        reason = custom;
    }

    remark.value = reason;
    return true;
}

function clearRequisitionRejectForm() {

    const select =
        document.getElementById(
            "requisitionRejectReason"
        );

    const other =
        document.getElementById(
            "otherRequisitionReason"
        );

    const remark =
        document.getElementById(
            "requisitionBrokerRemark"
        );

    const otherBox =
        document.getElementById(
            "otherRequisitionReasonBox"
        );

    if (select) select.value = "";

    if (other) {
        other.value = "";
        other.required = false;
    }

    if (remark) remark.value = "";

    if (otherBox) {
        otherBox.classList.remove("show");
    }
}

/* KEYBOARD IMAGE VIEWER */

document.addEventListener("keydown", function (event) {

    const viewer =
        document.getElementById(
            "requisitionImageViewer"
        );

    if (!viewer || viewer.style.display !== "flex") {
        return;
    }

    if (event.key === "Escape") {
        closeRequisitionGallery();
    }

    if (event.key === "ArrowRight") {
        nextRequisitionImage();
    }

    if (event.key === "ArrowLeft") {
        prevRequisitionImage();
    }
});

/* THAI DATE */

document.querySelectorAll(".broker-thai-date").forEach(el => {

    const raw = (el.dataset.date || "").trim().slice(0, 10);

    if (!/^\d{4}-\d{2}-\d{2}$/.test(raw)) return;

    const [year, month, day] =
        raw.split("-").map(Number);

    const date =
        new Date(Date.UTC(year, month - 1, day));

    if (date.getUTCFullYear() !== year
            || date.getUTCMonth() !== month - 1
            || date.getUTCDate() !== day) {
        return;
    }

    const months = [
        "ม.ค.", "ก.พ.", "มี.ค.", "เม.ย.",
        "พ.ค.", "มิ.ย.", "ก.ค.", "ส.ค.",
        "ก.ย.", "ต.ค.", "พ.ย.", "ธ.ค."
    ];

    el.textContent =
        day + " " + months[month - 1] + " " + (year + 543);
});
</script>

</body>
</html>
