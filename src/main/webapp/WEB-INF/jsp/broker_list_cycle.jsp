<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>รอบการเพาะปลูกทั้งหมด - โบรกเกอร์</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_list_cycle.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_footer.css?v=1">
    <script defer src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>
</head>

<body>

<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="cycle"/>
</jsp:include>

<div class="page-container">

    <!-- Alert Notifications -->
    <c:if test="${param.deleteSuccess eq 'true'}">
        <div class="alert-banner success">
            <i class="fa-solid fa-circle-check"></i>
            <div>
                <strong>ลบรอบการเพาะปลูกเรียบร้อยแล้ว</strong>
                <span>ข้อมูลที่เกี่ยวข้องทั้งหมดถูกลบออกจากระบบเรียบร้อย</span>
            </div>
        </div>
    </c:if>

    <c:if test="${param.deleteError eq 'notFound'}">
        <div class="alert-banner error">
            <i class="fa-solid fa-circle-xmark"></i>
            <div>
                <strong>ไม่พบข้อมูลรอบการเพาะปลูก</strong>
                <span>รอบดังกล่าวอาจถูกลบไปแล้ว</span>
            </div>
        </div>
    </c:if>

    <c:if test="${param.deleteError eq 'failed'}">
        <div class="alert-banner error">
            <i class="fa-solid fa-circle-exclamation"></i>
            <div>
                <strong>เกิดข้อผิดพลาดในการลบ</strong>
                <span>ไม่สามารถลบข้อมูลรอบการเพาะปลูกได้ กรุณาลองใหม่อีกครั้ง</span>
            </div>
        </div>
    </c:if>

    <!-- Page Header -->
    <div class="header-section">
        <div class="header-title-box">
            <div class="main-icon">
                <i class="fa-solid fa-seedling"></i>
            </div>
            <div>
                <span class="header-subtitle">MANAGEMENT DASHBOARD</span>
                <h2>รอบการเพาะปลูกทั้งหมด</h2>
                <p>จัดการ ติดตามโควตา และตรวจสอบสถานะรอบเพาะปลูกในระบบ</p>
            </div>
        </div>

        <a href="${pageContext.request.contextPath}/broker/cycle/add" class="add-cycle-btn">
            <i class="fa-solid fa-circle-plus"></i> เพิ่มรอบเพาะปลูกใหม่
        </a>
    </div>

    <!-- Summary KPI Cards -->
    <div class="summary-grid">
        <div class="summary-card total">
            <div class="summary-icon"><i class="fa-solid fa-folder-tree"></i></div>
            <div class="summary-info">
                <span>รอบทั้งหมด</span>
                <h3>${totalCycle} <small>รอบ</small></h3>
            </div>
        </div>

        <div class="summary-card open">
            <div class="summary-icon"><i class="fa-solid fa-door-open"></i></div>
            <div class="summary-info">
                <span>เปิดรับลงทะเบียน</span>
                <h3>${openCount} <small>รอบ</small></h3>
            </div>
        </div>

        <div class="summary-card progress-card">
            <!-- เปลี่ยนไอคอนสถานะกำลังดำเนินการ -->
            <div class="summary-icon"><i class="fa-solid fa-tractor"></i></div>
            <div class="summary-info">
                <span>กำลังดำเนินการ</span>
                <h3>${progressCount} <small>รอบ</small></h3>
            </div>
        </div>

        <div class="summary-card closed">
            <div class="summary-icon"><i class="fa-solid fa-circle-check"></i></div>
            <div class="summary-info">
                <span>เสร็จสิ้น / ปิดรอบ</span>
                <h3>${closeCount} <small>รอบ</small></h3>
            </div>
        </div>
    </div>

    <!-- Filter & Sort Bar -->
    <div class="filter-bar">
        <div class="sort-group">
            <span class="sort-label"><i class="fa-solid fa-arrow-down-short-wide me-1"></i> เรียงตาม:</span>
            <a href="${pageContext.request.contextPath}/broker/cycles?sort=name"
               class="sort-pill ${sort == 'name' ? 'active' : ''}">
                <i class="fa-solid fa-font me-1"></i> ชื่อรอบ
            </a>
            <a href="${pageContext.request.contextPath}/broker/cycles?sort=status"
               class="sort-pill ${sort == 'status' ? 'active' : ''}">
                <i class="fa-solid fa-tag me-1"></i> สถานะ
            </a>
            <a href="${pageContext.request.contextPath}/broker/cycles?sort=date"
               class="sort-pill ${sort == 'date' || empty sort ? 'active' : ''}">
                <i class="fa-solid fa-calendar me-1"></i> วันที่สร้าง
            </a>
        </div>
    </div>

    <!-- Main Table Card -->
    <div class="table-container-card">
        <table class="cycle-table">
            <thead>
                <tr>
                    <th style="width: 32%;">ชื่อรอบเพาะปลูก</th>
                    <th style="width: 20%;">สถานะรอบ</th>
                    <th style="width: 26%;">จำนวนเกษตรกร</th>
                    <th style="width: 22%;" class="text-end">การจัดการ</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${not empty cycles}">
                        <c:forEach items="${cycles}" var="cycle">
                            <tr>
                                <!-- Cycle Name & Code -->
                                <td>
                                    <div class="cycle-title-cell">
                                        <div class="cycle-icon-cell">
                                            <i class="fa-solid fa-leaf"></i>
                                        </div>
                                        <div class="cycle-name-text">
                                            <strong>${cycle.cycleName}</strong>
                                            <span>รหัส: CC${cycle.cyleId}</span>
                                        </div>
                                    </div>
                                </td>

                                <!-- Status Badge -->
                                <td>
                                    <c:choose>
                                        <c:when test="${cycle.status eq 'open' || cycle.status eq 'OPEN'}">
                                            <span class="status-badge open">
                                                <i class="fa-solid fa-circle"></i> เปิดรับลงทะเบียน
                                            </span>
                                        </c:when>
                                        <c:when test="${cycle.status eq 'progress' || cycle.status eq 'PROGRESS'}">
                                            <!-- ปรับเปลี่ยนไอคอนในแถวตาราง -->
                                            <span class="status-badge progress">
                                                <i class="fa-solid fa-tractor"></i> กำลังดำเนินการ
                                            </span>
                                        </c:when>
                                        <c:when test="${cycle.status eq 'cancel' || cycle.status eq 'CANCEL'}">
                                            <span class="status-badge cancel">
                                                <i class="fa-solid fa-ban"></i> ยกเลิก
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge close">
                                                <i class="fa-solid fa-lock"></i> เสร็จสิ้น
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <!-- Capacity Progress Bar -->
                                <td>
                                    <div class="capacity-cell">
                                        <div class="capacity-count">
                                            <b>${registeredCount[cycle.cyleId]}</b>
                                            <span>/ ${cycle.maxpeople} คน</span>
                                        </div>
                                        <div class="progress-bar-wrap">
                                            <div class="progress-bar-fill" style="width: ${percentMap[cycle.cyleId]}%;"></div>
                                        </div>
                                    </div>
                                </td>

                                <!-- Action Buttons -->
                                <td class="text-end">
                                    <div class="action-btn-group">
                                        <a href="${pageContext.request.contextPath}/broker/cycle/detail/${cycle.cyleId}"
                                           class="btn-action-view" title="ดูรายละเอียด">
                                            <i class="fa-solid fa-eye"></i> <span>ดูรายละเอียด</span>
                                        </a>
                                        <button type="button" class="btn-action-delete"
                                                onclick="openDeleteModal(${cycle.cyleId}, '${cycle.cycleName}')"
                                                title="ลบรอบนี้">
                                            <i class="fa-solid fa-trash-can"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="4" class="text-center py-5 text-muted">
                                <i class="fa-regular fa-folder-open fs-2 d-block mb-2"></i>
                                ยังไม่มีข้อมูลรอบการเพาะปลูก
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>

</div>

<!-- Delete Confirmation Modal -->
<div class="delete-modal-overlay" id="deleteCycleModal">
    <div class="delete-modal">
        <button type="button" class="delete-modal-close" onclick="closeDeleteModal()">
            <i class="fa-solid fa-xmark"></i>
        </button>

        <div class="delete-modal-icon">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>

        <h3>ลบรอบการเพาะปลูก</h3>

        <p class="delete-description">
            คุณแน่ใจหรือไม่ว่าต้องการลบรอบ <strong id="deleteCycleName"></strong>?
        </p>

        <div class="delete-warning">
            <i class="fa-solid fa-circle-exclamation"></i>
            <div>
                <b>ข้อมูลที่เกี่ยวข้องกับรอบนี้จะถูกลบทั้งหมด</b>
                <span>การลงทะเบียน, เอกสารใบเบิก, ข้อมูลรับซื้อ และประวัติรายงานแปลงจะถูกลบถาวร</span>
            </div>
        </div>

        <div class="delete-modal-actions">
            <button type="button" class="cancel-delete-btn" onclick="closeDeleteModal()">
                ยกเลิก
            </button>

            <form id="deleteCycleForm" method="post">
                <button type="submit" class="confirm-delete-btn">
                    <i class="fa-solid fa-trash-can me-1"></i> ยืนยันการลบ
                </button>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
function openDeleteModal(cycleId, cycleName) {
    const modal = document.getElementById("deleteCycleModal");
    const name = document.getElementById("deleteCycleName");
    const form = document.getElementById("deleteCycleForm");

    if (!modal || !form) return;

    if (name) {
        name.textContent = '"' + cycleName + '"';
    }

    form.action = "${pageContext.request.contextPath}/broker/cycle/delete/" + cycleId;

    modal.classList.add("show");
    document.body.classList.add("modal-open-custom");
}

function closeDeleteModal() {
    const modal = document.getElementById("deleteCycleModal");
    if (modal) {
        modal.classList.remove("show");
    }
    document.body.classList.remove("modal-open-custom");
}

document.addEventListener("DOMContentLoaded", function() {
    const modal = document.getElementById("deleteCycleModal");
    if (modal) {
        modal.addEventListener("click", function(event) {
            if (event.target === this) {
                closeDeleteModal();
            }
        });
    }

    document.addEventListener("keydown", function(event) {
        if (event.key === "Escape") {
            closeDeleteModal();
        }
    });
});
</script>

</body>
</html>