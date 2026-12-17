<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>รายละเอียดรอบที่ลงทะเบียน - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" >
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_navbar.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_registered_cycle_detail.css?v=22">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_footer.css?v=1">

    <script defer src="${pageContext.request.contextPath}/js/farmer_navbar.js?v=2"></script>
</head>

<body>

<jsp:include page="/WEB-INF/jsp/fragments/farmer_navbar.jsp">
    <jsp:param name="activePage" value="registered-cycle"/>
</jsp:include>


<c:set var="isApproved" value="${register.regStatus eq 'APPROVED'}"/>
<%-- เมื่อยังไม่อนุมัติ บังคับให้หน้าภาพรวมเป็นแท็บที่เปิดอยู่เสมอ --%>
<c:set var="showOverview" value="${not isApproved or empty activeTab or (activeTab ne 'monitoring' and activeTab ne 'requisition' and activeTab ne 'performance')}"/>

<main class="page-container">
    <header class="page-header">
        <div class="header-left">
            <a href="${pageContext.request.contextPath}/farmer/registered-cycles" class="back-btn" title="กลับ">
                <i class="fa-solid fa-arrow-left"></i>
            </a>
            <div class="header-icon-box">
                <i class="fa-solid fa-seedling"></i>
            </div>
            <div class="header-text">
                <span class="sub-badge">REGISTERED CYCLE</span>
                <h1>${cycle.cycleName}</h1>
                <div class="header-meta">
                    <span>
                        <i class="fa-solid fa-leaf"></i> พันธุ์ <strong>${cycle.potatoType}</strong>
                    </span>

                </div>
            </div>
        </div>

        <div class="header-status-badge">
            <c:choose>
                <c:when test="${register.regStatus eq 'PENDING'}">
                    <div class="badge-status-lg pending" role="status">
                        <span class="status-badge-icon"><i class="fa-solid fa-hourglass-half"></i></span>
                        <span class="status-badge-copy">
                            <small>สถานะการลงทะเบียน</small>
                            <strong>รอการอนุมัติ</strong>
                        </span>
                    </div>
                </c:when>
                <c:when test="${register.regStatus eq 'APPROVED'}">
                    <div class="badge-status-lg approved" role="status">
                        <span class="status-badge-icon"><i class="fa-solid fa-circle-check"></i></span>
                        <span class="status-badge-copy">
                            <small>สถานะการลงทะเบียน</small>
                            <strong>อนุมัติแล้ว</strong>
                        </span>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="badge-status-lg rejected" role="status">
                        <span class="status-badge-icon"><i class="fa-solid fa-circle-xmark"></i></span>
                        <span class="status-badge-copy">
                            <small>สถานะการลงทะเบียน</small>
                            <strong>ไม่อนุมัติ</strong>
                        </span>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </header>

    <c:if test="${register.regStatus eq 'PENDING'}">
        <section class="status-alert-card warning registration-status-alert" aria-label="สถานะการตรวจสอบคำขอ">
            <div class="status-alert-icon">
                <i class="fa-solid fa-hourglass-half"></i>
            </div>
            <div class="status-alert-content">
                <span class="status-alert-kicker">กำลังตรวจสอบคำขอ</span>
                <strong>การลงทะเบียนของคุณอยู่ระหว่างรอโบรกเกอร์อนุมัติ</strong>
                <p>คุณยังสามารถดูข้อมูลรอบและพื้นที่ที่ลงทะเบียนได้ในแท็บภาพรวม ส่วนรายงานปัญหา ใบเบิกสารเคมี และผลประกอบการจะเปิดให้ใช้หลังจากได้รับอนุมัติ</p>
            </div>
        </section>
    </c:if>

    <c:if test="${register.regStatus eq 'REJECTED'}">
        <section class="status-alert-card danger registration-status-alert" aria-label="สถานะไม่อนุมัติคำขอ">
            <div class="status-alert-icon">
                <i class="fa-solid fa-triangle-exclamation"></i>
            </div>
            <div class="status-alert-content">
                <span class="status-alert-kicker">ผลการพิจารณาคำขอ</span>
                <strong>การลงทะเบียนรอบนี้ไม่ผ่านการอนุมัติ</strong>
                <c:if test="${not empty register.brokerRemark}">
                    <p><b>เหตุผล:</b> <c:out value="${register.brokerRemark}"/></p>
                </c:if>
                <p>แท็บอื่นจะไม่สามารถใช้งานได้ เนื่องจากคำขอยังไม่ผ่านการอนุมัติ</p>
            </div>
        </section>
    </c:if>

    <section class="overview-summary-strip">
        <div class="overview-summary-item">
            <div class="summary-icon green">
                <i class="fa-regular fa-calendar-check"></i>
            </div>
            <div>
                <span>วันที่ลงทะเบียน</span>
                <strong>${register.registerDate}</strong>
            </div>
        </div>

        <div class="overview-summary-item">
            <div class="summary-icon blue">
                <i class="fa-solid fa-baht-sign"></i>
            </div>
            <div>
                <span>ราคารับซื้อ</span>
                <strong><fmt:formatNumber value="${cycle.purchasePrice}" pattern="#,##0.00"/> <small>บาท/กก.</small></strong>
            </div>
        </div>

        <div class="overview-summary-item">
            <div class="summary-icon gold">
                <i class="fa-solid fa-seedling"></i>
            </div>
            <div>
                <span>พันธุ์หัวมันฝรั่ง</span>
                <strong><c:out value="${cycle.potatoType}"/></strong>
            </div>
        </div>

        <div class="overview-summary-item">
            <div class="summary-icon orange">
                <i class="fa-solid fa-file-circle-plus"></i>
            </div>
            <div>
                <span>ใบเบิกสารเคมี</span>
                <strong>${requisitionTotal} <small>ใบ</small></strong>
            </div>
        </div>
    </section>

    <section class="tab-navigation-container" aria-label="แท็บข้อมูลรอบเพาะปลูก">
        <c:if test="${not isApproved}">
            <div class="registration-tabs-hint" role="note">
                <i class="fa-solid fa-lock" aria-hidden="true"></i>
                <span>แท็บอื่นจะเปิดใช้งานเมื่อการลงทะเบียนได้รับอนุมัติแล้ว</span>
            </div>
        </c:if>
        <ul class="nav nav-pills custom-tabs" id="cycleTab" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link ${showOverview ? 'active' : ''}"
                        id="overview-tab" data-bs-toggle="pill" data-bs-target="#overview-pane"
                        type="button" role="tab" aria-controls="overview-pane"
                        aria-selected="${showOverview}">
                    <i class="fa-solid fa-house-chimney-window"></i> ภาพรวมรอบ
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <c:choose>
                    <c:when test="${isApproved}">
                        <button class="nav-link ${activeTab eq 'monitoring' ? 'active' : ''}"
                                id="monitoring-tab" data-bs-toggle="pill" data-bs-target="#monitoring-pane"
                                type="button" role="tab" aria-controls="monitoring-pane"
                                aria-selected="${activeTab eq 'monitoring'}">
                            <i class="fa-solid fa-triangle-exclamation"></i> รายงานปัญหา
                            <c:if test="${not empty monitorings}">
                                <span class="tab-badge">${monitorings.size()}</span>
                            </c:if>
                        </button>
                    </c:when>
                    <c:otherwise>
                        <button class="nav-link is-locked" id="monitoring-tab" type="button"
                                role="tab" aria-selected="false" aria-disabled="true" disabled
                                title="เปิดใช้งานหลังได้รับอนุมัติ">
                            <i class="fa-solid fa-triangle-exclamation"></i> รายงานปัญหา
                            <i class="fa-solid fa-lock tab-lock-icon" aria-hidden="true"></i>
                        </button>
                    </c:otherwise>
                </c:choose>
            </li>
            <li class="nav-item" role="presentation">
                <c:choose>
                    <c:when test="${isApproved}">
                        <button class="nav-link ${activeTab eq 'requisition' ? 'active' : ''}"
                                id="requisition-tab" data-bs-toggle="pill" data-bs-target="#requisition-pane"
                                type="button" role="tab" aria-controls="requisition-pane"
                                aria-selected="${activeTab eq 'requisition'}">
                            <i class="fa-solid fa-file-circle-plus"></i> ใบเบิกสารเคมี
                            <c:if test="${requisitionTotal gt 0}">
                                <span class="tab-badge">${requisitionTotal}</span>
                            </c:if>
                        </button>
                    </c:when>
                    <c:otherwise>
                        <button class="nav-link is-locked" id="requisition-tab" type="button"
                                role="tab" aria-selected="false" aria-disabled="true" disabled
                                title="เปิดใช้งานหลังได้รับอนุมัติ">
                            <i class="fa-solid fa-file-circle-plus"></i> ใบเบิกสารเคมี
                            <i class="fa-solid fa-lock tab-lock-icon" aria-hidden="true"></i>
                        </button>
                    </c:otherwise>
                </c:choose>
            </li>
            <li class="nav-item" role="presentation">
                <c:choose>
                    <c:when test="${isApproved}">
                        <button class="nav-link ${activeTab eq 'performance' ? 'active' : ''}"
                                id="performance-tab" data-bs-toggle="pill" data-bs-target="#performance-pane"
                                type="button" role="tab" aria-controls="performance-pane"
                                aria-selected="${activeTab eq 'performance'}">
                            <i class="fa-solid fa-chart-line"></i> ผลประกอบการ
                        </button>
                    </c:when>
                    <c:otherwise>
                        <button class="nav-link is-locked" id="performance-tab" type="button"
                                role="tab" aria-selected="false" aria-disabled="true" disabled
                                title="เปิดใช้งานหลังได้รับอนุมัติ">
                            <i class="fa-solid fa-chart-line"></i> ผลประกอบการ
                            <i class="fa-solid fa-lock tab-lock-icon" aria-hidden="true"></i>
                        </button>
                    </c:otherwise>
                </c:choose>
            </li>
        </ul>
    </section>

    <div class="tab-content">

        <%-- TAB 1 : OVERVIEW, REGISTERED LAND AND FARMING STEPPER --%>
        <section class="tab-pane fade ${showOverview ? 'show active' : ''}" id="overview-pane" role="tabpanel" aria-labelledby="overview-tab">

            <%-- Total area: 1 rai = 400 square wah; 1 ngan = 100 square wah --%>
            <c:set var="totalSquareWah" value="0" />
            <c:forEach items="${lands}" var="areaLand">
                <c:set var="totalSquareWah" value="${totalSquareWah + areaLand.rai * 400 + areaLand.ngan * 100 + areaLand.squreWah}" />
            </c:forEach>



            <%-- Farmer and area overview at the TOP of the first tab --%>
            <section class="ov-profile-overview" aria-label="ข้อมูลเกษตรกรและพื้นที่">
                <div class="ov-farmer-profile">
                    <div class="ov-farmer-avatar"><i class="fa-solid fa-user-large"></i></div>
                    <div class="ov-farmer-identity">
                        <span class="ov-mini-label">ข้อมูลเกษตรกรผู้ลงทะเบียน</span>
                        <h3><c:out value="${firstname}"/> <c:out value="${lastname}"/></h3>
                        <div class="ov-farmer-subline"><i class="fa-regular fa-calendar-check"></i> ลงทะเบียนเมื่อ <time class="ov-thai-date" data-date="${register.registerDate}"><c:out value="${register.registerDate}"/></time></div>
                    </div>
                   
                </div>
            </section>

            <%-- Registered farmland: Option B — heading at left; one compact total-area card at right --%>
			<article class="ov-panel ov-farmlands-panel">
			
			    <div class="ov-panel-header ov-land-header-option-b">
			        <div class="ov-panel-title-wrap">
			            <div class="ov-panel-title-icon blue">
			                <i class="fa-solid fa-map-location-dot"></i>
			            </div>
			            <div>
			                <span class="ov-eyebrow">REGISTERED FARMLANDS</span>
			                <h3>รายละเอียดพื้นที่เพาะปลูก</h3>
			                <p>แปลงที่ใช้ลงทะเบียน ขนาดพื้นที่ และรูปเอกสารสิทธิ์</p>
			            </div>
			        </div>
			
			        <div class="ov-area-summary-simple ov-area-summary-option-b"
			             role="group"
			             aria-label="สรุปพื้นที่เพาะปลูกรวม">
			
			            <div class="ov-area-summary-heading">
			                <i class="fa-solid fa-ruler-combined"></i>
			                <span>พื้นที่เพาะปลูกรวม</span>
			            </div>
			
			            <div class="ov-area-summary-value">
			                <strong>
			                    <fmt:formatNumber
			                        value="${(totalSquareWah - (totalSquareWah mod 400)) div 400}"
			                        pattern="#,##0"/> ไร่
			                    <fmt:formatNumber
			                        value="${((totalSquareWah mod 400) - (totalSquareWah mod 100)) div 100}"
			                        pattern="#,##0"/> งาน
			                    <fmt:formatNumber
			                        value="${totalSquareWah mod 100}"
			                        pattern="#,##0.##"/> ตร.ว.
			                </strong>
			            </div>
			
			            <div class="ov-area-summary-count">
			                <i class="fa-solid fa-layer-group"></i>
			                ทั้งหมด <strong>${landCount}</strong> แปลง
			            </div>
			        </div>
			    </div>
			
			    <c:choose>
			        <c:when test="${not empty lands}">
			
			            <div class="ov-compact-land-list">
			
			                <c:forEach items="${lands}"
			                           var="land"
			                           varStatus="st">
			
			                    <article class="ov-compact-land-item">
			
			                        <div class="ov-compact-land-main">
			
			                            <span class="ov-compact-land-icon">
			                                <i class="fa-solid fa-seedling"></i>
			                            </span>
			
			                            <div class="ov-compact-land-details">
			
			                                <strong class="ov-compact-land-title">
			                                    แปลงที่ ${st.count}
			                                </strong>
			
			                                <div class="ov-compact-land-size">
			                                    <span>ขนาดพื้นที่</span>
			                                    <b>
			                                        <fmt:formatNumber
			                                            value="${land.rai}"
			                                            pattern="#,##0"/> ไร่
			
			                                        <fmt:formatNumber
			                                            value="${land.ngan}"
			                                            pattern="#,##0"/> งาน
			
			                                        <fmt:formatNumber
			                                            value="${land.squreWah}"
			                                            pattern="#,##0.##"/> ตร.ว.
			                                    </b>
			                                </div>
			
			                            </div>
			                        </div>
			
			                        <c:choose>
			                            <c:when test="${not empty land.titleDeedImagePath or not empty land.titleDeedBackImagePath}">
			
			                                <button type="button"
			                                        class="ov-compact-deed-btn"
			                                        data-front="${pageContext.request.contextPath}/uploads/titledeed/${land.titleDeedImagePath}"
			                                        data-back="${pageContext.request.contextPath}/uploads/titledeed/${land.titleDeedBackImagePath}"
			                                        onclick="openLandGallery(this.dataset.front, this.dataset.back)">
			
			                                    <i class="fa-regular fa-images"></i>
			                                    ดูรูปเอกสารสิทธิ์
			                                    <i class="fa-solid fa-arrow-up-right-from-square"></i>
			                                </button>
			
			                            </c:when>
			
			                            <c:otherwise>
			                                <span class="ov-compact-deed-unavailable">
			                                    <i class="fa-regular fa-image"></i>
			                                    ไม่มีรูปเอกสาร
			                                </span>
			                            </c:otherwise>
			                        </c:choose>
			
			                    </article>
			
			                </c:forEach>
			
			            </div>
			
			        </c:when>
			
			        <c:otherwise>
			            <div class="ov-empty-land">
			                <i class="fa-solid fa-map-location-dot"></i>
			                <strong>ยังไม่มีข้อมูลแปลงที่ลงทะเบียน</strong>
			                <p>ไม่พบข้อมูลพื้นที่เพาะปลูกสำหรับรอบนี้</p>
			            </div>
			        </c:otherwise>
			
			    </c:choose>
			
			</article>


            <%-- ช่วงเพาะปลูกและช่วงเก็บเกี่ยว อ้างอิงวันที่จาก Controller --%>
            <article class="ov-panel ov-dates-panel" aria-label="ช่วงเวลาเพาะปลูกและเก็บเกี่ยว">
                <div class="ov-panel-header">
                    <div class="ov-panel-title-wrap">
                        <div class="ov-panel-title-icon green"><i class="fa-regular fa-calendar-days"></i></div>
                        <div>
                            <span class="ov-eyebrow">FARMING SCHEDULE</span>
                            <h3>กำหนดการเพาะปลูก</h3>
                            <p>แสดงช่วงวันที่เริ่มและสิ้นสุดตามแผนของรอบเพาะปลูก</p>
                        </div>
                    </div>
                </div>
                <c:choose>
                    <c:when test="${register.regStatus eq 'APPROVED'}">
                        <div class="ov-two-date-grid ov-period-grid">
                            <div class="ov-date-summary-card plant">
                                <div class="ov-date-summary-icon"><i class="fa-solid fa-seedling"></i></div>
                                <div class="ov-date-summary-content">
                                    <span>ช่วงเพาะปลูกและดูแล</span>
                                    <strong class="ov-period-range">
                                        <c:choose>
                                            <c:when test="${not empty growingStartDate and not empty growingEndDate}">
                                                <time class="ov-thai-date" data-date="${growingStartDate}"><c:out value="${growingStartDate}"/></time>
                                                <span class="ov-period-separator">–</span>
                                                <time class="ov-thai-date" data-date="${growingEndDate}"><c:out value="${growingEndDate}"/></time>
                                            </c:when>
                                            <c:otherwise>ยังไม่กำหนดช่วงเวลา</c:otherwise>
                                        </c:choose>
                                    </strong>
                                    <small>ตั้งแต่วันเริ่มปลูกจนถึงก่อนวันเก็บเกี่ยว</small>
                                </div>
                            </div>
                            <div class="ov-date-summary-card harvest">
                                <div class="ov-date-summary-icon"><i class="fa-solid fa-basket-shopping"></i></div>
                                <div class="ov-date-summary-content">
                                    <span>ช่วงเก็บเกี่ยว</span>
                                    <strong class="ov-period-range">
                                        <c:choose>
                                            <c:when test="${not empty harvestStartDate and not empty harvestEndDate}">
                                                <time class="ov-thai-date" data-date="${harvestStartDate}"><c:out value="${harvestStartDate}"/></time>
                                            </c:when>
                                            <c:otherwise>ยังไม่กำหนดช่วงเวลา</c:otherwise>
                                        </c:choose>
                                    </strong>
                                    <small>ตั้งแต่วันเริ่มเก็บเกี่ยวถึงวันสิ้นสุดเก็บเกี่ยวตามแผน</small>
                                </div>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="ov-pending-note"><i class="fa-regular fa-clock"></i><div><strong>กำหนดการยังไม่พร้อมใช้งาน</strong><p>จะแสดงช่วงวันปลูกและเก็บเกี่ยวหลังได้รับอนุมัติการลงทะเบียน</p></div></div>
                    </c:otherwise>
                </c:choose>
            </article>

            <article class="content-card ov-allocation-section" id="allocation-section">
                <div class="ov-allocation-header">
                    <div class="section-heading-large no-margin">
                        <div class="section-heading-icon gold"><i class="fa-solid fa-boxes-stacked"></i></div>
                        <div>
                            <span class="section-eyebrow">INITIAL ALLOCATION</span>
                            <h2>ปุ๋ยและหัวพันธุ์ที่ได้รับ</h2>
                            <p>หัวพันธุ์และปุ๋ยที่โบรกเกอร์จัดสรรให้รอบนี้</p>
                        </div>
                    </div>
                    <div class="ov-allocation-actions">
                        <c:if test="${not empty initialAllocation}">
                            <span class="ov-allocation-count">${initialAllocation.details.size()} รายการ</span>
                            <button type="button" class="ov-allocation-toggle" data-bs-toggle="collapse" data-bs-target="#allocationDetails" aria-expanded="false" aria-controls="allocationDetails">
                                <i class="fa-solid fa-list"></i> ดูรายการทั้งหมด <i class="fa-solid fa-chevron-down toggle-arrow"></i>
                            </button>
                        </c:if>
                    </div>
                </div>
                <div class="collapse ${empty initialAllocation ? 'show' : ''}" id="allocationDetails">
                <c:choose>
                    <c:when test="${not empty initialAllocation}">
                        <div class="allocation-grid">
                            <c:forEach items="${initialAllocation.details}" var="detail">
                                <article class="allocation-item-card">
                                    <div class="allocation-item-left">
                                        <div class="alloc-icon-box ${detail.item.itemType eq 'SEED' ? 'seed' : 'fertilizer'}">
                                            <c:choose>
                                                <c:when test="${detail.item.itemType eq 'SEED'}">
                                                    <i class="fa-solid fa-seedling"></i>
                                                </c:when>
                                                <c:otherwise>
                                                    <i class="fa-solid fa-flask"></i>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="alloc-item-info">
                                            <div class="alloc-title-row">
                                                <h3>${detail.item.itemName}</h3>
                                                <span class="type-badge ${detail.item.itemType eq 'SEED' ? 'seed' : 'fertilizer'}">
                                                    ${detail.item.itemType eq 'SEED' ? 'หัวพันธุ์' : 'ปุ๋ย'}
                                                </span>
                                            </div>
                                            <c:if test="${not empty detail.cause}">
                                                <p>${detail.cause}</p>
                                            </c:if>
                                        </div>
                                    </div>

                                    <div class="allocation-metrics">
                                        <div class="metric-block">
                                            <span>จำนวน</span>
                                            <strong>
                                                <fmt:formatNumber value="${detail.qty}" pattern="#,##0"/>
                                                <small>${detail.item.unit}</small>
                                            </strong>
                                        </div>
                                        <div class="metric-block">
                                            <span>ราคาต่อหน่วย</span>
                                            <strong>
                                                ฿<fmt:formatNumber value="${detail.unitPrice}" pattern="#,##0.00"/>
                                            </strong>
                                        </div>
                                        <div class="metric-block total">
                                            <span>มูลค่ารวม</span>
                                            <strong>
                                                ฿<fmt:formatNumber value="${detail.totalPrice}" pattern="#,##0.00"/>
                                            </strong>
                                        </div>
                                    </div>
                                </article>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state-box">
                            <div class="empty-icon">
                                <i class="fa-solid fa-box-open"></i>
                            </div>
                            <h3>ยังไม่มีข้อมูลปัจจัยการผลิต</h3>
                            <p>ยังไม่พบรายการหัวพันธุ์หรือปุ๋ยที่จัดสรร</p>
                        </div>
                    </c:otherwise>
                </c:choose>
                </div>
            </article>
        </section>

        <%-- แท็บอื่นแสดงใน HTML เฉพาะเมื่อได้รับอนุมัติแล้วเท่านั้น --%>
        <c:if test="${isApproved}">
        <section class="tab-pane fade ${activeTab eq 'monitoring' ? 'show active' : ''}" id="monitoring-pane">

		    <!-- =====================================================
		         MESSAGE
		    ====================================================== -->
		    <c:if test="${monitorSuccess}">
		        <div class="page-message success">
		            <i class="fa-solid fa-circle-check"></i>
		            บันทึกรายงานปัญหาเรียบร้อยแล้ว
		        </div>
		    </c:if>
		
		    <c:if test="${not empty monitorError}">
		        <div class="page-message danger">
		            <i class="fa-solid fa-triangle-exclamation"></i>
		            <c:out value="${monitorError}"/>
		        </div>
		    </c:if>
		
		    <article class="content-card">
		
		        <!-- =====================================================
		             HEADER
		        ====================================================== -->
		        <div class="section-heading-large">
		            <div class="section-heading-icon orange">
		                <i class="fa-solid fa-triangle-exclamation"></i>
		            </div>
		            <div>
		                <span class="section-eyebrow">FIELD PROBLEM REPORT</span>
		                <h2>รายงานปัญหาแปลง</h2>
		                <p>แจ้งโรค แมลง สภาพแปลง หรือปัญหาที่พบระหว่างการเพาะปลูกได้ทันที</p>
		            </div>
		            <c:if test="${canReportProblem}">
		                <button type="button" class="btn-primary-action-mini problem-create-link"
                                data-bs-toggle="modal" data-bs-target="#monitoringModal"
                                aria-haspopup="dialog" aria-controls="monitoringModal">
                            <i class="fa-solid fa-plus"></i> แจ้งปัญหาใหม่
                        </button>
		            </c:if>
		        </div>
		
                <c:if test="${not canReportProblem}">
                    <div class="requisition-lock-note"><i class="fa-solid fa-circle-info"></i>
                        <span>การแจ้งปัญหาเปิดให้ใช้เมื่อการลงทะเบียนได้รับอนุมัติและรอบเพาะปลูกกำลังดำเนินการ</span>
                    </div>
                </c:if>

		        <!-- =====================================================
		             HISTORY
		        ====================================================== -->
		        <div class="history-wrapper">

    <div class="history-header-bar">
        <div>
            <h3>
                <i class="fa-solid fa-clock-rotate-left"></i> รายการและประวัติรายงานปัญหา
            </h3>
            <p>ตรวจสอบปัญหาที่เคยแจ้งและการตอบกลับจากโบรกเกอร์</p>
        </div>
        <span class="problem-report-total">
            <i class="fa-solid fa-file-circle-exclamation"></i> ${monitorings.size()} รายงาน
        </span>
    </div>

    <c:choose>
        <c:when test="${not empty monitorings}">
            <div class="history-list-cards">
                <c:forEach items="${monitorings}" var="monitoring">
                    <article class="history-item-card problem-history-card">

                        <button type="button" 
                                class="history-card-head" 
                                data-bs-toggle="collapse" 
                                data-bs-target="#monitoringReport${monitoring.monitoringId}" 
                                aria-expanded="false">
                            <div class="history-head-left">
                                <span class="num-circle-badge">${monitoring.weekNumber}</span>
                                <div class="history-head-info">
                                    <div class="history-title-row">
                                        <div class="problem-header-title">
                                            <small>รายงานครั้งที่ ${monitoring.weekNumber}</small>
                                            <strong class="problem-report-topic">
                                                <c:choose>
                                                    <c:when test="${monitoring.problemType eq 'LATE_BLIGHT'}">โรคใบไหม้</c:when>
                                                    <c:when test="${monitoring.problemType eq 'EARLY_BLIGHT'}">โรคใบจุด / ใบไหม้ระยะแรก</c:when>
                                                    <c:when test="${monitoring.problemType eq 'BACTERIAL_WILT'}">โรคเหี่ยวจากแบคทีเรีย</c:when>
                                                    <c:when test="${monitoring.problemType eq 'VIRUS'}">อาการคล้ายโรคไวรัส</c:when>
                                                    <c:when test="${monitoring.problemType eq 'ROT'}">โรคเน่า</c:when>
                                                    <c:when test="${monitoring.problemType eq 'APHID'}">เพลี้ยอ่อน</c:when>
                                                    <c:when test="${monitoring.problemType eq 'BEETLE'}">ด้วง / แมลงกัดกิน</c:when>
                                                    <c:when test="${monitoring.problemType eq 'CATERPILLAR'}">หนอนกัดกินใบ</c:when>
                                                    <c:when test="${monitoring.problemType eq 'OTHER_PEST'}">แมลงศัตรูพืชอื่น ๆ</c:when>
                                                    <c:when test="${monitoring.problemType eq 'LACK_WATER'}">ขาดน้ำ</c:when>
                                                    <c:when test="${monitoring.problemType eq 'TOO_WET'}">น้ำมาก / ดินแฉะ</c:when>
                                                    <c:when test="${monitoring.problemType eq 'WEED_PROBLEM'}">ปัญหาวัชพืช</c:when>
                                                    <c:when test="${monitoring.problemType eq 'YELLOW_LEAF'}">ใบเหลือง</c:when>
                                                    <c:when test="${monitoring.problemType eq 'WILTING'}">ต้นเหี่ยว</c:when>
                                                    <c:when test="${monitoring.problemType eq 'UNEVEN_GROWTH'}">การเจริญเติบโตไม่สม่ำเสมอ</c:when>
                                                    <c:when test="${monitoring.problemType eq 'NONE'}">ไม่พบปัญหา</c:when>
                                                    <c:when test="${monitoring.problemType eq 'OTHER' and not empty monitoring.otherProblem}"><c:out value="${monitoring.otherProblem}"/></c:when>
                                                    <c:when test="${monitoring.problemType eq 'OTHER'}">ปัญหาอื่น ๆ</c:when>
                                                    <c:otherwise><c:out value="${monitoring.problemType}"/></c:otherwise>
                                                </c:choose>
                                            </strong>
                                        </div>
                                        <c:choose>
                                            <c:when test="${monitoring.problemType eq 'NONE'}">
                                                <span class="monitor-status normal"><i class="fa-solid fa-circle-check"></i> ไม่พบปัญหา</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="monitor-status problem"><i class="fa-solid fa-triangle-exclamation"></i> พบปัญหา</span>
                                            </c:otherwise>
                                        </c:choose>

                                        <c:choose>
                                            <c:when test="${not empty monitoring.brokerReply}">
                                                <span class="broker-reply-status replied">
                                                    <i class="fa-solid fa-comment-dots"></i> ตอบกลับแล้ว
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="broker-reply-status waiting">
                                                    <i class="fa-regular fa-clock"></i> รอการตอบกลับ
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <small>
                                        <i class="fa-regular fa-calendar"></i> แจ้งเมื่อ ${monitoring.monitoringDate}
                                    </small>
                                </div>
                            </div>
                            <i class="fa-solid fa-chevron-down history-chevron"></i>
                        </button>

                        <div class="collapse" id="monitoringReport${monitoring.monitoringId}">
                            <div class="history-card-body">

                                <div class="report-info-grid">
                                    <div class="report-info-pill">
                                        <span>สภาพแปลง</span>
                                        <strong>
                                            <c:choose>
                                                <c:when test="${monitoring.fieldCondition eq 'NORMAL'}">ปกติ</c:when>
                                                <c:when test="${monitoring.fieldCondition eq 'DRY'}">ค่อนข้างแห้ง</c:when>
                                                <c:when test="${monitoring.fieldCondition eq 'WET'}">ชื้นมาก / มีน้ำขัง</c:when>
                                                <c:when test="${monitoring.fieldCondition eq 'WEED'}">มีวัชพืชมาก</c:when>
                                                <c:otherwise>
                                                    <c:out value="${monitoring.fieldCondition}"/>
                                                </c:otherwise>
                                            </c:choose>
                                        </strong>
                                    </div>

                                    <div class="report-info-pill">
                                        <span>ปัญหาที่แจ้ง</span>
                                        <strong>
                                            <c:choose>
                                                <c:when test="${monitoring.problemType eq 'LATE_BLIGHT'}">โรคใบไหม้</c:when>
                                                <c:when test="${monitoring.problemType eq 'EARLY_BLIGHT'}">โรคใบจุด / ใบไหม้ระยะแรก</c:when>
                                                <c:when test="${monitoring.problemType eq 'BACTERIAL_WILT'}">โรคเหี่ยวจากแบคทีเรีย</c:when>
                                                <c:when test="${monitoring.problemType eq 'VIRUS'}">อาการคล้ายโรคไวรัส</c:when>
                                                <c:when test="${monitoring.problemType eq 'ROT'}">โรคเน่า</c:when>
                                                <c:when test="${monitoring.problemType eq 'APHID'}">เพลี้ยอ่อน</c:when>
                                                <c:when test="${monitoring.problemType eq 'BEETLE'}">ด้วง / แมลงกัดกิน</c:when>
                                                <c:when test="${monitoring.problemType eq 'CATERPILLAR'}">หนอนกัดกินใบ</c:when>
                                                <c:when test="${monitoring.problemType eq 'OTHER_PEST'}">แมลงศัตรูพืชอื่น ๆ</c:when>
                                                <c:when test="${monitoring.problemType eq 'LACK_WATER'}">ขาดน้ำ</c:when>
                                                <c:when test="${monitoring.problemType eq 'TOO_WET'}">น้ำมาก / ดินแฉะ</c:when>
                                                <c:when test="${monitoring.problemType eq 'WEED_PROBLEM'}">ปัญหาวัชพืช</c:when>
                                                <c:when test="${monitoring.problemType eq 'YELLOW_LEAF'}">ใบเหลือง</c:when>
                                                <c:when test="${monitoring.problemType eq 'WILTING'}">ต้นเหี่ยว</c:when>
                                                <c:when test="${monitoring.problemType eq 'UNEVEN_GROWTH'}">การเจริญเติบโตไม่สม่ำเสมอ</c:when>
                                                <c:when test="${monitoring.problemType eq 'OTHER'}">
                                                    <c:choose>
                                                        <c:when test="${not empty monitoring.otherProblem}">
                                                            <c:out value="${monitoring.otherProblem}"/>
                                                        </c:when>
                                                        <c:otherwise>ปัญหาอื่น ๆ</c:otherwise>
                                                    </c:choose>
                                                </c:when>
                                                <c:when test="${monitoring.problemType eq 'NONE'}">ไม่พบปัญหา</c:when>
                                                <c:otherwise>
                                                    <c:out value="${monitoring.problemType}"/>
                                                </c:otherwise>
                                            </c:choose>
                                        </strong>
                                    </div>
                                </div>

                                <c:if test="${not empty monitoring.note}">
                                    <div class="report-note-box farmer-report-note">
                                        <span>
                                            <i class="fa-regular fa-comment-dots"></i> รายละเอียดจากเกษตรกร
                                        </span>
                                        <p>
                                            <c:out value="${monitoring.note}"/>
                                        </p>
                                    </div>
                                </c:if>

                                <c:if test="${not empty monitoring.images}">
                                    <div class="report-gallery-box">
                                        <div class="gallery-heading-row">
                                            <span class="gallery-label">
                                                <i class="fa-regular fa-images"></i> รูปภาพประกอบปัญหา (${monitoring.images.size()} รูป)
                                            </span>
                                            <span class="gallery-hint">
                                                <i class="fa-solid fa-magnifying-glass-plus"></i> กดรูปเพื่อดูภาพขนาดใหญ่
                                            </span>
                                        </div>

                                        <div class="gallery-thumb-grid">
                                            <c:forEach items="${monitoring.images}" var="img" varStatus="imgSt">
                                                <button type="button" 
                                                        class="gallery-thumb-btn" 
                                                        onclick="openMonitoringGallery(${monitoring.monitoringId}, ${imgSt.index})">
                                                    <img src="${pageContext.request.contextPath}/uploads/monitoring/${img.imagePath}" 
                                                         alt="รูปปัญหา รายงานครั้งที่ ${monitoring.weekNumber} รูปที่ ${imgSt.count}">
                                                    <span class="gallery-thumb-overlay">
                                                        <i class="fa-solid fa-magnifying-glass-plus"></i>
                                                    </span>
                                                </button>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </c:if>

                                <div class="broker-response-section">
                                    <div class="broker-response-heading">
                                        <div class="broker-response-icon">
                                            <i class="fa-solid fa-user-tie"></i>
                                        </div>
                                        <div>
                                            <span>BROKER RESPONSE</span>
                                            <strong>การตอบกลับจากโบรกเกอร์</strong>
                                        </div>
                                    </div>

                                    <c:choose>
                                        <c:when test="${not empty monitoring.brokerReply}">
                                            <div class="broker-response-card replied">
                                                <div class="broker-response-top">
                                                    <span class="broker-response-badge">
                                                        <i class="fa-solid fa-circle-check"></i> โบรกเกอร์ตอบกลับแล้ว
                                                    </span>
                                                    <c:if test="${not empty monitoring.brokerReplyDate}">
                                                        <small>
                                                            <i class="fa-regular fa-clock"></i> <time class="js-local-thai-datetime" data-datetime="${monitoring.brokerReplyDate}"><c:out value="${monitoring.brokerReplyDate}"/></time>
                                                        </small>
                                                    </c:if>
                                                </div>
                                                <p>
                                                    <c:out value="${monitoring.brokerReply}"/>
                                                </p>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="broker-response-card waiting">
                                                <div class="waiting-reply-icon">
                                                    <i class="fa-regular fa-comments"></i>
                                                </div>
                                                <div>
                                                    <strong>รอการตอบกลับจากโบรกเกอร์</strong>
                                                    <p>โบรกเกอร์ยังไม่ได้ตอบกลับรายงานปัญหานี้</p>
                                                </div>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                            </div>
                        </div>

                    </article>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state-box compact">
                <div class="empty-icon">
                    <i class="fa-solid fa-shield-halved"></i>
                </div>
                <h3>ยังไม่มีการรายงานปัญหา</h3>
                <p>เมื่อพบโรค แมลง หรือความผิดปกติของแปลง ให้กด “แจ้งปัญหาใหม่” ที่ด้านบน</p>
            </div>
        </c:otherwise>
    </c:choose>

</div>
		
		    </article>
		
		</section>

        <section class="tab-pane fade ${activeTab eq 'requisition' ? 'show active' : ''}" id="requisition-pane">
            <c:if test="${not empty requisitionSuccess}">
                <div class="page-message success">
                    <i class="fa-solid fa-circle-check"></i> <c:out value="${requisitionSuccess}"/>
                </div>
            </c:if>

            <article class="content-card requisition-section">
                <div class="requisition-section-header">
                    <div class="section-heading-large no-margin">
                        <div class="section-heading-icon orange">
                            <i class="fa-solid fa-file-circle-plus"></i>
                        </div>
                        <div>
                            <span class="section-eyebrow">ITEM REQUISITION</span>
                            <h2>ใบเบิกยาและสารเคมี</h2>
                            <p>จัดการแบบร่าง ส่งใบเบิก และติดตามผลการอนุมัติภายในรอบนี้</p>
                        </div>
                    </div>

					<c:choose>
					
					    <c:when test="${canCreateRequisition}">
					
					        <a href="${pageContext.request.contextPath}/farmer/requisition/add?registerId=${register.registerId}&returnCycleId=${cycle.cyleId}"
					           class="requisition-add-btn">
					
					            <i class="fa-solid fa-plus"></i>
					
					            เพิ่มใบเบิก
					
					        </a>
					
					    </c:when>
					
					
					    <c:when test="${not hasMonthlyQuota}">
					
					        <span class="requisition-add-disabled">
					
					            <i class="fa-solid fa-lock"></i>
					
					            ใช้สิทธิ์ครบ
					            ${requisitionMonthlyLimit}
					            ครั้งแล้ว
					
					        </span>
					
					    </c:when>
					
					
					    <c:otherwise>
					
					        <span class="requisition-add-disabled">
					
					            <i class="fa-solid fa-lock"></i>
					
					            ไม่สามารถเพิ่มใบเบิกได้
					
					        </span>
					
					    </c:otherwise>
					
					</c:choose>
                </div>
                <!-- =========================================================
				     MONTHLY REQUISITION QUOTA
				========================================================= -->
				
				<div class="requisition-quota-card">
				
				    <div class="quota-info">
				
				        <div class="quota-icon">
				
				            <i class="fa-solid fa-ticket"></i>
				
				        </div>
				
				
				        <div>
				
				            <span class="quota-label">
				                สิทธิ์ใบเบิกประจำเดือน
				            </span>
				
				            <strong>
				                ใช้แล้ว
				                ${requisitionMonthlyUsed}
				                /
				                ${requisitionMonthlyLimit}
				                ครั้ง
				            </strong>
				
				            <small>
				                ใบที่ส่งให้โบรกเกอร์พิจารณาแล้วจะใช้สิทธิ์ทันที
				                และหากไม่อนุมัติจะไม่คืนสิทธิ์
				            </small>
				
				        </div>
				
				    </div>
				
				
				    <div class="quota-remaining">
				
				        <span>
				            คงเหลือ
				        </span>
				
				        <strong>
				            ${requisitionMonthlyRemaining}
				        </strong>
				
				        <small>
				            ครั้ง
				        </small>
				
				    </div>
				
				</div>
				<c:if test="${not hasMonthlyQuota}">
				
				    <div class="requisition-quota-warning">
				
				        <i class="fa-solid fa-circle-exclamation"></i>
				
				        <div>
				
				            <strong>
				                ใช้สิทธิ์ใบเบิกครบ
				                ${requisitionMonthlyLimit}
				                ครั้งในเดือนนี้แล้ว
				            </strong>
				
				            <span>
				                สามารถส่งใบเบิกใหม่ได้อีกครั้งในเดือนถัดไป
				            </span>
				
				        </div>
				
				    </div>
				
				</c:if>

                <div class="requisition-history-heading">
                    <div>
                        <h3><i class="fa-solid fa-clock-rotate-left"></i> รายการและประวัติใบเบิก</h3>
                        <p>ตรวจสอบใบเบิกแบบร่าง รายการที่ส่งแล้ว และผลการอนุมัติจากโบรกเกอร์</p>
                    </div>
                </div>

                <form method="get" action="${pageContext.request.contextPath}/farmer/registered-cycle/detail/${cycle.cyleId}" class="requisition-filter">
                    <input type="hidden" name="tab" value="requisition">
                    <div class="requisition-filter-field">
                        <label for="requisitionStatus">แสดงตามสถานะ</label>
                        <select id="requisitionStatus" name="requisitionStatus" onchange="this.form.submit()">
                            <option value="">ทุกสถานะ</option>
                            <option value="DRAFT" ${selectedRequisitionStatus eq 'DRAFT' ? 'selected' : ''}>แบบร่าง</option>
                            <option value="SUBMITTED" ${selectedRequisitionStatus eq 'SUBMITTED' ? 'selected' : ''}>รอพิจารณา</option>
                            <option value="APPROVED" ${selectedRequisitionStatus eq 'APPROVED' ? 'selected' : ''}>อนุมัติแล้ว</option>
                            <option value="REJECTED" ${selectedRequisitionStatus eq 'REJECTED' ? 'selected' : ''}>ไม่อนุมัติ</option>
                        </select>
                    </div>
                    <span class="requisition-result-count">
                        พบ <strong>${requisitions.size()}</strong> รายการ
                    </span>
                </form>

                <c:choose>
                    <c:when test="${not empty requisitions}">
                        <div class="cycle-requisition-list">
                            <c:forEach items="${requisitions}" var="req">
                                <article class="cycle-requisition-card">
                                    <div class="requisition-card-main">
                                        <div class="requisition-card-icon">
                                            <i class="fa-solid fa-file-lines"></i>
                                        </div>
                                        <div class="requisition-card-info">
                                            <div class="requisition-title-row">
                                                <h3>REQ${req.requisitionId}</h3>
                                                <c:choose>
                                                    <c:when test="${req.status eq 'DRAFT'}">
                                                        <span class="req-status draft">แบบร่าง</span>
                                                    </c:when>
                                                    <c:when test="${req.status eq 'SUBMITTED'}">
                                                        <span class="req-status submitted">รอพิจารณา</span>
                                                    </c:when>
                                                    <c:when test="${req.status eq 'APPROVED'}">
                                                        <span class="req-status approved">อนุมัติแล้ว</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="req-status rejected">ไม่อนุมัติ</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="requisition-card-meta">
                                                <span><i class="fa-regular fa-calendar"></i> วันที่ส่งใบเบิก: <c:choose><c:when test="${not empty req.submitDate}"><time class="js-thai-date" data-date="${req.submitDate}"><c:out value="${req.submitDate}"/></time></c:when><c:otherwise>ยังไม่ส่ง</c:otherwise></c:choose></span>

                                                <span><i class="fa-solid fa-box"></i> ${req.details.size()} รายการ</span>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="requisition-card-actions">
                                        <a href="${pageContext.request.contextPath}/farmer/requisition/${req.requisitionId}" class="req-btn view">
                                            <i class="fa-regular fa-eye"></i> รายละเอียด
                                        </a>

                                        <c:if test="${req.status eq 'DRAFT'}">
                                            <a href="${pageContext.request.contextPath}/farmer/requisition/edit/${req.requisitionId}" class="req-btn edit">
                                                <i class="fa-solid fa-pen"></i> แก้ไข
                                            </a>

                                            <form method="post" action="${pageContext.request.contextPath}/farmer/requisition/submit/${req.requisitionId}"
                                                  class="js-requisition-submit-form"
                                                  data-requisition-id="${req.requisitionId}"
                                                  data-item-count="${req.details.size()}">
                                                <input type="hidden" name="returnCycleId" value="${cycle.cyleId}">
                                                <button type="submit" class="req-btn submit">
                                                    <i class="fa-solid fa-paper-plane"></i> ส่ง
                                                </button>
                                            </form>

                                            <form method="post" action="${pageContext.request.contextPath}/farmer/requisition/delete/${req.requisitionId}"
                                                  onsubmit="return confirm('ยืนยันการลบแบบร่างใบเบิกนี้หรือไม่?');">
                                                <input type="hidden" name="returnCycleId" value="${cycle.cyleId}">
                                                <button type="submit" class="req-btn delete">
                                                    <i class="fa-solid fa-trash-can"></i> ลบ
                                                </button>
                                            </form>
                                        </c:if>
                                    </div>
                                </article>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="requisition-empty-state">
                            <div class="requisition-empty-icon">
                                <i class="fa-solid fa-file-circle-xmark"></i>
                            </div>
                            <h3>ยังไม่มีรายการใบเบิกในรอบนี้</h3>
                            <p>รายการที่สร้างและส่งให้โบรกเกอร์จะปรากฏที่นี่ เลือก “เพิ่มใบเบิก” ด้านบนเพื่อเริ่มต้น</p>
                        </div>
                    </c:otherwise>
                </c:choose>

                <c:if test="${not canCreateRequisition}">
                    <div class="requisition-lock-note">
                        <i class="fa-solid fa-circle-info"></i>
                        <span>การสร้างใบเบิกเปิดเฉพาะรอบที่ได้รับอนุมัติและมีสถานะกำลังดำเนินการ</span>
                    </div>
                </c:if>
            </article>
        </section>

        <%-- TAB 4: CURRENT FARMER FINANCIAL PERFORMANCE --%>
        <section class="tab-pane fade ${activeTab eq 'performance' ? 'show active' : ''}"
                 id="performance-pane" role="tabpanel" aria-labelledby="performance-tab">
            <%-- Prefer the full, unfiltered requisition list from Controller.
                 If Controller has not added it yet, use the visible requisitions list.
                 Keep the APPROVED status check in both the total and detail table. --%>
            <c:set var="costRequisitions" value="${not empty allRequisitions ? allRequisitions : requisitions}"/>
            <%-- Keep summary cost identical to the detailed rows, including initial inputs
                 before the first purchase. Do not treat registration approval as actual
                 evidence of physical handover. --%>
            <c:set var="currentDisplayCost" value="${0}"/>
            <c:if test="${not empty initialAllocation and not empty initialAllocation.details}">
                <c:forEach items="${initialAllocation.details}" var="sumInitialDetail">
                    <c:set var="currentDisplayCost"
                           value="${currentDisplayCost + (empty sumInitialDetail.totalPrice ? 0 : sumInitialDetail.totalPrice)}"/>
                </c:forEach>
            </c:if>
            <c:forEach items="${costRequisitions}" var="sumApprovedReq">
                <c:if test="${sumApprovedReq.status eq 'APPROVED' and not empty sumApprovedReq.details}">
                    <c:forEach items="${sumApprovedReq.details}" var="sumApprovedDetail">
                        <c:set var="currentDisplayCost"
                               value="${currentDisplayCost + (empty sumApprovedDetail.totalPrice ? 0 : sumApprovedDetail.totalPrice)}"/>
                    </c:forEach>
                </c:if>
            </c:forEach>
            <c:set var="currentDisplayNetIncome"
                   value="${hasPurchaseData ? ((empty currentRevenue ? 0 : currentRevenue) - currentDisplayCost) : 0}"/>

            <article class="content-card current-finance-intro">
                <div class="section-heading-large">
                    <div class="section-heading-icon green"><i class="fa-solid fa-chart-line"></i></div>
                    <div>
                        <span class="section-eyebrow">CURRENT PERFORMANCE</span>
                        <h2>ผลประกอบการปัจจุบัน</h2>
                        <p>สรุปรายรับจากการขายผลผลิตให้โบรกเกอร์ ต้นทุนปัจจัยการผลิต และรายได้สุทธิของเกษตรกร</p>
                    </div>
                </div>
                <div class="current-finance-metrics">
                    <div class="current-finance-metric revenue">
                        <span><i class="fa-solid fa-hand-holding-dollar"></i> รายรับจากการขายผลผลิต</span>
                        <strong>฿<fmt:formatNumber value="${empty currentRevenue ? 0 : currentRevenue}" pattern="#,##0.00"/></strong>
                        <small>ยอดเงินจากการรับซื้อผลผลิตที่บันทึกแล้ว</small>
                    </div>
                    <div class="current-finance-metric cost">
                        <span><i class="fa-solid fa-boxes-stacked"></i> ต้นทุนรวม</span>
                        <strong>฿<fmt:formatNumber value="${currentDisplayCost}" pattern="#,##0.00"/></strong>
                        <small>รวมรายการหัวพันธุ์ ปุ๋ย และใบเบิกที่อนุมัติแล้ว</small>
                    </div>
                    <div class="current-finance-metric net">
                        <span><i class="fa-solid fa-wallet"></i> รายได้สุทธิ</span>
                        <strong class="${currentDisplayNetIncome lt 0 ? 'is-negative' : ''}">฿<fmt:formatNumber value="${currentDisplayNetIncome}" pattern="#,##0.00"/></strong>
                        <small>รายรับหักต้นทุน เมื่อมีการรับซื้อแล้ว</small>
                    </div>
                </div>
            </article>

            <article class="content-card current-finance-purchases">
                <div class="section-heading-large">
                    <div class="section-heading-icon blue"><i class="fa-solid fa-scale-balanced"></i></div>
                    <div>
                        <h2>รายละเอียดการขายผลผลิต (ณ ปัจจุบัน)</h2>
                        <p>รายการรับซื้อจากเกษตรกรที่โบรกเกอร์บันทึกแล้ว</p>
                    </div>
                    <span class="current-finance-count">${not empty currentPerformance and not empty currentPerformance.purchases ? currentPerformance.purchases.size() : 0} รายการ</span>
                </div>
                <c:choose>
                    <c:when test="${hasPurchaseData}">
                        <div class="current-finance-table-wrap">
                            <table class="current-finance-table">
                                <thead><tr>
                                    <th>ครั้งที่</th><th>วันที่รับซื้อ</th>
                                    <th class="num">ผลผลิตทั้งหมด (กก.)</th>
                                    <th class="num">คัดทิ้ง (กก.)</th>
                                    <th class="num">รับซื้อสุทธิ (กก.)</th>
                                    <th class="num">ยอดขาย (บาท)</th>
                                </tr></thead>
                                <tbody>
                                    <c:forEach items="${currentPerformance.purchases}" var="purchase" varStatus="st">
                                        <tr>
                                            <td><span class="current-finance-row-index">${st.count}</span></td>
                                            <td><time class="js-thai-date" data-date="${purchase.purchaseDate}"><c:out value="${purchase.purchaseDate}"/></time></td>
                                            <td class="num"><fmt:formatNumber value="${purchase.quantity}" pattern="#,##0.00"/></td>
                                            <td class="num muted"><fmt:formatNumber value="${purchase.wasteQuantity}" pattern="#,##0.00"/></td>
                                            <td class="num emphasis"><fmt:formatNumber value="${purchase.netQuantity}" pattern="#,##0.00"/></td>
                                            <td class="num money">฿<fmt:formatNumber value="${purchase.totalPrice}" pattern="#,##0.00"/></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                                <tfoot><tr>
                                    <td colspan="2">รวม</td>
                                    <td class="num"><fmt:formatNumber value="${currentPerformance.totalGrossQuantity}" pattern="#,##0.00"/></td>
                                    <td class="num"><fmt:formatNumber value="${currentPerformance.totalWasteQuantity}" pattern="#,##0.00"/></td>
                                    <td class="num"><fmt:formatNumber value="${currentPerformance.totalNetQuantity}" pattern="#,##0.00"/></td>
                                    <td class="num money">฿<fmt:formatNumber value="${currentRevenue}" pattern="#,##0.00"/></td>
                                </tr></tfoot>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="current-finance-empty"><i class="fa-solid fa-truck-ramp-box"></i><strong>ยังไม่มีข้อมูลการรับซื้อผลผลิต</strong><p>เมื่อโบรกเกอร์บันทึกรับซื้อผลผลิตแล้ว รายการจะปรากฏที่นี่</p></div>
                    </c:otherwise>
                </c:choose>
            </article>

            <article class="content-card current-finance-costs">
                <div class="section-heading-large">
                    <div class="section-heading-icon orange"><i class="fa-solid fa-file-invoice-dollar"></i></div>
                    <div>
                        <h2>ต้นทุนปัจจัยการผลิตและใบเบิก (ณ ปัจจุบัน)</h2>
                        <p>รายการหัวพันธุ์ ปุ๋ย และสารเคมีจากใบเบิกที่อนุมัติแล้ว แสดงรวมในตารางเดียว</p>
                    </div>
                </div>

                <%-- ตรวจว่ามีต้นทุนอย่างน้อยหนึ่งรายการ ก่อนแสดงตารางรวม --%>
                <c:set var="hasAnyCurrentCosts" value="${not empty initialAllocation and not empty initialAllocation.details}"/>
                <c:forEach items="${costRequisitions}" var="checkCostReq">
                    <c:if test="${checkCostReq.status eq 'APPROVED' and not empty checkCostReq.details}">
                        <c:set var="hasAnyCurrentCosts" value="true"/>
                    </c:if>
                </c:forEach>

                <c:choose>
                    <c:when test="${hasAnyCurrentCosts}">
                        <div class="current-finance-table-wrap">
                            <table class="current-finance-table current-unified-cost-table">
                                <thead>
                                    <tr>
                                        <th>รายการ</th>
                                        <th>วันที่อ้างอิง / วันที่ส่งใบเบิก</th>
                                        <th class="num">จำนวน</th>
                                        <th class="num">ราคาต่อหน่วย</th>
                                        <th class="num">ราคารวม</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%-- หัวพันธุ์และปุ๋ยที่ได้รับ: ใช้วันอนุมัติเข้าร่วมเป็นวันอ้างอิง --%>
                                    <c:if test="${not empty initialAllocation and not empty initialAllocation.details}">
                                        <c:forEach items="${initialAllocation.details}" var="detail">
                                            <tr>
                                                <td>
                                                    <strong class="current-unified-cost-name"><c:out value="${detail.item.itemName}"/></strong>
                                                    <small class="current-unified-cost-type is-initial">
                                                        <i class="fa-solid fa-seedling" aria-hidden="true"></i>
                                                        ${detail.item.itemType eq 'SEED' ? 'หัวพันธุ์' : 'ปุ๋ย'}
                                                    </small>
                                                </td>
                                                <td class="current-cost-date-cell">
                                                    <c:choose>
                                                        <c:when test="${not empty register.approvedDate}">
                                                            <time class="js-thai-date" data-date="${register.approvedDate}"><c:out value="${register.approvedDate}"/></time>
                                                        </c:when>
                                                        <c:otherwise><span class="current-cost-date-missing">ยังไม่ระบุวันที่</span></c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="num"><fmt:formatNumber value="${detail.qty}" pattern="#,##0.##"/> <c:out value="${detail.item.unit}"/></td>
                                                <td class="num">฿<fmt:formatNumber value="${detail.unitPrice}" pattern="#,##0.00"/></td>
                                                <td class="num money">฿<fmt:formatNumber value="${detail.totalPrice}" pattern="#,##0.00"/></td>
                                            </tr>
                                        </c:forEach>
                                    </c:if>

                                    <%-- ใบเบิกเพิ่มเติม: เฉพาะ APPROVED และใช้วันที่ส่งใบเบิกจริง --%>
                                    <c:forEach items="${costRequisitions}" var="costReq">
                                        <c:if test="${costReq.status eq 'APPROVED' and not empty costReq.details}">
                                            <c:forEach items="${costReq.details}" var="detail">
                                                <tr>
                                                    <td>
                                                        <strong class="current-unified-cost-name"><c:out value="${detail.item.itemName}"/></strong>
                                                        <small class="current-unified-cost-type is-additional">
                                                            <i class="fa-solid fa-file-circle-check" aria-hidden="true"></i>
                                                            ใบเบิก REQ${costReq.requisitionId}
                                                        </small>
                                                    </td>
                                                    <td class="current-cost-date-cell">
                                                        <c:choose>
                                                            <c:when test="${not empty costReq.submitDate}">
                                                                <time class="js-thai-date" data-date="${costReq.submitDate}"><c:out value="${costReq.submitDate}"/></time>
                                                                
                                                            </c:when>
                                                            <c:otherwise><span class="current-cost-date-missing">ยังไม่มีวันที่ส่งใบเบิก</span></c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="num"><fmt:formatNumber value="${detail.qty}" pattern="#,##0.##"/> <c:out value="${detail.item.unit}"/></td>
                                                    <td class="num">฿<fmt:formatNumber value="${detail.unitPrice}" pattern="#,##0.00"/></td>
                                                    <td class="num money">฿<fmt:formatNumber value="${detail.totalPrice}" pattern="#,##0.00"/></td>
                                                </tr>
                                            </c:forEach>
                                        </c:if>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="current-finance-empty">
                            <i class="fa-solid fa-box-open"></i>
                            <strong>ยังไม่มีรายการต้นทุน</strong>
                            <p>เมื่อได้รับปัจจัยการผลิตหรือมีใบเบิกได้รับอนุมัติ รายการจะแสดงที่นี่</p>
                        </div>
                    </c:otherwise>
                </c:choose>
                <div class="current-cost-grand-total">
                    <span>ต้นทุนรวม ณ ปัจจุบัน (หัวพันธุ์ + ปุ๋ย + ใบเบิกที่อนุมัติ)</span>
                    <strong>฿<fmt:formatNumber value="${currentDisplayCost}" pattern="#,##0.00"/></strong>
                </div>
            </article>
        </section>
        </c:if>

    </div>

        <%-- Report creation stays separate from history UI: an accessible Bootstrap popup. --%>
        <c:if test="${canReportProblem}">
            <div class="modal fade" id="monitoringModal" tabindex="-1"
                 aria-labelledby="problemFormTitle" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-lg problem-modal-dialog">
                    <div class="modal-content progress-modal problem-modal-content">
                        <div class="modal-header progress-modal-header problem-modal-heading">
                            <div>
                                <span class="modal-period">รายงานปัญหาครั้งที่ ${nextReportNumber}</span>
                                <h2 class="modal-title" id="problemFormTitle">
                                    <i class="fa-solid fa-triangle-exclamation"></i> แจ้งปัญหาแปลง
                                </h2>
                                <p>บันทึกปัญหาที่พบและแนบรูปภาพเพื่อให้โบรกเกอร์ตรวจสอบ</p>
                            </div>
                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                                    aria-label="ปิดหน้าต่างแจ้งปัญหา"></button>
                        </div>
<form method="post" 
                      action="${pageContext.request.contextPath}/farmer/crop-monitoring/save" 
                      enctype="multipart/form-data">

                    <input type="hidden" name="registerId" value="${register.registerId}">

                    <div class="modal-body problem-form-body progress-form">

                        <!-- =========================================
                             FIELD CONDITION
                        ========================================== -->
                        <section class="progress-form-section">
                            <div class="form-section-heading">
                                <span>1</span>
                                <div>
                                    <strong>สภาพแปลงขณะพบปัญหา</strong>
                                    <p>เลือกสภาพพื้นที่ในขณะที่พบปัญหา</p>
                                </div>
                            </div>

                            <select name="fieldCondition" class="progress-select" required>
                                <option value="">-- เลือกสภาพแปลง --</option>
                                <option value="NORMAL">สภาพแปลงปกติ</option>
                                <option value="DRY">ค่อนข้างแห้ง</option>
                                <option value="WET">ชื้นมาก / มีน้ำขัง</option>
                                <option value="WEED">มีวัชพืชมาก</option>
                            </select>
                        </section>

                        <!-- =========================================
                             PROBLEM TYPE
                        ========================================== -->
                        <section class="progress-form-section">
                            <div class="form-section-heading">
                                <span>2</span>
                                <div>
                                    <strong>ปัญหาที่พบ</strong>
                                    <p>เลือกปัญหาหลักที่ต้องการแจ้ง</p>
                                </div>
                            </div>

                            <select name="problemType" id="problemType" class="progress-select" required>
                                <option value="">-- เลือกปัญหาที่ต้องการแจ้ง --</option>

                                <optgroup label="โรคพืช">
                                    <option value="LATE_BLIGHT">โรคใบไหม้</option>
                                    <option value="EARLY_BLIGHT">โรคใบจุด / ใบไหม้ระยะแรก</option>
                                    <option value="BACTERIAL_WILT">โรคเหี่ยวจากแบคทีเรีย</option>
                                    <option value="VIRUS">อาการคล้ายโรคไวรัส</option>
                                    <option value="ROT">โรคเน่า</option>
                                </optgroup>

                                <optgroup label="แมลงศัตรูพืช">
                                    <option value="APHID">เพลี้ยอ่อน</option>
                                    <option value="BEETLE">ด้วง / แมลงกัดกิน</option>
                                    <option value="CATERPILLAR">หนอนกัดกินใบ</option>
                                    <option value="OTHER_PEST">แมลงศัตรูพืชอื่น ๆ</option>
                                </optgroup>

                                <optgroup label="สภาพแวดล้อมและความผิดปกติ">
                                    <option value="LACK_WATER">ขาดน้ำ</option>
                                    <option value="TOO_WET">น้ำมาก / ดินแฉะ</option>
                                    <option value="WEED_PROBLEM">ปัญหาวัชพืช</option>
                                    <option value="YELLOW_LEAF">ใบเหลือง</option>
                                    <option value="WILTING">ต้นเหี่ยว</option>
                                    <option value="UNEVEN_GROWTH">การเจริญเติบโตไม่สม่ำเสมอ</option>
                                </optgroup>

                                <option value="OTHER">ปัญหาอื่น ๆ</option>
                            </select>

                            <!-- OTHER -->
                            <div class="other-problem-box" id="otherProblemBox">
                                <label for="otherProblem">
                                    ระบุปัญหาอื่น <span>*</span>
                                </label>
                                <input type="text" 
                                       id="otherProblem" 
                                       name="otherProblem" 
                                       class="progress-input" 
                                       maxlength="150" 
                                       placeholder="อธิบายปัญหาที่พบ">
                            </div>
                        </section>

                        <!-- =========================================
                             NOTE
                        ========================================== -->
                        <section class="progress-form-section">
                            <div class="form-section-heading">
                                <span>3</span>
                                <div>
                                    <strong>รายละเอียดเพิ่มเติม</strong>
                                    <p>อธิบายอาการหรือข้อมูลที่ช่วยให้โบรกเกอร์เข้าใจปัญหา</p>
                                </div>
                            </div>

                            <textarea name="note" 
                                      class="progress-textarea" 
                                      maxlength="500" 
                                      rows="4" 
                                      placeholder="เช่น เริ่มพบอาการเมื่อ 2 วันที่แล้ว พบมากบริเวณกลางแปลง..."></textarea>
                        </section>

                        <!-- =========================================
                             IMAGES
                        ========================================== -->
                        <section class="progress-form-section">
                            <div class="form-section-heading">
                                <span>4</span>
                                <div>
                                    <strong>รูปภาพประกอบปัญหา</strong>
                                    <p>แนบอย่างน้อย 1 รูป สูงสุด 5 รูป</p>
                                </div>
                            </div>

                            <label for="monitoringImages" class="modern-upload-box">
                                <div class="modern-upload-icon">
                                    <i class="fa-solid fa-camera"></i>
                                </div>
                                <div class="modern-upload-text">
                                    <strong>เลือกรูปภาพปัญหา</strong>
                                    <span>รูปแปลง ต้นพืช ใบ หรือบริเวณที่พบปัญหา</span>
                                    <small>JPG / JPEG / PNG</small>
                                </div>
                                <div class="modern-upload-button">
                                    <i class="fa-solid fa-plus"></i> เลือกรูป
                                </div>
                                <input type="file" 
                                       id="monitoringImages" 
                                       name="images" 
                                       accept="image/jpeg,image/png" 
                                       multiple 
                                       required>
                            </label>

                            <div class="upload-selected-bar" id="uploadSelectedBar">
                                <span>
                                    <i class="fa-regular fa-images"></i> เลือกแล้ว 
                                    <strong id="selectedImageCount">0</strong> / 5 รูป
                                </span>
                                <button type="button" id="clearImagesButton">
                                    <i class="fa-solid fa-trash-can"></i> ล้างรูป
                                </button>
                            </div>

                            <div class="modern-upload-preview" id="monitoringPreview"></div>
                        </section>

                    </div>

                    <!-- =================================================
                         FOOTER
                    ================================================== -->
                    <div class="modal-footer problem-form-footer">
                        <button type="button" class="progress-cancel problem-cancel" data-bs-dismiss="modal">ยกเลิก</button>
                        <button type="submit" class="progress-submit">
                            <i class="fa-solid fa-paper-plane"></i> ส่งรายงานปัญหา
                        </button>
                    </div>

                </form>
                    </div>
                </div>
            </div>
        </c:if>
</main>



<div id="imageViewer"
     class="image-viewer">

    <button
        type="button"
        class="viewer-close"
        onclick="closeGallery()"
        title="ปิด">

        <i class="fa-solid fa-xmark"></i>

    </button>

    <button
        type="button"
        class="viewer-arrow left"
        onclick="prevImage()"
        title="รูปก่อนหน้า">

        <i class="fa-solid fa-chevron-left"></i>

    </button>

    <div class="viewer-content">


        <img
            id="viewerImage"
            src=""
            alt="ภาพขยาย">


        <div
            id="imageCounter"
            class="image-counter">

            1 / 1

        </div>


    </div>

    <button
        type="button"
        class="viewer-arrow right"
        onclick="nextImage()"
        title="รูปถัดไป">

        <i class="fa-solid fa-chevron-right"></i>

    </button>


</div>

<!-- REQUISITION SUBMISSION CONFIRMATION: แสดงก่อนส่งแบบร่างไปโบรกเกอร์ -->
<div class="modal fade" id="requisitionSubmitConfirmModal" tabindex="-1"
     aria-labelledby="requisitionSubmitConfirmTitle" aria-describedby="rahJ91ZuNL8Y2px8iYciYeHN8sfSh5eXH8"
     aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered req-confirm-dialog">
        <div class="modal-content req-confirm-content">
            <div class="req-confirm-heading">
                <div class="req-confirm-icon" aria-hidden="true">
                    <i class="fa-solid fa-paper-plane"></i>
                </div>
                <div class="req-confirm-heading-text">
                    <span class="req-confirm-eyebrow">CONFIRM REQUISITION</span>
                    <h2 id="requisitionSubmitConfirmTitle">ยืนยันการส่งใบเบิก</h2>
                    <p id="rahJ91ZuNL8Y2px8iYciYeHN8sfSh5eXH8">ตรวจสอบข้อมูลก่อนส่งให้โบรกเกอร์พิจารณา</p>
                </div>
                <button type="button" class="req-confirm-close" data-bs-dismiss="modal" aria-label="ปิดหน้าต่าง">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <div class="req-confirm-body">
                <div class="req-confirm-summary">
                    <span class="req-confirm-summary-label">ใบเบิกที่กำลังจะส่ง</span>
                    <strong id="reqConfirmCode">REQ–</strong>
                    <span id="reqConfirmItems" class="req-confirm-summary-items">รายการปัจจัยการผลิต</span>
                </div>

                <div class="req-confirm-info">
                    <i class="fa-solid fa-circle-info" aria-hidden="true"></i>
                    <div>
                        <strong>โปรดตรวจสอบรายการให้ครบถ้วน</strong>
                        <p>หลังส่งใบเบิกแล้ว ระบบจะส่งให้โบรกเกอร์พิจารณา และไม่สามารถแก้ไขแบบร่างนี้ได้</p>
                    </div>
                </div>
                <div class="req-confirm-quota-note">
                    <i class="fa-solid fa-triangle-exclamation" aria-hidden="true"></i>
                    <span>การส่งใบเบิกจะใช้สิทธิ์ประจำเดือนทันที หากไม่อนุมัติจะไม่ได้สิทธิ์คืน</span>
                </div>
            </div>

            <div class="req-confirm-actions">
                <button type="button" class="req-confirm-cancel" data-bs-dismiss="modal">
                    ยกเลิก
                </button>
                <button type="button" class="req-confirm-send" id="confirahJ91ZuNL8Y2px8iYciYeHN8sfSh5eXH8">
                    <i class="fa-solid fa-paper-plane"></i>
                    ยืนยันส่งใบเบิก
                </button>
            </div>
        </div>
    </div>
</div>

<!-- =========================================================
    BOOTSTRAP SCRIPT
========================================================= -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- CONFIRM ONLY DRAFT REQUISITION SUBMISSION; retain original POST routes and hidden fields -->
<script>
document.addEventListener("DOMContentLoaded", function () {
    const modalElement = document.getElementById("requisitionSubmitConfirmModal");
    const confirmButton = document.getElementById("confirahJ91ZuNL8Y2px8iYciYeHN8sfSh5eXH8");
    const reqCode = document.getElementById("reqConfirmCode");
    const reqItems = document.getElementById("reqConfirmItems");
    let pendingForm = null;
    let sending = false;

    document.querySelectorAll(".js-requisition-submit-form").forEach(function (form) {
        form.addEventListener("submit", function (event) {
            if (!modalElement || !confirmButton || !window.bootstrap || !window.bootstrap.Modal) {
                if (!window.confirm("ยืนยันส่งใบเบิกนี้ให้โบรกเกอร์พิจารณาหรือไม่?")) {
                    event.preventDefault();
                }
                return;
            }

            event.preventDefault();
            if (sending) return;
            pendingForm = form;
            if (reqCode) {
                reqCode.textContent = "REQ" + (form.dataset.requisitionId || "");
            }
            if (reqItems) {
                reqItems.textContent = (form.dataset.itemCount || "0") + " รายการปัจจัยการผลิต";
            }
            window.bootstrap.Modal.getOrCreateInstance(modalElement).show();
        });
    });

    if (confirmButton) {
        confirmButton.addEventListener("click", function () {
            if (!pendingForm || sending) return;
            sending = true;
            confirmButton.disabled = true;
            confirmButton.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> กำลังส่งใบเบิก...';
            // ใช้ฟอร์ม POST เดิม ส่งโดยตรงโดยไม่เปิด Popup ซ้ำ
            HTMLFormElement.prototype.submit.call(pendingForm);
        });
    }

    if (modalElement) {
        modalElement.addEventListener("hidden.bs.modal", function () {
            if (sending) return;
            pendingForm = null;
        });
    }
});
</script>

<!-- =========================================================
    PAGE SCRIPT
========================================================= -->
<script>
document.addEventListener("DOMContentLoaded", function () {
    /* OTHER PROBLEM */
    const problemType = document.getElementById("problemType");
    const otherProblemBox = document.getElementById("otherProblemBox");
    const otherProblem = document.getElementById("otherProblem");

    function updateOtherProblem() {
        if (!problemType || !otherProblemBox || !otherProblem) {
            return;
        }
        const isOther = problemType.value === "OTHER";
        otherProblemBox.classList.toggle("show", isOther);
        otherProblem.required = isOther;
        if (!isOther) {
            otherProblem.value = "";
        }
    }

    if (problemType) {
        problemType.addEventListener("change", updateOtherProblem);
        updateOtherProblem();
    }

    /* IMAGE INPUT */
    const imageInput = document.getElementById("monitoringImages");
    const preview = document.getElementById("monitoringPreview");
    const selectedBar = document.getElementById("uploadSelectedBar");
    const selectedCount = document.getElementById("selectedImageCount");
    const clearButton = document.getElementById("clearImagesButton");

    function clearImages() {
        if (imageInput) { imageInput.value = ""; }
        if (preview) { preview.innerHTML = ""; }
        if (selectedCount) { selectedCount.textContent = "0"; }
        if (selectedBar) { selectedBar.classList.remove("show"); }
    }

    if (clearButton) {
        clearButton.addEventListener("click", clearImages);
    }

    if (imageInput) {
        imageInput.addEventListener("change", function () {
            const files = Array.from(imageInput.files || []);

            if (files.length > 5) {
                alert("สามารถแนบรูปได้สูงสุด 5 รูป");
                clearImages();
                return;
            }

            if (preview) { preview.innerHTML = ""; }
            if (selectedCount) { selectedCount.textContent = files.length; }
            if (selectedBar) { selectedBar.classList.toggle("show", files.length > 0); }

            files.forEach(function (file, index) {
                if (!file.type.startsWith("image/")) {
                    return;
                }

                const reader = new FileReader();
                reader.onload = function (event) {
                    if (!preview) { return; }

                    const card = document.createElement("div");
                    card.className = "upload-preview-card";

                    const img = document.createElement("img");
                    img.src = event.target.result;
                    img.alt = "รูปแปลง " + (index + 1);

                    const number = document.createElement("span");
                    number.className = "upload-preview-number";
                    number.textContent = index + 1;

                    card.appendChild(img);
                    card.appendChild(number);
                    preview.appendChild(card);
                };
                reader.readAsDataURL(file);
            });
        });
    }
});

/* =========================================================
IMAGE VIEWER
========================================================= */

let galleryImages = [];

let currentIndex = 0;



function openLandGallery(
 frontImage,
 backImage
) {

 galleryImages = [];


 /*
  * FRONT IMAGE
  */

 if (
     frontImage
     &&
     !frontImage.includes("null")
     &&
     !frontImage.includes("undefined")
     &&
     !frontImage.endsWith("/")
 ) {

     galleryImages.push(
         frontImage
     );
 }


 /*
  * BACK IMAGE
  */

 if (
     backImage
     &&
     !backImage.includes("null")
     &&
     !backImage.includes("undefined")
     &&
     !backImage.endsWith("/")
 ) {

     galleryImages.push(
         backImage
     );
 }


 /*
  * NO IMAGE
  */

 if (
     galleryImages.length === 0
 ) {

     alert(
         "ไม่พบรูปโฉนด"
     );

     return;
 }


 currentIndex = 0;


 showCurrentImage();


 document
     .getElementById(
         "imageViewer"
     )
     .style
     .display = "flex";
}

/* =========================================================
MONITORING GALLERIES
========================================================= */

const monitoringGalleries = {

 <c:forEach items="${monitorings}"
            var="monitoring"
            varStatus="monitoringStatus">

     "${monitoring.monitoringId}": [

         <c:forEach items="${monitoring.images}"
                    var="img"
                    varStatus="imgStatus">

             "${pageContext.request.contextPath}/uploads/monitoring/${img.imagePath}"${not imgStatus.last ? ',' : ''}

         </c:forEach>

     ]${not monitoringStatus.last ? ',' : ''}

 </c:forEach>

};


/* =========================================================
OPEN MONITORING GALLERY
========================================================= */

function openMonitoringGallery(
     monitoringId,
     imageIndex) {


 const images =
     monitoringGalleries[
         String(monitoringId)
     ];


 if (
     !images
     ||
     images.length === 0
 ) {

     alert(
         "ไม่พบรูปภาพของรายงานนี้"
     );

     return;
 }


 galleryImages =
     images;


 currentIndex =
     imageIndex || 0;


 showCurrentImage();


 document
     .getElementById(
         "imageViewer"
     )
     .style
     .display =
         "flex";
}

/* =========================================================
SHOW IMAGE
========================================================= */

function showCurrentImage() {

 document
     .getElementById(
         "viewerImage"
     )
     .src =
     galleryImages[
         currentIndex
     ];


 document
     .getElementById(
         "imageCounter"
     )
     .innerText =
     (currentIndex + 1)
     + " / "
     + galleryImages.length;
}



/* =========================================================
CLOSE
========================================================= */

function closeGallery() {

 document
     .getElementById(
         "imageViewer"
     )
     .style
     .display = "none";


 document
     .getElementById(
         "viewerImage"
     )
     .src = "";
}



/* =========================================================
NEXT
========================================================= */

function nextImage() {

 if (
     galleryImages.length === 0
 ) {

     return;
 }


 currentIndex =
     (
         currentIndex + 1
     )
     %
     galleryImages.length;


 showCurrentImage();
}



/* =========================================================
PREVIOUS
========================================================= */

function prevImage() {

 if (
     galleryImages.length === 0
 ) {

     return;
 }


 currentIndex =
     (
         currentIndex
         - 1
         + galleryImages.length
     )
     %
     galleryImages.length;


 showCurrentImage();
}



/* =========================================================
KEYBOARD
========================================================= */

document.addEventListener(
 "keydown",
 function (e) {


     const viewer =
         document.getElementById(
             "imageViewer"
         );


     if (
         viewer
         &&
         viewer.style.display === "flex"
     ) {


         if (
             e.key === "Escape"
         ) {

             closeGallery();
         }


         if (
             e.key === "ArrowRight"
         ) {

             nextImage();
         }


         if (
             e.key === "ArrowLeft"
         ) {

             prevImage();
         }

     }

 }
);

</script>


<script>
/* Thai Buddhist dates and inclusive duration for the overview stepper only. */
(function () {
    const months = ['ม.ค.','ก.พ.','มี.ค.','เม.ย.','พ.ค.','มิ.ย.','ก.ค.','ส.ค.','ก.ย.','ต.ค.','พ.ย.','ธ.ค.'];
    function parseDate(value) {
        const match = String(value || '').match(/^(\d{4})-(\d{2})-(\d{2})/);
        if (!match) return null;
        const y = Number(match[1]), m = Number(match[2]), d = Number(match[3]);
        const ms = Date.UTC(y, m - 1, d);
        const check = new Date(ms);
        if (check.getUTCFullYear() !== y || check.getUTCMonth() !== m - 1 || check.getUTCDate() !== d) return null;
        return {y, m, d, ms};
    }
    function formatThai(value) {
        const x = parseDate(value);
        if (!x) return value || 'ไม่ระบุ';
        return x.d + ' ' + months[x.m - 1] + ' ' + (x.y + 543);
    }
    function initialize() {
        const pane = document.getElementById('overview-pane');
        if (!pane) return;
        pane.querySelectorAll('.ov-thai-date').forEach(el => {
            const date = el.dataset.date;
            if (date) el.textContent = formatThai(date);
        });
        pane.querySelectorAll('.ov-stepper-days').forEach(el => {
            const start = parseDate(el.dataset.start);
            const end = parseDate(el.dataset.end);
            const target = el.querySelector('span');
            if (!target) return;

            el.classList.remove('is-invalid');

            if (!start || !end) {
                target.textContent = 'ยังไม่มีกำหนดระยะเวลาที่ถูกต้อง';
                return;
            }

            if (end.ms < start.ms) {
                target.textContent = 'วันที่สิ้นสุดต้องไม่ก่อนวันที่เริ่มต้น';
                el.classList.add('is-invalid');
                return;
            }

            // นับจำนวนวันตามปฏิทิน รวมวันเริ่มและสิ้นสุด
            const calendarDays =
                Math.floor((end.ms - start.ms) / 86400000) + 1;

            target.textContent =
                'รวม ' + calendarDays.toLocaleString('th-TH') +
                ' วันตามปฏิทิน (นับวันเริ่มต้นและวันสิ้นสุด)';
        });
    }
    if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', initialize);
    else initialize();
})();
</script>


<script>
/* Show a readable Thai date/time without interpreting a timezone-less LocalDateTime as UTC. */
document.addEventListener('DOMContentLoaded', function () {
    const thMonths = ['ม.ค.', 'ก.พ.', 'มี.ค.', 'เม.ย.', 'พ.ค.', 'มิ.ย.',
                      'ก.ค.', 'ส.ค.', 'ก.ย.', 'ต.ค.', 'พ.ย.', 'ธ.ค.'];
    document.querySelectorAll('.js-local-thai-datetime').forEach(function (el) {
        const raw = el.getAttribute('data-datetime') || '';
        const match = raw.match(/^(\d{4})-(\d{2})-(\d{2})[T ](\d{2}):(\d{2})/);
        if (!match) return;
        const month = Number(match[2]);
        if (month < 1 || month > 12) return;
        el.textContent = Number(match[3]) + ' ' + thMonths[month - 1] + ' ' +
            (Number(match[1]) + 543) + ' เวลา ' + match[4] + ':' + match[5] + ' น.';
    });

    // Preserve older links/bookmarks to the standalone problem page.
    if (new URLSearchParams(window.location.search).get('view') === 'create-problem') {
        const modalEl = document.getElementById('monitoringModal');
        if (modalEl && window.bootstrap && window.bootstrap.Modal) {
            window.bootstrap.Modal.getOrCreateInstance(modalEl).show();
        }
    }
});
</script>

<script>
/* ปี พ.ศ. สำหรับวันอนุมัติใบเบิกและวันรับซื้อ โดยไม่แปลงเขตเวลา */
document.addEventListener('DOMContentLoaded', function () {
    const months = ['ม.ค.', 'ก.พ.', 'มี.ค.', 'เม.ย.', 'พ.ค.', 'มิ.ย.',
                    'ก.ค.', 'ส.ค.', 'ก.ย.', 'ต.ค.', 'พ.ย.', 'ธ.ค.'];
    document.querySelectorAll('.js-thai-date').forEach(function (el) {
        const raw = el.getAttribute('data-date') || '';
        const m = raw.match(/^(\d{4})-(\d{2})-(\d{2})/);
        if (!m) return;
        const month = Number(m[2]);
        if (month < 1 || month > 12) return;
        el.textContent = Number(m[3]) + ' ' + months[month - 1] + ' ' + (Number(m[1]) + 543);
    });
});
</script>
</body>
</html>