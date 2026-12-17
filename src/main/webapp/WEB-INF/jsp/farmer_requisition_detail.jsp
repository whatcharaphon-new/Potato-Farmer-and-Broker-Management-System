<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core"%>

<%@ taglib prefix="fmt"
           uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>รายละเอียดใบเบิกยาและสารเคมี</title>

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/farmer_navbar.css?v=2">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/farmer_requisition_detail.css?v=3">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/farmer_footer.css?v=1">

    <script defer
            src="${pageContext.request.contextPath}/js/farmer_navbar.js?v=2"></script>
</head>

<body class="official-requisition-detail-page">

<jsp:include page="/WEB-INF/jsp/fragments/farmer_navbar.jsp">
    <jsp:param name="activePage"
               value="registered-cycle"/>
</jsp:include>

<main class="official-detail-page">

    <!-- =====================================================
         HEADER
    ====================================================== -->
    <header class="official-detail-header">

        <div class="official-detail-header-left">

            <a href="${pageContext.request.contextPath}${backUrl}"
               class="official-back"
               title="ย้อนกลับ">

                <i class="fa-solid fa-arrow-left"></i>

            </a>

            <div class="official-title">

                <div class="official-title-mark">
                    <i class="fa-solid fa-file-lines"></i>
                </div>

                <div>
                    <span class="document-type">
                        FARM INPUT REQUISITION SYSTEM
                    </span>

                    <h1>
                        รายละเอียดใบเบิกยาและสารเคมี
                    </h1>

                    <p>
                        เอกสารคำขอเบิกปัจจัยการผลิตเพิ่มเติมสำหรับรอบเพาะปลูก
                    </p>
                </div>

            </div>

        </div>

        <div class="document-meta-box">

            <div class="document-meta-item">
                <span>เลขที่ใบเบิก</span>
                <strong>REQ${requisition.requisitionId}</strong>
            </div>

            <div class="document-meta-item status-box
                        ${requisition.status eq 'DRAFT' ? 'draft' :
                          requisition.status eq 'SUBMITTED' ? 'submitted' :
                          requisition.status eq 'APPROVED' ? 'approved' :
                          requisition.status eq 'REJECTED' ? 'rejected' : ''}">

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
                            ${requisition.status}
                        </c:otherwise>
                    </c:choose>
                </strong>

            </div>

        </div>

    </header>


    <!-- =====================================================
         SUCCESS
    ====================================================== -->
    <c:if test="${not empty success}">
        <div class="official-alert success">
            <i class="fa-solid fa-circle-check"></i>
            <div>
                <strong>ดำเนินการเรียบร้อยแล้ว</strong>
                <p><c:out value="${success}"/></p>
            </div>
        </div>
    </c:if>


    <!-- =====================================================
         BROKER RESULT
    ====================================================== -->
    <c:if test="${requisition.status eq 'REJECTED'}">

        <section class="decision-card rejected">

            <div class="decision-icon">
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
                            โบรกเกอร์ไม่ได้ระบุเหตุผลเพิ่มเติม
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>

        </section>

    </c:if>

    <c:if test="${requisition.status eq 'APPROVED' and not empty requisition.brokerRemark}">

        <section class="decision-card approved">

            <div class="decision-icon">
                <i class="fa-solid fa-circle-check"></i>
            </div>

            <div>
                <span class="decision-label">
                    หมายเหตุจากโบรกเกอร์
                </span>

                <h2>ใบเบิกได้รับการอนุมัติแล้ว</h2>

                <p>
                    <c:out value="${requisition.brokerRemark}"/>
                </p>
            </div>

        </section>

    </c:if>


    <!-- =====================================================
         SECTION 1 : CYCLE
    ====================================================== -->
   <section class="official-detail-card">

    <div class="official-section-heading">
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

        <!-- ชื่อรอบเพาะปลูก -->
        <div class="official-data-item emphasis">
            <span>ชื่อรอบเพาะปลูก</span>
            <strong>
                <c:out value="${requisition.cycle.cycle.cycleName}" />
            </strong>
        </div>

        <!-- สถานะรอบ -->
        <div class="official-data-item">
            <span>สถานะรอบ</span>

            <strong class="status-progress">
                <c:choose>
                    <c:when test="${requisition.cycle.cycle.status eq 'PROGRESS'}">
                        กำลังดำเนินการ
                    </c:when>

                    <c:when test="${requisition.cycle.cycle.status eq 'CLOSE'}">
                        สิ้นสุดแล้ว
                    </c:when>

                    <c:when test="${not empty requisition.cycle.cycle.status}">
                        <c:out value="${requisition.cycle.cycle.status}" />
                    </c:when>

                    <c:otherwise>
                        ไม่ระบุสถานะ
                    </c:otherwise>
                </c:choose>
            </strong>
        </div>

	<div class="official-data-item">
	    <span>
	        <i class="fa-regular fa-calendar-days"></i>
	        วันที่ส่งใบเบิก
	    </span>
	
	    <strong>
	        <c:choose>
	            <c:when test="${not empty requisition.submitDate}">
	                <c:out value="${requisition.submitDate}" />
	            </c:when>
	            <c:otherwise>
	                ยังไม่ได้ส่งใบเบิก
	            </c:otherwise>
	        </c:choose>
	    </strong>
	</div>

    </div>

</section>	


    <!-- =====================================================
         SECTION 2 : FARMER
    ====================================================== -->
    <section class="official-detail-card">

        <div class="official-section-heading">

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
                        <c:choose>
                            <c:when test="${not empty farmer}">
                                ${farmer.firstname} ${farmer.lastname}
                            </c:when>
                            <c:otherwise>
                                -
                            </c:otherwise>
                        </c:choose>
                    </strong>

                    <small>
                        <c:if test="${not empty farmer.userName}">
                            @${farmer.userName}
                        </c:if>
                    </small>
                </div>

            </div>

            <div class="farmer-contact-data">

                <div class="official-data-item">
                    <span>เบอร์โทรศัพท์</span>
                    <strong>
                        <c:choose>
                            <c:when test="${not empty farmer.phoneNumber}">
                                ${farmer.phoneNumber}
                            </c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </strong>
                </div>

                <div class="official-data-item address">
                    <span>ที่อยู่</span>
                    <strong>
                        <c:choose>
                            <c:when test="${not empty farmer.address}">
                                ${farmer.address}
                            </c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </strong>
                </div>

            </div>

        </div>

    </section>


    <!-- =====================================================
         SECTION 3 : ITEMS
    ====================================================== -->
    <section class="official-detail-card">

        <div class="official-section-heading">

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
                                ${detail.item.itemName}
                            </td>

                            <td>
                                <fmt:formatNumber
                                    value="${detail.qty}"
                                    pattern="#,##0.##"/>
                            </td>

                            <td>
                                ${detail.item.unit}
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


<div class="requisition-reason">

    <div class="reason-title">

        <div class="reason-icon">
            <i class="fa-solid fa-clipboard-list"></i>
        </div>

        <div>

            <strong>
                เหตุผลและความจำเป็นในการเบิก
            </strong>

            <span>
                ข้อมูลประกอบคำขอจากเกษตรกร
            </span>

        </div>

    </div>


<div class="reason-list">
    <c:set var="requisitionReason" value="" />

    <c:forEach items="${requisition.details}" var="detail">

        <c:if test="${empty requisitionReason and not empty detail.cause}">
            <c:set var="requisitionReason" value="${detail.cause}" />
        </c:if>

    </c:forEach>


    <c:choose>

        <%-- มีเหตุผล --%>
        <c:when test="${not empty requisitionReason}">

            <div class="reason-item">
                <div>
                    <p>
                        <c:out value="${requisitionReason}"/>
                    </p>
                </div>
            </div>

        </c:when>

        <%-- ไม่มีเหตุผล --%>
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


    <!-- =====================================================
         SECTION 4 : FIELD IMAGES
         Controller ส่ง requisitionImagePaths เป็น List<String>
    ====================================================== -->
    <section class="official-detail-card">

        <div class="official-section-heading">

            <div>
                <h2>ภาพประกอบสภาพแปลง</h2>
                <p>ภาพถ่ายที่แนบมากับใบเบิกเพื่อประกอบการพิจารณา</p>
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

                    <p>
                        ใบเบิกฉบับนี้ไม่ได้แนบภาพสภาพแปลง
                    </p>

                </div>

            </c:otherwise>

        </c:choose>

    </section>


    <!-- =====================================================
         ACTIONS
    ====================================================== -->
    <section class="official-detail-actions">

        <a href="${pageContext.request.contextPath}${backUrl}"
           class="action-button secondary">

            <i class="fa-solid fa-arrow-left"></i>
            ย้อนกลับ

        </a>

        <c:if test="${requisition.status eq 'DRAFT' and not fromHistory}">

            <div class="action-group">

                <form method="post"
                      action="${pageContext.request.contextPath}/farmer/requisition/delete/${requisition.requisitionId}"
                      onsubmit="return confirm('ยืนยันการลบแบบร่างใบเบิกนี้หรือไม่?');">

                    <button type="submit"
                            class="action-button danger">

                        <i class="fa-solid fa-trash-can"></i>
                        ลบแบบร่าง

                    </button>

                </form>

                <a href="${pageContext.request.contextPath}/farmer/requisition/edit/${requisition.requisitionId}"
                   class="action-button edit">

                    <i class="fa-solid fa-pen"></i>
                    แก้ไข

                </a>

                <form method="post"
                      id="requisitionDetailSubmitForm"
                      action="${pageContext.request.contextPath}/farmer/requisition/submit/${requisition.requisitionId}">

                    <button type="submit"
                            class="action-button primary">

                        <i class="fa-solid fa-paper-plane"></i>
                        ส่งให้โบรกเกอร์

                    </button>

                </form>

            </div>

        </c:if>

    </section>

</main>


<jsp:include page="/WEB-INF/jsp/fragments/farmer_footer.jsp"/>



<!-- POPUP ยืนยันการส่งใบเบิก: แสดงเฉพาะแบบร่างก่อนส่งไปยังโบรกเกอร์ -->
<c:if test="${requisition.status eq 'DRAFT' and not fromHistory}">
<dialog id="requisitionDetailSubmitDialog" class="req-confirm-dialog-native"
        aria-labelledby="reqDetailConfirmTitle" aria-describedby="reqDetailConfirmDescription">
    <div class="req-confirm-content">
        <div class="req-confirm-heading">
            <div class="req-confirm-icon" aria-hidden="true"><i class="fa-solid fa-paper-plane"></i></div>
            <div class="req-confirm-heading-text">
                <span class="req-confirm-eyebrow">CONFIRM REQUISITION</span>
                <h2 id="reqDetailConfirmTitle">ยืนยันการส่งใบเบิก</h2>
                <p id="reqDetailConfirmDescription">ตรวจสอบข้อมูลก่อนส่งให้โบรกเกอร์พิจารณา</p>
            </div>
            <button type="button" class="req-confirm-close" data-req-confirm-close
                    aria-label="ปิดหน้าต่างยืนยัน"><i class="fa-solid fa-xmark"></i></button>
        </div>
        <div class="req-confirm-body">
            <div class="req-confirm-summary">
                <span class="req-confirm-summary-label">ใบเบิกที่กำลังจะส่ง</span>
                <strong>REQ<c:out value="${requisition.requisitionId}"/></strong>
                <span class="req-confirm-summary-items"><c:out value="${requisition.details.size()}"/> รายการปัจจัยการผลิต</span>
            </div>
            <div class="req-confirm-info">
                <i class="fa-solid fa-circle-info" aria-hidden="true"></i>
                <div>
                    <strong>โปรดตรวจสอบรายการให้ครบถ้วน</strong>
                    <p>หลังส่งใบเบิกแล้ว ระบบจะส่งให้โบรกเกอร์พิจารณา และไม่สามารถแก้ไขหรือลบแบบร่างนี้ได้</p>
                </div>
            </div>
            <div class="req-confirm-quota-note">
                <i class="fa-solid fa-triangle-exclamation" aria-hidden="true"></i>
                <span>การส่งใบเบิกจะใช้สิทธิ์ประจำเดือนทันที หากไม่อนุมัติจะไม่ได้สิทธิ์คืน</span>
            </div>
        </div>
        <div class="req-confirm-actions">
            <button type="button" class="req-confirm-cancel" data-req-confirm-close>ยกเลิก</button>
            <button type="button" class="req-confirm-send" id="reqDetailConfirmSubmitButton">
                <i class="fa-solid fa-paper-plane"></i> ยืนยันส่งใบเบิก
            </button>
        </div>
    </div>
</dialog>
</c:if>

<script>
/* ยืนยันเฉพาะการส่งใบเบิก (คง endpoint, method และฟอร์มเดิม) */
document.addEventListener("DOMContentLoaded", function () {
    const form = document.getElementById("requisitionDetailSubmitForm");
    const dialog = document.getElementById("requisitionDetailSubmitDialog");
    const confirmButton = document.getElementById("reqDetailConfirmSubmitButton");
    if (!form) return;
    let sending = false;

    form.addEventListener("submit", function (event) {
        if (sending) {
            event.preventDefault();
            return;
        }
        if (!dialog || typeof dialog.showModal !== "function") {
            if (!window.confirm("ยืนยันส่งใบเบิกนี้ให้โบรกเกอร์พิจารณาหรือไม่?")) {
                event.preventDefault();
            } else {
                sending = true;
            }
            return;
        }
        event.preventDefault();
        if (!dialog.open) dialog.showModal();
    });

    if (dialog) {
        dialog.querySelectorAll("[data-req-confirm-close]").forEach(function (button) {
            button.addEventListener("click", function () {
                if (!sending) dialog.close();
            });
        });
        dialog.addEventListener("click", function (event) {
            if (event.target === dialog && !sending) dialog.close();
        });
    }

    if (confirmButton) {
        confirmButton.addEventListener("click", function () {
            if (sending) return;
            sending = true;
            confirmButton.disabled = true;
            confirmButton.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> กำลังส่งใบเบิก...';
            // เรียก submit โดยตรงเพื่อไม่เปิด popup ซ้ำ และใช้ action เดิมเท่านั้น
            HTMLFormElement.prototype.submit.call(form);
        });
    }
});
</script>

<!-- =====================================================
     IMAGE VIEWER
====================================================== -->
<div id="requisitionImageViewer"
     class="image-viewer">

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


<script>
const requisitionImages = [
    <c:forEach items="${requisitionImagePaths}"
               var="imagePath"
               varStatus="imgSt">
        "${pageContext.request.contextPath}/uploads/requisition/${imagePath}"${not imgSt.last ? ',' : ''}
    </c:forEach>
];

let requisitionImageIndex = 0;


function openRequisitionGallery(index) {

    if (requisitionImages.length === 0) {
        return;
    }

    requisitionImageIndex = index;

    showRequisitionImage();

    document
        .getElementById("requisitionImageViewer")
        .style.display = "flex";
}


function showRequisitionImage() {

    if (requisitionImages.length === 0) {
        return;
    }

    document
        .getElementById("requisitionViewerImage")
        .src = requisitionImages[requisitionImageIndex];

    document
        .getElementById("requisitionImageCounter")
        .textContent =
            (requisitionImageIndex + 1)
            + " / "
            + requisitionImages.length;
}


function closeRequisitionGallery() {

    const viewer =
        document.getElementById("requisitionImageViewer");

    viewer.style.display = "none";

    document
        .getElementById("requisitionViewerImage")
        .src = "";
}


function nextRequisitionImage() {

    if (requisitionImages.length === 0) {
        return;
    }

    requisitionImageIndex =
        (requisitionImageIndex + 1)
        % requisitionImages.length;

    showRequisitionImage();
}


function prevRequisitionImage() {

    if (requisitionImages.length === 0) {
        return;
    }

    requisitionImageIndex =
        (
            requisitionImageIndex
            - 1
            + requisitionImages.length
        )
        % requisitionImages.length;

    showRequisitionImage();
}


document.addEventListener(
    "keydown",
    function(event) {

        const viewer =
            document.getElementById("requisitionImageViewer");

        if (
            !viewer
            ||
            viewer.style.display !== "flex"
        ) {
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
    }
);
</script>

</body>
</html>
