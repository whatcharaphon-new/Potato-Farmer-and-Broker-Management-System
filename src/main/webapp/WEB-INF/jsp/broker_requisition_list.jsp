<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>รายการใบเบิกของเกษตรกร - Potato Smart Farm</title>

    <!-- Google Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">

    <!-- Bootstrap & Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <!-- Stylesheets -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_requisition.css">
    <script defer src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>
</head>

<body class="broker-req-list-page">

<!-- Navbar -->
<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="requisition"/>
</jsp:include>

<main class="page-container">

    <!-- Page Header -->
    <header class="page-header">
        <div class="header-left">
            <div class="header-icon-box">
                <i class="fa-solid fa-file-signature"></i>
            </div>
            <div>
                <span class="sub-badge">REQUISITION MANAGEMENT</span>
                <h1>รายการใบเบิกของเกษตรกร</h1>
                <p>ตรวจสอบ ติดตามสถานะ และพิจารณาอนุมัติใบเบิกปัจจัยการผลิต ปุ๋ย และสารเคมี</p>
            </div>
        </div>
    </header>

    <!-- Notification Alerts -->
    <c:if test="${success eq 'approved'}">
        <div class="custom-alert-banner success">
            <i class="fa-solid fa-circle-check"></i>
            <div>
                <strong>อนุมัติใบเบิกเรียบร้อยแล้ว</strong>
                <span>ระบบได้ปรับปรุงสถานะและตัดยอดปัจจัยการผลิตเรียบร้อย</span>
            </div>
        </div>
    </c:if>

    <c:if test="${success eq 'rejected'}">
        <div class="custom-alert-banner error">
            <i class="fa-solid fa-circle-xmark"></i>
            <div>
                <strong>ปฏิเสธใบเบิกเรียบร้อยแล้ว</strong>
                <span>ระบบบันทึกสถานะไม่อนุมัติคำขอเบิกรายการนี้เรียบร้อย</span>
            </div>
        </div>
    </c:if>

    <!-- Filter & Search Card -->
    <section class="filter-card">
        <div class="filter-card-head">
            <div class="filter-title-group">
                <div class="filter-icon">
                    <i class="fa-solid fa-filter"></i>
                </div>
                <div>
                    <h4>ค้นหาและคัดกรองใบเบิก</h4>
                    <p>กรองแสดงใบเบิกตามรอบเพาะปลูกและสถานะการพิจารณา</p>
                </div>
            </div>

            <div class="result-badge">
                พบทั้งหมด <b>${total}</b> รายการ
            </div>
        </div>

        <form method="get"
              action="${pageContext.request.contextPath}/broker/requisitions"
              class="filter-form-grid">

            <div class="form-field-item">
                <label for="cycleId">รอบการเพาะปลูก</label>
                <div class="select-wrap">
                    <i class="fa-solid fa-seedling select-icon text-success"></i>
                    <select id="cycleId" name="cycleId" class="custom-select">
                        <option value="">-- แสดงทุกรอบเพาะปลูก --</option>
                        <c:forEach items="${cycles}" var="cycle">
                            <option value="${cycle.cyleId}"
                                <c:if test="${selectedCycleId eq cycle.cyleId}">selected</c:if>>
                                ${cycle.cycleName}
                            </option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <div class="form-field-item">
                <label for="status">สถานะใบเบิก</label>
                <div class="select-wrap">
                    <i class="fa-solid fa-tag select-icon"></i>
                    <select id="status" name="status" class="custom-select">
                        <option value="">-- แสดงทุกสถานะ --</option>
                        <option value="SUBMITTED" <c:if test="${selectedStatus eq 'SUBMITTED'}">selected</c:if>>
                            รอพิจารณา (Submitted)
                        </option>
                        <option value="APPROVED" <c:if test="${selectedStatus eq 'APPROVED'}">selected</c:if>>
                            อนุมัติแล้ว (Approved)
                        </option>
                        <option value="REJECTED" <c:if test="${selectedStatus eq 'REJECTED'}">selected</c:if>>
                            ไม่อนุมัติ (Rejected)
                        </option>
                    </select>
                </div>
            </div>

            <div class="form-action-buttons">
                <button type="submit" class="btn-filter-submit">
                    <i class="fa-solid fa-magnifying-glass"></i> แสดงผล
                </button>
                <a href="${pageContext.request.contextPath}/broker/requisitions" class="btn-filter-clear">
                    ล้างตัวกรอง
                </a>
            </div>
        </form>
    </section>

    <!-- Requisition List Table -->
    <section class="table-container-card">
        <div class="table-wrapper">
            <table class="requisition-table">
                <thead>
                    <tr>
                        <th style="width: 14%;">เลขที่ใบเบิก</th>
                        <th style="width: 20%;">เกษตรกรผู้เบิก</th>
                        <th style="width: 20%;">รอบเพาะปลูก</th>
                        <th style="width: 13%;">วันที่ยื่นเรื่อง</th>
                        <th style="width: 10%;" class="text-center">จำนวน</th>
                        <th style="width: 11%;" class="text-end">ยอดรวม</th>
                        <th style="width: 12%;" class="text-center">สถานะ</th>
                        <th style="width: 10%;" class="text-end">การจัดการ</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty requisitions}">
                            <c:forEach items="${requisitions}" var="req">
                                <tr>
                                    <!-- Requisition Code -->
                                    <td>
                                        <div class="code-badge-cell">
                                            <div class="code-icon">
                                                <i class="fa-solid fa-file-lines"></i>
                                            </div>
                                            <strong>REQ${req.requisitionId}</strong>
                                        </div>
                                    </td>

                                    <!-- Farmer Name & Phone -->
                                    <td>
                                        <div class="farmer-meta-cell">
                                            <strong class="farmer-name">${req.farmerName}</strong>
                                            <small><i class="fa-solid fa-phone me-1 text-success"></i>${req.phoneNumber}</small>
                                        </div>
                                    </td>

                                    <!-- Cycle Name -->
                                    <td>
                                        <span class="cycle-text">${req.cycleName}</span>
                                    </td>

                                    <!-- Submit Date -->
                                    <td>
                                        <span class="date-text">${req.submitDate}</span>
                                    </td>

                                    <!-- Item Count -->
                                    <td class="text-center">
                                        <span class="item-count-pill">${req.detailCount} รายการ</span>
                                    </td>

                                    <!-- Total Amount -->
                                    <td class="text-end">
                                        <strong class="money-text">
                                            ฿<fmt:formatNumber value="${req.totalPrice}" pattern="#,##0.00"/>
                                        </strong>
                                    </td>

                                    <!-- Status -->
                                    <td class="text-center">
                                        <c:choose>
                                            <c:when test="${req.status eq 'SUBMITTED'}">
                                                <span class="status-badge submitted">
                                                    <i class="fa-solid fa-clock"></i> รอพิจารณา
                                                </span>
                                            </c:when>
                                            <c:when test="${req.status eq 'APPROVED'}">
                                                <span class="status-badge approved">
                                                    <i class="fa-solid fa-circle-check"></i> อนุมัติแล้ว
                                                </span>
                                            </c:when>
                                            <c:when test="${req.status eq 'REJECTED'}">
                                                <span class="status-badge rejected">
                                                    <i class="fa-solid fa-circle-xmark"></i> ไม่อนุมัติ
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="status-badge draft">${req.status}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <!-- Action Button -->
                                    <td class="text-end">
                                        <a href="${pageContext.request.contextPath}/broker/requisition/${req.requisitionId}"
                                           class="btn-table-action"
                                           title="ตรวจสอบและพิจารณาใบเบิก">
                                            <i class="fa-regular fa-eye"></i>
                                            <span>ตรวจสอบ</span>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>

                        <c:otherwise>
                            <tr>
                                <td colspan="8" class="empty-table-cell">
                                    <div class="empty-state-content">
                                        <i class="fa-solid fa-file-circle-xmark"></i>
                                        <h3>ไม่พบข้อมูลใบเบิก</h3>
                                        <p>ยังไม่มีรายการใบเบิกที่ตรงกับเงื่อนไขการค้นหาหรือรอบที่เลือก</p>
                                    </div>
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </section>

</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>