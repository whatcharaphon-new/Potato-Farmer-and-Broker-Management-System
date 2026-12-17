<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>เกษตรกรที่ลงทะเบียน - Potato Smart Farm</title>

    <!-- Google Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    
    <!-- CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_registered_farmer.css">
    <script defer src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>
</head>

<body class="broker-farmer-list-page">

<!-- Navbar -->
<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="cycle"/>
</jsp:include>

<!-- Page Container -->
<div class="page-container">

    <!-- Page Header -->
    <div class="page-header">
        <div class="header-left">
            <a href="${pageContext.request.contextPath}/broker/cycle/detail/${cycle.cyleId}" class="back-btn" title="กลับไปหน้ารายละเอียดรอบ">
                <i class="fa-solid fa-arrow-left"></i>
            </a>
            <div class="header-icon-box">
                <i class="fa-solid fa-users"></i>
            </div>
            <div>
                <div class="d-flex align-items-center gap-2 flex-wrap">
                    <span class="sub-badge">APPLICANT FARMERS</span>
                    <span class="cycle-id-pill">
                        <i class="fa-solid fa-tag me-1"></i>${cycle.cycleName}
                    </span>
                </div>
                <h2>เกษตรกรที่ลงทะเบียน</h2>
                <p>รายชื่อเกษตรกรที่ยื่นคำขอเข้าร่วมรอบเพาะปลูกนี้ เพื่อรอการตรวจสอบและอนุมัติ</p>
            </div>
        </div>
    </div>

    <!-- Search & Filter Card -->
    <div class="filter-card">
        <div class="filter-card-head">
            <div class="d-flex align-items-center gap-2">
                <div class="filter-icon"><i class="fa-solid fa-magnifying-glass"></i></div>
                <h4 class="mb-0">ค้นหาและคัดกรองเกษตรกร</h4>
            </div>
            <span class="result-badge">
                พบ <b id="matchCount">${total}</b> / ทั้งหมด <b>${total}</b> ราย
            </span>
        </div>

        <div class="search-input-wrap">
            <i class="fa-solid fa-search input-search-icon"></i>
            <input type="text"
                   id="searchInput"
                   class="search-input"
                   placeholder="พิมพ์ชื่อ, นามสกุล, ชื่อผู้ใช้ หรือเบอร์โทรศัพท์เพื่อค้นหา..."
                   onkeyup="searchFarmer()">
        </div>
    </div>

    <!-- Table Container Card -->
    <div class="table-container-card">
        <table class="farmer-table">
            <thead>
                <tr>
                    <th style="width: 32%;">ชื่อ-นามสกุล</th>
                    <th style="width: 22%;">เบอร์โทรศัพท์</th>
                    <th style="width: 32%;">ที่อยู่</th>
                    <th style="width: 14%;" class="text-end">การจัดการ</th>
                </tr>
            </thead>
            <tbody id="farmerTableBody">
                <c:choose>
                    <c:when test="${not empty farmers}">
                        <c:forEach items="${farmers}" var="farmer">
                            <tr class="farmer-row">
                                <!-- Farmer Name & Avatar -->
                                <td>
                                    <div class="farmer-name-cell">
                                        <div class="farmer-avatar-circle">
                                            <i class="fa-solid fa-user"></i>
                                        </div>
                                        <div>
                                            <strong class="farmer-name">${farmer.firstname} ${farmer.lastname}</strong>
                                            <span class="farmer-user-tag"><i class="fa-solid fa-at me-1"></i>${farmer.userName}</span>
                                        </div>
                                    </div>
                                </td>

                                <!-- Phone Number -->
                                <td>
                                    <span class="farmer-phone">
                                        <i class="fa-solid fa-phone text-success me-1"></i> ${farmer.phoneNumber}
                                    </span>
                                </td>

                                <!-- Address -->
                                <td>
                                    <span class="farmer-address text-muted">
                                        ${farmer.address}
                                    </span>
                                </td>

                                <!-- Actions -->
                                <td class="text-end">
                                    <a href="${pageContext.request.contextPath}/broker/cycle/${cycle.cyleId}/farmer/${farmer.farmerId}"
                                       class="btn-view-detail" title="ดูข้อมูลเกษตรกรและแปลง">
                                        <i class="fa-solid fa-eye"></i>
                                        <span>ดูรายละเอียด</span>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr id="initialEmptyRow">
                            <td colspan="4" class="empty-cell">
                                <i class="fa-regular fa-folder-open empty-icon-big"></i>
                                <h5>ยังไม่มีเกษตรกรลงทะเบียนในรอบนี้</h5>
                                <p>เมื่อมีเกษตรกรส่งคำขอสมัครเข้าร่วม รายชื่อจะปรากฏในตารางนี้</p>
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>

        <!-- No search results placeholder -->
        <div id="noResultBox" class="no-result-box" style="display: none;">
            <i class="fa-solid fa-user-slash"></i>
            <h5>ไม่พบข้อมูลเกษตรกรที่ตรงกับคำค้นหา</h5>
            <p>ลองตรวจสอบตัวสะกด หรือค้นหาด้วยคำสำคัญอื่น</p>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
function searchFarmer() {
    const keyword = document.getElementById("searchInput").value.trim().toLowerCase();
    const rows = document.querySelectorAll(".farmer-row");
    const noResultBox = document.getElementById("noResultBox");
    const matchCountEl = document.getElementById("matchCount");
    let visibleCount = 0;

    rows.forEach(row => {
        const name = row.querySelector(".farmer-name") ? row.querySelector(".farmer-name").innerText.toLowerCase() : "";
        const phone = row.querySelector(".farmer-phone") ? row.querySelector(".farmer-phone").innerText.toLowerCase() : "";
        const userTag = row.querySelector(".farmer-user-tag") ? row.querySelector(".farmer-user-tag").innerText.toLowerCase() : "";

        if (name.includes(keyword) || phone.includes(keyword) || userTag.includes(keyword)) {
            row.style.display = "";
            visibleCount++;
        } else {
            row.style.display = "none";
        }
    });

    if (matchCountEl) {
        matchCountEl.textContent = visibleCount;
    }

    if (noResultBox) {
        if (visibleCount === 0 && rows.length > 0) {
            noResultBox.style.display = "block";
        } else {
            noResultBox.style.display = "none";
        }
    }
}
</script>

</body>
</html>