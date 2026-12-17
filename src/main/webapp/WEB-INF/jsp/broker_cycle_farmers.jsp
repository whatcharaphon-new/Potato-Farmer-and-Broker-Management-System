<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>เกษตรกรในรอบเพาะปลูก - Potato Smart Farm</title>

    <!-- Google Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_cycle_farmers.css">

    <!-- Script -->
    <script defer src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>
</head>

<body class="broker-cycle-farmers-page">

<!-- NAVBAR -->
<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="cycle"/>
</jsp:include>

<!-- MAIN CONTENT -->
<main class="page-container">

    <!-- SUCCESS ALERT -->
    <c:if test="${not empty success}">
        <div class="alert-message success-message">
            <i class="fa-solid fa-circle-check"></i>
            <span>${success}</span>
        </div>
    </c:if>

    <!-- HEADER -->
    <section class="page-header">
        <div class="header-left">
            <a href="${pageContext.request.contextPath}/broker/cycle/detail/${cycle.cyleId}" class="back-btn" title="กลับไปหน้ารายละเอียดรอบ">
                <i class="fa-solid fa-arrow-left"></i>
            </a>
            <div class="header-icon-box">
                <i class="fa-solid fa-users"></i>
            </div>
            <div>
                <div class="header-meta">
                    <span class="sub-badge">CYCLE FARMERS</span>
                    <span class="cycle-id-pill">
                        <i class="fa-solid fa-seedling"></i> ${cycle.cycleName}
                    </span>
                </div>
                <h1>จัดการเกษตรกรในรอบเพาะปลูก</h1>
                <p>ตรวจสอบคำขอลงทะเบียน และติดตามเกษตรกรที่ได้รับอนุมัติ ภายในรอบเดียวกัน</p>
            </div>
        </div>
    </section>

    <!-- KPI SUMMARY -->
    <section class="summary-grid">
        <!-- TOTAL -->
        <div class="summary-card total">
            <div class="summary-icon"><i class="fa-solid fa-users"></i></div>
            <div class="summary-info">
                <span>เกษตรกรทั้งหมด</span>
                <strong>${totalFarmerCount} <small>ราย</small></strong>
                <p>ผู้สมัครและผู้ที่อนุมัติแล้ว</p>
            </div>
        </div>

        <!-- PENDING -->
        <div class="summary-card pending">
            <div class="summary-icon"><i class="fa-solid fa-user-clock"></i></div>
            <div class="summary-info">
                <span>รอการตรวจสอบ</span>
                <strong>${pendingCount} <small>ราย</small></strong>
                <p>คำขอที่ยังต้องดำเนินการ</p>
            </div>
        </div>

        <!-- APPROVED -->
        <div class="summary-card approved">
            <div class="summary-icon"><i class="fa-solid fa-user-check"></i></div>
            <div class="summary-info">
                <span>อนุมัติแล้ว</span>
                <strong>${approvedCount} <small>ราย</small></strong>
                <p>เข้าร่วมรอบเพาะปลูกแล้ว</p>
            </div>
        </div>

        <!-- QUOTA -->
        <div class="summary-card quota">
            <div class="summary-icon"><i class="fa-solid fa-chart-pie"></i></div>
            <div class="summary-info">
                <span>โควตาคงเหลือ</span>
                <strong>${remainingQuota} <small>ที่</small></strong>
                <p>จากทั้งหมด ${cycle.maxpeople} ราย</p>
            </div>
        </div>
    </section>

    <!-- FARMER STATUS TABS -->
    <section class="farmer-tab-card">
        <div class="farmer-tab-header">
            <div>
                <span class="section-kicker">FARMER MANAGEMENT</span>
                <h3>รายชื่อเกษตรกร</h3>
            </div>
            <span class="cycle-summary-pill">
                <i class="fa-solid fa-leaf"></i> ${cycle.potatoType}
            </span>
        </div>

        <ul class="nav farmer-tabs" id="farmerTabs" role="tablist">
            <!-- PENDING TAB -->
            <li class="nav-item" role="presentation">
                <button class="nav-link ${activeTab ne 'approved' ? 'active' : ''}" 
                        id="pending-tab" data-bs-toggle="tab" data-bs-target="#pending-pane" 
                        type="button" role="tab" aria-controls="pending-pane" aria-selected="${activeTab ne 'approved' ? 'true' : 'false'}">
                    <span class="tab-icon pending"><i class="fa-solid fa-user-clock"></i></span>
                    <span class="tab-text">
                        <strong>รอการตรวจสอบ</strong>
                        <small>เกษตรกรที่ส่งคำขอเข้าร่วมรอบ</small>
                    </span>
                    <span class="tab-count pending">${pendingCount}</span>
                </button>
            </li>

            <!-- APPROVED TAB -->
            <li class="nav-item" role="presentation">
                <button class="nav-link ${activeTab eq 'approved' ? 'active' : ''}" 
                        id="approved-tab" data-bs-toggle="tab" data-bs-target="#approved-pane" 
                        type="button" role="tab" aria-controls="approved-pane" aria-selected="${activeTab eq 'approved' ? 'true' : 'false'}">
                    <span class="tab-icon approved"><i class="fa-solid fa-user-check"></i></span>
                    <span class="tab-text">
                        <strong>อนุมัติแล้ว</strong>
                        <small>เกษตรกรที่เข้าร่วมรอบแล้ว</small>
                    </span>
                    <span class="tab-count approved">${approvedCount}</span>
                </button>
            </li>
        </ul>
    </section>

    <!-- SEARCH FILTER -->
    <section class="filter-card">
        <div class="filter-card-head">
            <div class="filter-title">
                <div class="filter-icon"><i class="fa-solid fa-magnifying-glass"></i></div>
                <div>
                    <h4>ค้นหาเกษตรกร</h4>
                    <p>ค้นหาจากชื่อ ชื่อผู้ใช้ เบอร์โทรศัพท์ หรือที่อยู่</p>
                </div>
            </div>
            <span class="result-badge">
                แสดง <b id="matchCount">0</b> ราย
            </span>
        </div>

        <div class="search-input-wrap">
            <i class="fa-solid fa-magnifying-glass input-search-icon"></i>
            <input type="text" id="searchInput" class="search-input" autocomplete="off"
                   placeholder="ค้นหาชื่อ, ชื่อผู้ใช้, เบอร์โทรศัพท์ หรือที่อยู่..." oninput="searchFarmer()">
            <button type="button" class="clear-search-btn" id="clearSearchBtn" onclick="clearSearch()" title="ล้างการค้นหา" style="display:none;">
                <i class="fa-solid fa-xmark"></i>
            </button>
        </div>
    </section>

    <!-- TAB CONTENT -->
    <div class="tab-content farmer-tab-content" id="farmerTabContent">

        <!-- PENDING PANE -->
        <div class="tab-pane fade ${activeTab ne 'approved' ? 'show active' : ''}" id="pending-pane" role="tabpanel" aria-labelledby="pending-tab">
            <div class="table-container-card">
                <div class="table-card-head">
                    <div>
                        <span class="table-kicker pending">PENDING REQUESTS</span>
                        <h4>เกษตรกรรอการตรวจสอบ</h4>
                        <p>ตรวจสอบข้อมูลเกษตรกรและแปลงก่อนอนุมัติเข้าร่วมรอบ</p>
                    </div>
                    <span class="table-count pending">${pendingCount} ราย</span>
                </div>

                <div class="table-responsive">
                    <table class="farmer-table">
                        <thead>
                            <tr>
                                <th>เกษตรกร</th>
                                <th>ติดต่อ</th>
                                <th>ที่อยู่</th>
                                <th>สถานะ</th>
                                <th class="text-end">การจัดการ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty pendingFarmers}">
                                    <c:forEach items="${pendingFarmers}" var="farmer">
                                        <tr class="farmer-row">
                                            <td>
                                                <div class="farmer-name-cell">
                                                    <div class="farmer-avatar pending"><i class="fa-solid fa-user"></i></div>
                                                    <div>
                                                        <strong class="farmer-name">${farmer.firstname} ${farmer.lastname}</strong>
                                                        <span class="farmer-meta">
                                                            <i class="fa-solid fa-id-badge"></i> F00${farmer.farmerId}
                                                            <span class="meta-dot">•</span>
                                                            <i class="fa-solid fa-at"></i> ${farmer.userName}
                                                        </span>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="farmer-phone"><i class="fa-solid fa-phone"></i> ${farmer.phoneNumber}</span>
                                            </td>
                                            <td>
                                                <span class="farmer-address"><i class="fa-solid fa-location-dot"></i> ${farmer.address}</span>
                                            </td>
                                            <td>
                                                <span class="status-badge pending"><i class="fa-solid fa-clock"></i> รอการตรวจสอบ</span>
                                            </td>
                                          
											<td class="text-end">
											
											    <a href="${pageContext.request.contextPath}/broker/cycle/${cycle.cyleId}/farmer/${farmer.farmerId}"
											       class="btn-farmer-action pending"
											       title="ตรวจสอบข้อมูลเกษตรกรและแปลง">
											        <i class="fa-solid fa-clipboard-check"></i>
											        <span>ตรวจสอบ</span>
											    </a>
											
											    <a href="${pageContext.request.contextPath}/broker/farmer/${farmer.farmerId}/history?fromCycleId=${cycle.cyleId}"
											       class="btn btn-outline-success btn-sm ms-2"
											       title="ดูประวัติการเพาะปลูก">
											        <i class="fa-solid fa-clock-rotate-left me-1"></i>
											        ประวัติการเพาะปลูก
											    </a>
											
											</td>

                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="5" class="empty-cell">
                                            <div class="empty-icon pending"><i class="fa-solid fa-user-check"></i></div>
                                            <h5>ไม่มีคำขอที่รอการตรวจสอบ</h5>
                                            <p>ขณะนี้ไม่มีเกษตรกรที่รอการตรวจสอบในรอบนี้</p>
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>

                <div class="no-result-box" style="display:none;">
                    <i class="fa-solid fa-user-slash"></i>
                    <h5>ไม่พบเกษตรกรที่ตรงกับคำค้นหา</h5>
                    <p>ลองค้นหาด้วยชื่อ ชื่อผู้ใช้ เบอร์โทรศัพท์ หรือที่อยู่อื่น</p>
                </div>
            </div>
        </div>

        <!-- APPROVED PANE -->
        <div class="tab-pane fade ${activeTab eq 'approved' ? 'show active' : ''}" id="approved-pane" role="tabpanel" aria-labelledby="approved-tab">
            <div class="table-container-card">
                <div class="table-card-head">
                    <div>
                        <span class="table-kicker approved">APPROVED FARMERS</span>
                        <h4>เกษตรกรที่ได้รับอนุมัติ</h4>
                        <p>เกษตรกรที่ผ่านการตรวจสอบและเข้าร่วมรอบเพาะปลูกแล้ว</p>
                    </div>
                    <span class="table-count approved">${approvedCount} ราย</span>
                </div>

                <div class="table-responsive">
                    <table class="farmer-table">
                        <thead>
                            <tr>
                                <th>เกษตรกร</th>
                                <th>ติดต่อ</th>
                                <th>ที่อยู่</th>
                                <th>สถานะ</th>
                                <th class="text-end">การจัดการ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty approvedFarmers}">
                                    <c:forEach items="${approvedFarmers}" var="farmer">
                                        <tr class="farmer-row">
                                            <td>
                                                <div class="farmer-name-cell">
                                                    <div class="farmer-avatar approved"><i class="fa-solid fa-user-check"></i></div>
                                                    <div>
                                                        <strong class="farmer-name">${farmer.firstname} ${farmer.lastname}</strong>
                                                        <span class="farmer-meta">
                                                            <i class="fa-solid fa-id-badge"></i> F00${farmer.farmerId}
                                                            <span class="meta-dot">•</span>
                                                            <i class="fa-solid fa-at"></i> ${farmer.userName}
                                                        </span>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="farmer-phone"><i class="fa-solid fa-phone"></i> ${farmer.phoneNumber}</span>
                                            </td>
                                            <td>
                                                <span class="farmer-address"><i class="fa-solid fa-location-dot"></i> ${farmer.address}</span>
                                            </td>
                                            <td>
                                                <span class="status-badge approved"><i class="fa-solid fa-circle-check"></i> อนุมัติแล้ว</span>
                                            </td>
                                            
											<td class="text-end">
											
											    <a href="${pageContext.request.contextPath}/broker/cycle/${cycle.cyleId}/approved-farmer/${farmer.farmerId}"
											       class="btn-farmer-action approved"
											       title="ดูข้อมูลการดำเนินงานของเกษตรกร">
											        <i class="fa-solid fa-eye"></i>
											        <span>ดูรายละเอียด</span>
											    </a>
											
											    <a href="${pageContext.request.contextPath}/broker/farmer/${farmer.farmerId}/history?fromCycleId=${cycle.cyleId}"
											       class="btn btn-outline-success btn-sm ms-2"
											       title="ดูประวัติการเพาะปลูก">
											        <i class="fa-solid fa-clock-rotate-left me-1"></i>
											        ประวัติการเพาะปลูก
											    </a>
											
											</td>

                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="5" class="empty-cell">
                                            <div class="empty-icon approved"><i class="fa-solid fa-users-slash"></i></div>
                                            <h5>ยังไม่มีเกษตรกรที่ได้รับอนุมัติ</h5>
                                            <p>เมื่ออนุมัติคำขอแล้ว รายชื่อเกษตรกรจะปรากฏในส่วนนี้</p>
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>

                <div class="no-result-box" style="display:none;">
                    <i class="fa-solid fa-user-slash"></i>
                    <h5>ไม่พบเกษตรกรที่ตรงกับคำค้นหา</h5>
                    <p>ลองค้นหาด้วยชื่อ ชื่อผู้ใช้ เบอร์โทรศัพท์ หรือที่อยู่อื่น</p>
                </div>
            </div>
        </div>

    </div>
</main>

<!-- Bootstrap Bundle JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- PAGE SCRIPT -->
<script>
    function getActivePane() {
        const approvedPane = document.getElementById("approved-pane");
        if (approvedPane && approvedPane.classList.contains("active")) {
            return approvedPane;
        }
        return document.getElementById("pending-pane");
    }

    function searchFarmer() {
        const input = document.getElementById("searchInput");
        const keyword = input ? input.value.trim().toLowerCase() : "";
        const pane = getActivePane();
        
        if (!pane) return;

        const rows = pane.querySelectorAll(".farmer-row");
        const noResultBox = pane.querySelector(".no-result-box");
        const matchCount = document.getElementById("matchCount");
        let visible = 0;

        rows.forEach(function (row) {
            const text = row.innerText.toLowerCase();
            if (text.includes(keyword)) {
                row.style.display = "";
                visible++;
            } else {
                row.style.display = "none";
            }
        });

        if (matchCount) {
            matchCount.textContent = visible;
        }

        if (noResultBox) {
            if (rows.length > 0 && visible === 0) {
                noResultBox.style.display = "block";
            } else {
                noResultBox.style.display = "none";
            }
        }

        updateClearButton();
    }

    function clearSearch() {
        const input = document.getElementById("searchInput");
        if (!input) return;

        input.value = "";
        input.focus();
        searchFarmer();
    }

    function updateClearButton() {
        const input = document.getElementById("searchInput");
        const button = document.getElementById("clearSearchBtn");

        if (!input || !button) return;

        button.style.display = input.value.trim() ? "flex" : "none";
    }

    document.addEventListener("DOMContentLoaded", function () {
        updateClearButton();
        searchFarmer();

        // ดักฟังอีเวนต์เมื่อเปลี่ยน Tab ของ Bootstrap เพื่ออัปเดตช่องค้นหาและตัวนับจำนวนทันที
        const tabs = document.querySelectorAll('#farmerTabs button[data-bs-toggle="tab"]');
        tabs.forEach(tab => {
            tab.addEventListener('shown.bs.tab', function () {
                const input = document.getElementById("searchInput");
                if (input) {
                    input.value = "";
                }
                searchFarmer();

                // อัปเดต URL Param โดยไม่ต้องรีเฟรชหน้า
                const target = this.getAttribute("data-bs-target");
                const tabName = target === '#approved-pane' ? 'approved' : 'pending';
                const url = new URL(window.location.href);
                url.searchParams.set("tab", tabName);
                window.history.replaceState({}, "", url);
            });
        });
    });
</script>

</body>
</html>