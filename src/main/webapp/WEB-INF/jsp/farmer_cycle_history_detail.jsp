<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ประวัติรอบเพาะปลูก - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/farmer_navbar.css?v=2">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/farmer_cycle_history_detail.css?v=4">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/farmer_footer.css?v=1">

    <script defer
            src="${pageContext.request.contextPath}/js/farmer_navbar.js?v=2"></script>
</head>

<body>

<jsp:include page="/WEB-INF/jsp/fragments/farmer_navbar.jsp">
    <jsp:param name="activePage" value="registered-cycle"/>
</jsp:include>

<main class="page-container">

    <header class="page-header">
        <div class="header-left">

            <a href="${pageContext.request.contextPath}/farmer/registered-cycles?tab=history"
               class="back-btn"
               title="กลับไปประวัติรอบเพาะปลูก">
                <i class="fa-solid fa-arrow-left"></i>
            </a>

            <div class="header-icon-box">
                <i class="fa-solid fa-clock-rotate-left"></i>
            </div>

            <div class="header-text">
                <span class="sub-badge">CYCLE HISTORY</span>
                <h1>${cycle.cycleName}</h1>

                <div class="header-meta">
                    <span>
                        <i class="fa-solid fa-leaf"></i>
                        พันธุ์ <strong>${cycle.potatoType}</strong>
                    </span>

                    <span class="header-meta-dot"></span>

                    <span>
                        <i class="fa-solid fa-baht-sign"></i>
                        ราคารับซื้อ
                        <strong>
                            <fmt:formatNumber value="${cycle.purchasePrice}" pattern="#,##0.00"/>
                            บาท/กก.
                        </strong>
                    </span>
                </div>
            </div>
        </div>

        <div class="header-status-badge">
            <span class="badge-status-lg complete">
                <i class="fa-solid fa-circle-check"></i>
                รอบสิ้นสุดแล้ว
            </span>
        </div>
    </header>

    <section class="overview-summary-strip">
        <div class="overview-summary-item">
            <div class="summary-icon green"><i class="fa-regular fa-calendar-check"></i></div>
            <div><span>วันที่ลงทะเบียน</span><strong><time class="hc-thai-date" data-date="${register.registerDate}">${register.registerDate}</time></strong></div>
        </div>
        <div class="overview-summary-item">
            <div class="summary-icon blue"><i class="fa-solid fa-baht-sign"></i></div>
            <div><span>ราคารับซื้อผลผลิต</span><strong><fmt:formatNumber value="${cycle.purchasePrice}" pattern="#,##0.00"/> <small>บาท/กก.</small></strong></div>
        </div>
        <div class="overview-summary-item">
            <div class="summary-icon gold"><i class="fa-solid fa-seedling"></i></div>
            <div><span>พันธุ์หัวมันฝรั่ง</span><strong><c:out value="${cycle.potatoType}"/></strong></div>
        </div>
        <div class="overview-summary-item">
            <div class="summary-icon orange"><i class="fa-solid fa-file-circle-plus"></i></div>
            <div><span>ใบเบิกสารเคมี</span><strong>${requisitionTotal} <small>ใบ</small></strong></div>
        </div>
    </section>

    <%-- Archive view: same visual rhythm as latest registered cycle; read-only --%>
    <section class="tab-navigation-container">
        <ul class="nav nav-pills custom-tabs" id="historyTab" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="overview-tab" data-bs-toggle="pill"
                        data-bs-target="#overview-pane" type="button" role="tab" aria-controls="overview-pane" aria-selected="true">
                    <i class="fa-solid fa-house-chimney-window"></i> ภาพรวมรอบ
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="monitoring-tab" data-bs-toggle="pill"
                        data-bs-target="#monitoring-pane" type="button" role="tab" aria-controls="monitoring-pane" aria-selected="false">
                    <i class="fa-solid fa-triangle-exclamation"></i> รายงานปัญหา
                    <c:if test="${not empty monitorings}"><span class="tab-badge">${monitorings.size()}</span></c:if>
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="requisition-tab" data-bs-toggle="pill"
                        data-bs-target="#requisition-pane" type="button" role="tab" aria-controls="requisition-pane" aria-selected="false">
                    <i class="fa-solid fa-file-invoice"></i> ใบเบิกสารเคมี
                    <c:if test="${requisitionTotal gt 0}"><span class="tab-badge">${requisitionTotal}</span></c:if>
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="finance-tab" data-bs-toggle="pill"
                        data-bs-target="#finance-pane" type="button" role="tab" aria-controls="finance-pane" aria-selected="false">
                    <i class="fa-solid fa-chart-pie"></i> ผลประกอบการ
                </button>
            </li>
        </ul>
    </section>

    <div class="tab-content" id="historyTabContent">
        <section class="tab-pane fade show active" id="overview-pane" role="tabpanel" aria-labelledby="overview-tab">
            <%-- Total farmland: 1 rai = 400 sq.wah, 1 ngan = 100 sq.wah --%>
            <c:set var="hcTotalSquareWah" value="0"/>
            <c:forEach items="${lands}" var="hcLand">
                <c:set var="hcTotalSquareWah" value="${hcTotalSquareWah + hcLand.rai * 400 + hcLand.ngan * 100 + hcLand.squreWah}"/>
            </c:forEach>
			
            <section class="hc-profile-card" aria-label="ข้อมูลเกษตรกร">
                <div class="hc-profile-main">
                    <div class="hc-profile-avatar">
                        <c:choose>
                            <c:when test="${not empty farmer.profileImagePath}">
                                <img src="${pageContext.request.contextPath}/uploads/profile/${farmer.profileImagePath}" alt="รูปโปรไฟล์เกษตรกร">
                            </c:when>
                            <c:otherwise><i class="fa-solid fa-user-large"></i></c:otherwise>
                        </c:choose>
                    </div>
                    <div class="hc-profile-name">
                        <span class="hc-eyebrow">ข้อมูลเกษตรกรผู้ลงทะเบียน</span>
                        <h3><c:out value="${farmer.firstname}"/> <c:out value="${farmer.lastname}"/></h3>
                        <div class="hc-profile-meta"><i class="fa-regular fa-calendar-check"></i> ลงทะเบียนเมื่อ
                            <time class="hc-thai-date" data-date="${register.registerDate}">${register.registerDate}</time>
                            <c:if test="${not empty farmer.userName}"><span class="hc-dot"></span> @<c:out value="${farmer.userName}"/></c:if>
                        </div>
                    </div>
                </div>
                <div class="hc-profile-contacts">
                    <div class="hc-contact-item"><i class="fa-solid fa-phone"></i><div><span>เบอร์โทรศัพท์</span><strong><c:out value="${empty farmer.phoneNumber ? '-' : farmer.phoneNumber}"/></strong></div></div>
                    <div class="hc-contact-item"><i class="fa-solid fa-location-dot"></i><div><span>ที่อยู่เกษตรกร</span><strong><c:out value="${empty farmer.address ? '-' : farmer.address}"/></strong></div></div>
                </div>
            </section>
            
			<article class="hc-panel hc-farmland-panel">
			
			    <header class="hc-panel-header">
			
			        <div class="hc-title-with-icon">
			
			            <div class="hc-title-icon blue">
			                <i class="fa-solid fa-map-location-dot"></i>
			            </div>
			
			            <div>
			                <span class="hc-eyebrow">
			                    REGISTERED FARMLANDS
			                </span>
			
			                <h2>รายละเอียดพื้นที่เพาะปลูก</h2>
			
			                <p>
			                    แปลงที่ลงทะเบียน ขนาดพื้นที่
			                    และรูปเอกสารสิทธิ์ในรอบที่ผ่านมา
			                </p>
			            </div>
			
			        </div>
			
			        <%-- พื้นที่เพาะปลูกรวม --%>
			        <div class="hc-area-summary-option-b"
			             role="group"
			             aria-label="สรุปพื้นที่เพาะปลูกรวม">
			
			            <div class="hc-area-summary-heading">
			                <i class="fa-solid fa-ruler-combined"></i>
			                พื้นที่เพาะปลูกรวม
			            </div>
			
			            <strong class="hc-area-summary-value">
			
			                <fmt:formatNumber
			                    value="${(hcTotalSquareWah - (hcTotalSquareWah mod 400)) div 400}"
			                    pattern="#,##0"/> ไร่
			
			                <fmt:formatNumber
			                    value="${((hcTotalSquareWah mod 400) - (hcTotalSquareWah mod 100)) div 100}"
			                    pattern="#,##0"/> งาน
			
			                <fmt:formatNumber
			                    value="${hcTotalSquareWah mod 100}"
			                    pattern="#,##0.##"/> ตร.ว.
			
			            </strong>
			
			            <div class="hc-area-summary-count">
			                <i class="fa-solid fa-layer-group"></i>
			                ทั้งหมด <b>${landCount}</b> แปลง
			            </div>
			
			        </div>
			
			    </header>
			
			    <c:choose>
			
			        <c:when test="${not empty lands}">
			
			            <div class="hc-compact-land-list">
			
			                <c:forEach items="${lands}"
			                           var="land"
			                           varStatus="st">
			
			                    <article class="hc-compact-land-item">
			
			                        <div class="hc-compact-land-main">
			
			                            <span class="hc-compact-land-icon">
			                                <i class="fa-solid fa-seedling"></i>
			                            </span>
			
			                            <div class="hc-compact-land-details">
			
			                                <strong class="hc-compact-land-title">
			                                    แปลงที่ ${st.count}
			                                </strong>
			
			                                <div class="hc-compact-land-size">
			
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
			
			                        <%-- ปุ่มดูรูปเอกสารสิทธิ์ --%>
			                        <c:choose>
			
			                            <c:when test="${not empty land.titleDeedImagePath or not empty land.titleDeedBackImagePath}">
			
			                                <button type="button"
			                                        class="hc-compact-deed-btn"
			
			                                        data-front="${not empty land.titleDeedImagePath ? pageContext.request.contextPath.concat('/uploads/titledeed/').concat(land.titleDeedImagePath) : ''}"
			
			                                        data-back="${not empty land.titleDeedBackImagePath ? pageContext.request.contextPath.concat('/uploads/titledeed/').concat(land.titleDeedBackImagePath) : ''}"
			
			                                        onclick="openLandGallery(this.dataset.front, this.dataset.back)">
			
			                                    <i class="fa-regular fa-images"></i>
			
			                                    <span>ดูรูปเอกสารสิทธิ์</span>
			
			                                    <i class="fa-solid fa-arrow-up-right-from-square"></i>
			
			                                </button>
			
			                            </c:when>
			
			                            <c:otherwise>
			
			                                <span class="hc-compact-deed-unavailable">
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
			
			            <div class="hc-empty">
			
			                <i class="fa-solid fa-map-location-dot"></i>
			
			                ไม่พบข้อมูลแปลงที่เข้าร่วมรอบนี้
			
			            </div>
			
			        </c:otherwise>
			
			    </c:choose>
			
			</article>
			

            <article class="hc-panel hc-schedule-panel">
                <header class="hc-panel-header">
                    <div class="hc-title-with-icon">
                        <div class="hc-title-icon green"><i class="fa-regular fa-calendar-days"></i></div>
                        <div><span class="hc-eyebrow">FARMING SCHEDULE</span><h2>กำหนดการเพาะปลูก</h2><p>ช่วงเวลาเพาะปลูกและเก็บเกี่ยวตามกำหนดการเดิม</p></div>
                    </div>
                </header>
                <div class="hc-date-grid hc-period-grid">
                    <div class="hc-date-card plant">
                        <div class="hc-date-icon"><i class="fa-solid fa-seedling"></i></div>
                        <div class="hc-period-copy">
                            <span>ช่วงเพาะปลูกและดูแล</span>
                            <strong class="hc-period-range">
                                <c:choose>
                                    <c:when test="${not empty register.scheduledPlantDate and not empty register.scheduledHarvestDate}">
                                        <time class="hc-thai-date" data-date="${register.scheduledPlantDate}"><c:out value="${register.scheduledPlantDate}"/></time>
                                        <span class="hc-period-separator">–</span>
                                        <time class="hc-growing-end" data-harvest-start="${register.scheduledHarvestDate}">ก่อนวันเก็บเกี่ยว</time>
                                    </c:when>
                                    <c:otherwise>ยังไม่ระบุช่วงเวลา</c:otherwise>
                                </c:choose>
                            </strong>
                            <small>ตั้งแต่วันเริ่มปลูกจนถึงวันก่อนเริ่มเก็บเกี่ยว</small>
                        </div>
                    </div>
                    <div class="hc-date-card harvest">
                        <div class="hc-date-icon"><i class="fa-solid fa-basket-shopping"></i></div>
                        <div class="hc-period-copy">
                            <span>ช่วงเก็บเกี่ยว</span>
                            <strong class="hc-period-range">
                                <c:choose>
                                    <c:when test="${not empty register.scheduledHarvestDate}">
                                        <time class="hc-thai-date" data-date="${register.scheduledHarvestDate}"><c:out value="${register.scheduledHarvestDate}"/></time>
                                     
                                    </c:when>
                                    <c:otherwise>ยังไม่ระบุช่วงเวลา</c:otherwise>
                                </c:choose>
                            </strong>
                            <small>วันเริ่มเก็บเกี่ยวถึงวันสิ้นสุดตามแผน</small>
                        </div>
                    </div>
                </div>
            </article>

            <%-- Initial allocation: historical details available in history.requisitions --%>
            <article class="hc-panel hc-allocation-panel">
                <div class="hc-allocation-top">
                    <div class="hc-title-with-icon">
                        <div class="hc-title-icon gold"><i class="fa-solid fa-boxes-stacked"></i></div>
                        <div><span class="hc-eyebrow">INITIAL ALLOCATION</span><h2>ปุ๋ยและหัวพันธุ์ที่ได้รับ</h2><p>หัวพันธุ์และปุ๋ยที่โบรกเกอร์จัดสรรให้ในรอบที่ผ่านมา</p></div>
                    </div>
                    <button class="hc-collapse-toggle" type="button" data-bs-toggle="collapse" data-bs-target="#hcInitialAllocation" aria-expanded="false" aria-controls="hcInitialAllocation">
                        <i class="fa-solid fa-list"></i> ดูรายการทั้งหมด <i class="fa-solid fa-chevron-down"></i>
                    </button>
                </div>
                <div class="collapse" id="hcInitialAllocation">
                    <c:set var="hcHasInitial" value="false"/>
                    <div class="hc-allocation-list">
                        <c:forEach items="${history.requisitions}" var="req">
                            <c:if test="${req.requisitionType eq 'INITIAL_ALLOCATION'}">
                                <c:set var="hcHasInitial" value="true"/>
                                <c:forEach items="${req.details}" var="detail">
                                    <div class="hc-allocation-row">
                                        <div class="hc-allocation-name"><i class="fa-solid fa-box-open"></i><div><strong><c:out value="${detail.item.itemName}"/></strong>
                                            <c:if test="${not empty detail.cause}"><small><c:out value="${detail.cause}"/></small></c:if></div></div>
                                        <div class="hc-allocation-numbers"><span><fmt:formatNumber value="${detail.qty}" pattern="#,##0.##"/> ${detail.item.unit}</span><strong>฿<fmt:formatNumber value="${detail.totalPrice}" pattern="#,##0.00"/></strong></div>
                                    </div>
                                </c:forEach>
                            </c:if>
                        </c:forEach>
                    </div>
                    <c:if test="${not hcHasInitial}"><div class="hc-empty"><i class="fa-solid fa-box-open"></i> ยังไม่มีข้อมูลหัวพันธุ์และปุ๋ยสำหรับรอบนี้</div></c:if>
                </div>
            </article>
        </section>

        <section class="tab-pane fade" id="monitoring-pane" role="tabpanel" aria-labelledby="monitoring-tab">
            <article class="hc-panel hc-problem-panel">
                <header class="hc-panel-header">
                    <div class="hc-title-with-icon">
                        <div class="hc-title-icon orange"><i class="fa-solid fa-triangle-exclamation"></i></div>
                        <div><span class="hc-eyebrow">FIELD PROBLEM REPORT</span><h2>ประวัติรายงานปัญหาแปลง</h2><p>รายงานที่เคยบันทึกไว้ พร้อมการตอบกลับจากโบรกเกอร์</p></div>
                    </div>
                    <span class="hc-readonly-badge"><i class="fa-solid fa-clock-rotate-left"></i> ${not empty monitorings ? monitorings.size() : 0} รายงาน</span>
                </header>
                <c:choose>
                    <c:when test="${not empty monitorings}">
                        <div class="hc-problem-history-heading"><i class="fa-solid fa-clock-rotate-left"></i><div><h3>รายการและประวัติรายงานปัญหา</h3><p>กดที่รายการเพื่อดูรายละเอียด รูปภาพ และคำตอบโบรกเกอร์</p></div></div>
                        <div class="monitoring-list">
                            <c:forEach items="${monitorings}" var="monitoring" varStatus="st">
                                <article class="monitoring-card">
                                    <button type="button" class="monitoring-card-header" data-bs-toggle="collapse"
                                            data-bs-target="#report${monitoring.monitoringId}" aria-expanded="false"
                                            aria-controls="report${monitoring.monitoringId}">
                                        <div class="monitoring-title">
                                            <span class="report-number">${st.count}</span>
                                            <div class="hc-problem-header-copy">
                                                <strong class="hc-problem-main-title"><c:choose>
                                                    <c:when test="${monitoring.problemType eq 'NONE'}">ไม่พบปัญหา</c:when>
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
                                                    <c:when test="${monitoring.problemType eq 'OTHER' and not empty monitoring.otherProblem}"><c:out value="${monitoring.otherProblem}"/></c:when>
                                                    <c:when test="${monitoring.problemType eq 'OTHER'}">ปัญหาอื่น ๆ</c:when>
                                                    <c:otherwise><c:out value="${monitoring.problemType}"/></c:otherwise>
                                                </c:choose></strong>
                                                <span class="hc-problem-report-number">รายงานปัญหาครั้งที่ ${monitoring.weekNumber}</span>
                                                <span class="report-date"><i class="fa-regular fa-calendar"></i> แจ้งเมื่อ <time class="hc-thai-date" data-date="${monitoring.monitoringDate}">${monitoring.monitoringDate}</time></span>
                                            </div>
                                            <c:choose><c:when test="${monitoring.problemType eq 'NONE'}"><span class="status-chip normal"><i class="fa-solid fa-circle-check"></i> ปกติ</span></c:when>
                                                <c:otherwise><span class="status-chip problem"><i class="fa-solid fa-triangle-exclamation"></i> พบปัญหา</span></c:otherwise></c:choose>
                                            <c:if test="${not empty monitoring.brokerReply}"><span class="status-chip replied"><i class="fa-solid fa-comment-dots"></i> ตอบกลับแล้ว</span></c:if>
                                        </div>
                                        <i class="fa-solid fa-chevron-down toggle-icon"></i>
                                    </button>
                                    <div class="collapse" id="report${monitoring.monitoringId}">
                                        <div class="monitoring-card-body">
                                            <div class="report-info-grid">
                                                <div class="report-info-item"><span>สภาพแปลง</span><strong>
                                                    <c:choose>
                                                        <c:when test="${monitoring.fieldCondition eq 'NORMAL'}">ปกติ</c:when>
                                                        <c:when test="${monitoring.fieldCondition eq 'DRY'}">ค่อนข้างแห้ง</c:when>
                                                        <c:when test="${monitoring.fieldCondition eq 'WET'}">ชื้นมาก / มีน้ำขัง</c:when>
                                                        <c:when test="${monitoring.fieldCondition eq 'WEED'}">วัชพืชมาก</c:when>
                                                        <c:otherwise><c:out value="${monitoring.fieldCondition}"/></c:otherwise>
                                                    </c:choose></strong></div>
                                                <div class="report-info-item"><span>ปัญหาที่แจ้ง</span><strong class="${monitoring.problemType ne 'NONE' ? 'problem-text' : 'normal-text'}">
                                                    <c:choose>
                                                        <c:when test="${monitoring.problemType eq 'NONE'}">ไม่พบปัญหา</c:when>
                                                        <c:when test="${monitoring.problemType eq 'LATE_BLIGHT'}">โรคใบไหม้</c:when>
                                                        <c:when test="${monitoring.problemType eq 'EARLY_BLIGHT'}">โรคใบจุด</c:when>
                                                        <c:when test="${monitoring.problemType eq 'BACTERIAL_WILT'}">โรคเหี่ยวแบคทีเรีย</c:when>
                                                        <c:when test="${monitoring.problemType eq 'VIRUS'}">โรคไวรัส</c:when>
                                                        <c:when test="${monitoring.problemType eq 'ROT'}">โรคเน่า</c:when>
                                                        <c:when test="${monitoring.problemType eq 'APHID'}">เพลี้ย</c:when>
                                                        <c:when test="${monitoring.problemType eq 'BEETLE'}">ด้วงกัดใบ</c:when>
                                                        <c:when test="${monitoring.problemType eq 'CATERPILLAR'}">หนอนกินใบ</c:when>
                                                        <c:when test="${monitoring.problemType eq 'OTHER_PEST'}">แมลงศัตรูพืชอื่น ๆ</c:when>
                                                        <c:when test="${monitoring.problemType eq 'LACK_WATER'}">ขาดน้ำ</c:when>
                                                        <c:when test="${monitoring.problemType eq 'TOO_WET'}">น้ำขัง</c:when>
                                                        <c:when test="${monitoring.problemType eq 'WEED_PROBLEM'}">วัชพืชมาก</c:when>
                                                        <c:when test="${monitoring.problemType eq 'YELLOW_LEAF'}">ใบเหลือง</c:when>
                                                        <c:when test="${monitoring.problemType eq 'WILTING'}">ต้นเหี่ยว</c:when>
                                                        <c:when test="${monitoring.problemType eq 'UNEVEN_GROWTH'}">โตไม่สม่ำเสมอ</c:when>
                                                        <c:when test="${monitoring.problemType eq 'OTHER'}"><c:out value="${monitoring.otherProblem}" default="อื่น ๆ"/></c:when>
                                                        <c:otherwise><c:out value="${monitoring.problemType}"/></c:otherwise>
                                                    </c:choose></strong></div>
                                            </div>
                                            <c:if test="${not empty monitoring.note}"><div class="report-note"><span><i class="fa-regular fa-comment-dots"></i> บันทึกเพิ่มเติม</span><p><c:out value="${monitoring.note}"/></p></div></c:if>
                                            <c:if test="${not empty monitoring.images}"><div class="report-gallery">
                                                <span class="gallery-label"><i class="fa-regular fa-images"></i> รูปภาพประกอบปัญหา (${monitoring.images.size()} รูป)</span>
                                                <div class="gallery-thumb-grid">
                                                    <c:forEach items="${monitoring.images}" var="image" varStatus="imgStatus">
                                                        <button type="button" class="gallery-thumb-btn" aria-label="ดูภาพที่ ${imgStatus.count}"
                                                            onclick="openProgressGallery('monitoring-${monitoring.monitoringId}', ${imgStatus.index})">
                                                            <img src="${pageContext.request.contextPath}/uploads/monitoring/${image.imagePath}" alt="รูปปัญหาแปลง ${imgStatus.count}" loading="lazy">
                                                        </button>
                                                    </c:forEach>
                                                </div>
                                            </div></c:if>
                                            <div class="hc-broker-response">
                                                <div class="hc-broker-title"><i class="fa-solid fa-user-tie"></i><div><span>BROKER RESPONSE</span><strong>การตอบกลับจากโบรกเกอร์</strong></div></div>
                                                <c:choose>
                                                    <c:when test="${not empty monitoring.brokerReply}">
                                                        <div class="hc-broker-message"><div class="hc-broker-message-head"><span><i class="fa-solid fa-circle-check"></i> โบรกเกอร์ตอบกลับแล้ว</span>
                                                            <c:if test="${not empty monitoring.brokerReplyDate}"><time class="hc-thai-datetime" data-datetime="${monitoring.brokerReplyDate}"><c:out value="${monitoring.brokerReplyDate}"/></time></c:if></div>
                                                            <p><c:out value="${monitoring.brokerReply}"/></p></div>
                                                    </c:when>
                                                    <c:otherwise><div class="hc-broker-wait"><i class="fa-regular fa-clock"></i> ยังไม่มีการตอบกลับจากโบรกเกอร์</div></c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise><div class="hc-empty"><i class="fa-regular fa-clipboard"></i><strong>ไม่มีประวัติการรายงานปัญหาในรอบนี้</strong></div></c:otherwise>
                </c:choose>
            </article>
        </section>

        <div class="tab-pane fade"
             id="finance-pane"
             role="tabpanel">

            <article class="hc-performance-intro">
                <div class="hc-performance-heading">
                    <div class="hc-title-icon green"><i class="fa-solid fa-chart-line"></i></div>
                    <div><span class="hc-eyebrow">CYCLE PERFORMANCE</span><h2>สรุปผลประกอบการของรอบ</h2>
                         <p>รายรับจากผลผลิตที่โบรกเกอร์รับซื้อ ต้นทุนการผลิต และรายได้สุทธิในรอบที่ผ่านมา</p></div>
                </div>
                <section class="finance-summary-grid hc-performance-metrics">
                    <article class="finance-summary-card revenue">
                        <span><i class="fa-solid fa-hand-holding-dollar"></i> รายรับจากการขายผลผลิต</span>
                        <strong>฿<fmt:formatNumber value="${empty history.totalRevenue ? 0 : history.totalRevenue}" pattern="#,##0.00"/></strong>
                        <small>ยอดเงินจากการรับซื้อผลผลิตทั้งหมดในรอบนี้</small>
                    </article>
                    <article class="finance-summary-card cost">
                        <span><i class="fa-solid fa-boxes-stacked"></i> ต้นทุนรวม</span>
                        <strong>฿<fmt:formatNumber value="${empty history.totalCost ? 0 : history.totalCost}" pattern="#,##0.00"/></strong>
                        <small>หัวพันธุ์ ปุ๋ย และรายการเบิกที่ได้รับอนุมัติ</small>
                    </article>
                    <article class="finance-summary-card net">
                        <span><i class="fa-solid fa-wallet"></i> รายได้สุทธิ</span>
                        <strong class="${history.netIncome lt 0 ? 'amount-negative' : 'amount-positive'}">฿<fmt:formatNumber value="${empty history.purchases ? 0 : history.netIncome}" pattern="#,##0.00"/></strong>
                        <small>รายรับหักต้นทุนเมื่อมีรายการรับซื้อแล้ว</small>
                    </article>
                </section>
                <c:if test="${empty history.purchases}">
                    <div class="hc-finance-notice"><i class="fa-solid fa-circle-info"></i> ไม่พบการรับซื้อผลผลิต จึงแสดงรายรับและรายได้สุทธิเป็น 0.00 บาท โดยยังแสดงต้นทุนที่บันทึกไว้ตามจริง</div>
                </c:if>
            </article>

            <section class="content-card">

                <div class="section-heading-large">
                    <div class="section-heading-icon blue">
                        <i class="fa-solid fa-scale-balanced"></i>
                    </div>

                    <div>
                        <h2>รายละเอียดการขายผลผลิต</h2>
                        <p>รายการผลผลิตที่โบรกเกอร์รับซื้อจากรอบนี้</p>
                    </div>

                    <span class="heading-count">
                        ${not empty history.purchases ? history.purchases.size() : 0} รายการ
                    </span>
                </div>

                <c:choose>

                    <c:when test="${not empty history.purchases}">

                        <div class="table-wrapper">

                            <table class="data-table">

                                <thead>
                                <tr>
                                    <th>#</th>
                                    <th>วันที่รับซื้อ</th>
                                    <th>ผลผลิตทั้งหมด</th>
                                    <th>คัดทิ้ง</th>
                                    <th>รับซื้อสุทธิ</th>
                                    <th>ราคา/กก.</th>
                                    <th>ยอดขาย</th>
                                </tr>
                                </thead>

                                <tbody>

                                <c:forEach items="${history.purchases}"
                                           var="purchase"
                                           varStatus="st">

                                    <tr>
                                        <td>
                                            <span class="row-index">${st.count}</span>
                                        </td>

                                        <td><time class="hc-thai-date" data-date="${purchase.purchaseDate}"><c:out value="${purchase.purchaseDate}"/></time></td>

                                        <td>
                                            <fmt:formatNumber value="${purchase.quantity}" pattern="#,##0.00"/>
                                            กก.
                                        </td>

                                        <td class="waste-text">
                                            <fmt:formatNumber value="${purchase.wasteQuantity}" pattern="#,##0.00"/>
                                            กก.
                                        </td>

                                        <td class="net-quantity">
                                            <fmt:formatNumber value="${purchase.netQuantity}" pattern="#,##0.00"/>
                                            กก.
                                        </td>

                                        <td>
                                            <fmt:formatNumber value="${cycle.purchasePrice}" pattern="#,##0.00"/>
                                        </td>

                                        <td class="money-cell">
                                            ฿<fmt:formatNumber value="${purchase.totalPrice}" pattern="#,##0.00"/>
                                        </td>
                                    </tr>

                                </c:forEach>

                                </tbody>

                                <tfoot>
                                <tr>
                                    <td colspan="2">รวม</td>

                                    <td>
                                        <fmt:formatNumber value="${history.totalGrossQuantity}" pattern="#,##0.00"/>
                                        กก.
                                    </td>

                                    <td class="waste-text">
                                        <fmt:formatNumber value="${history.totalWasteQuantity}" pattern="#,##0.00"/>
                                        กก.
                                    </td>

                                    <td class="net-quantity">
                                        <fmt:formatNumber value="${history.totalNetQuantity}" pattern="#,##0.00"/>
                                        กก.
                                    </td>

                                    <td>-</td>

                                    <td class="money-cell">
                                        ฿<fmt:formatNumber value="${history.totalRevenue}" pattern="#,##0.00"/>
                                    </td>
                                </tr>
                                </tfoot>

                            </table>

                        </div>

                    </c:when>

                    <c:otherwise>
                        <div class="empty-state-box compact">
                            <div class="empty-state-icon">
                                <i class="fa-solid fa-scale-balanced"></i>
                            </div>
                            <h3>ไม่มีข้อมูลการรับซื้อ</h3>
                            <p>ไม่พบรายการขายผลผลิตของรอบนี้</p>
                        </div>
                    </c:otherwise>

                </c:choose>
            </section>

            <section class="content-card hc-current-style-costs">
                <div class="section-heading-large">
                    <div class="section-heading-icon orange"><i class="fa-solid fa-file-invoice-dollar"></i></div>
                    <div><span class="hc-eyebrow">PRODUCTION COSTS</span><h2>ต้นทุนปัจจัยการผลิตและใบเบิก</h2>
                        <p>รวมปัจจัยการผลิตเริ่มต้นและรายการเบิกเพิ่มเติมที่ได้รับอนุมัติแล้ว</p></div>
                    <span class="heading-count money">฿<fmt:formatNumber value="${empty history.totalCost ? 0 : history.totalCost}" pattern="#,##0.00"/></span>
                </div>
                <%-- Use the historical requisition list already loaded by the original history controller. --%>
                <c:set var="hcCostRowCount" value="0"/>
                <div class="hc-unified-cost-scroll">
                    <table class="hc-unified-cost-table">
                        <thead>
                            <tr><th>รายการ</th><th>วันที่เบิก / วันที่อ้างอิง</th><th class="num">จำนวน</th>
                                <th class="num">ราคาต่อหน่วย</th><th class="num">ราคารวม</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${history.requisitions}" var="reqCost">
                                <c:if test="${reqCost.requisitionType eq 'INITIAL_ALLOCATION' or reqCost.status eq 'APPROVED'}">
                                    <c:forEach items="${reqCost.details}" var="costDetail">
                                        <c:set var="hcCostRowCount" value="${hcCostRowCount + 1}"/>
                                        <tr>
                                            <td><div class="hc-cost-name"><span class="hc-cost-icon ${reqCost.requisitionType eq 'INITIAL_ALLOCATION' ? 'seed' : 'chemical'}">
                                                    <i class="fa-solid ${reqCost.requisitionType eq 'INITIAL_ALLOCATION' ? 'fa-seedling' : 'fa-flask'}"></i></span>
                                                <div><strong><c:out value="${costDetail.item.itemName}"/></strong>
                                                    <small>${reqCost.requisitionType eq 'INITIAL_ALLOCATION' ? 'หัวพันธุ์ / ปุ๋ย' : 'ยาและสารเคมีเพิ่มเติม'}</small></div></div>
                                            </td>
                                          
											<td>
											    <c:choose>
											        <%-- หัวพันธุ์และปุ๋ย ใช้วันที่อนุมัติเข้าร่วม --%>
											        <c:when test="${reqCost.requisitionType eq 'INITIAL_ALLOCATION' and not empty register.approvedDate}">
											            <time class="hc-thai-date"
											                  data-date="${register.approvedDate}">
											                <c:out value="${register.approvedDate}"/>
											            </time>
											            <small class="hc-cost-date-sub">
											                วันที่อนุมัติเข้าร่วม
											            </small>
											        </c:when>
											
											        <%-- ใบเบิกเพิ่มเติม ใช้วันที่ส่งคำขอ --%>
											        <c:when test="${not empty reqCost.submitDate}">
											            <time class="hc-thai-date"
											                  data-date="${reqCost.submitDate}">
											                <c:out value="${reqCost.submitDate}"/>
											            </time>
											            <small class="hc-cost-date-sub">
											                วันที่ส่งใบเบิก
											            </small>
											        </c:when>
											
											        <c:otherwise>
											            <span class="hc-no-date">
											                ไม่พบข้อมูลวันที่
											            </span>
											        </c:otherwise>
											    </c:choose>
											</td>

                                            <td class="num"><fmt:formatNumber value="${costDetail.qty}" pattern="#,##0.##"/> <c:out value="${costDetail.item.unit}"/></td>
                                            <td class="num">฿<fmt:formatNumber value="${costDetail.unitPrice}" pattern="#,##0.00"/></td>
                                            <td class="num hc-cost-money">฿<fmt:formatNumber value="${costDetail.totalPrice}" pattern="#,##0.00"/></td>
                                        </tr>
                                    </c:forEach>
                                </c:if>
                            </c:forEach>
                            <c:if test="${hcCostRowCount eq 0}">
                                <tr><td colspan="5" class="hc-empty-cost-cell"><i class="fa-solid fa-box-open"></i> ยังไม่มีข้อมูลต้นทุนปัจจัยการผลิตในรอบนี้</td></tr>
                            </c:if>
                        </tbody>
                        <tfoot><tr><td colspan="4">ต้นทุนรวมทั้งหมด</td><td class="num hc-cost-grand">฿<fmt:formatNumber value="${empty history.totalCost ? 0 : history.totalCost}" pattern="#,##0.00"/></td></tr></tfoot>
                    </table>
                </div>
                <p class="hc-cost-footnote"><i class="fa-solid fa-circle-info"></i> วันที่อนุมัติเข้าร่วมเป็นวันที่อ้างอิงสำหรับหัวพันธุ์และปุ๋ย ไม่ใช่หลักฐานวันส่งมอบจริง ส่วนใบเบิกที่ไม่เก็บวันที่อนุมัติจะแจ้งให้ทราบ</p>
            </section>


        </div>
<div class="tab-pane fade" id="requisition-pane" role="tabpanel">

    <section class="content-card requisition-section">

        <!-- HEADER -->
        <div class="requisition-section-header">
            <div class="section-heading-large no-margin">
                <div class="section-heading-icon orange">
                    <i class="fa-solid fa-file-circle-plus"></i>
                </div>
                <div>
                    <span class="section-eyebrow">ITEM REQUISITION</span>
                    <h2>ใบเบิกยาและสารเคมี</h2>
                    <p>ประวัติใบเบิกเพิ่มเติมทั้งหมดของรอบเพาะปลูกนี้</p>
                </div>
            </div>

            <span class="history-readonly-badge">
                <i class="fa-solid fa-clock-rotate-left"></i> ข้อมูลย้อนหลัง
            </span>
        </div>



        <!-- FILTER -->
        <div class="requisition-filter">
            <div class="requisition-filter-field">
                <label for="historyRequisitionStatus">แสดงตามสถานะ</label>
                <select id="historyRequisitionStatus">
                    <option value="">ทุกสถานะ</option>
                    <option value="DRAFT">แบบร่าง</option>
                    <option value="SUBMITTED">รอพิจารณา</option>
                    <option value="APPROVED">อนุมัติแล้ว</option>
                    <option value="REJECTED">ไม่อนุมัติ</option>
                </select>
            </div>

            <span class="requisition-result-count">
                พบ <strong id="historyRequisitionCount">${requisitionTotal}</strong> รายการ
            </span>
        </div>

        <!-- LIST -->
        <c:choose>
            <c:when test="${not empty requisitions}">
                <div class="cycle-requisition-list" id="historyRequisitionList">
                    <c:forEach items="${requisitions}" var="req">
                        <article class="cycle-requisition-card" data-status="${req.status}">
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
                                        <span>
                                            <i class="fa-regular fa-calendar"></i>
                                            <c:choose>
                                                <c:when test="${not empty req.submitDate}">
                                                    ${req.submitDate}
                                                </c:when>
                                                <c:otherwise>ยังไม่ส่ง</c:otherwise>
                                            </c:choose>
                                        </span>
                                        <span>
                                            <i class="fa-solid fa-box"></i>
                                            ${req.details.size()} รายการ
                                        </span>
                                    </div>
                                </div>
                            </div>

                            <div class="requisition-card-actions">
                               <a href="${pageContext.request.contextPath}/farmer/requisition/${req.requisitionId}?from=history"
								   class="req-btn view">
								    <i class="fa-regular fa-eye"></i>
								    รายละเอียด
								
								</a>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state-box">
                    <div class="empty-state-icon">
                        <i class="fa-solid fa-file-circle-xmark"></i>
                    </div>
                    <h3>ไม่มีใบเบิกเพิ่มเติม</h3>
                    <p>รอบเพาะปลูกนี้ไม่มีประวัติการขอเบิกยาและสารเคมีเพิ่มเติม</p>
                </div>
            </c:otherwise>
        </c:choose>

    </section>

</div>
    </div>
</main>

<div id="imageViewer" class="image-viewer">

    <button type="button"
            class="viewer-close"
            onclick="closeGallery()"
            title="ปิด">
        <i class="fa-solid fa-xmark"></i>
    </button>

    <button type="button"
            class="viewer-arrow left"
            onclick="prevImage()"
            title="รูปก่อนหน้า">
        <i class="fa-solid fa-chevron-left"></i>
    </button>

    <div class="viewer-content">
        <img id="viewerImage" src="" alt="ภาพขยาย">
        <div id="imageCounter" class="image-counter">1 / 1</div>
    </div>

    <button type="button"
            class="viewer-arrow right"
            onclick="nextImage()"
            title="รูปถัดไป">
        <i class="fa-solid fa-chevron-right"></i>
    </button>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
let galleryImages = [];
let currentIndex = 0;

function openLandGallery(frontImage, backImage) {

    galleryImages = [];

    if (frontImage && !frontImage.includes("null") && !frontImage.endsWith("/")) {
        galleryImages.push(frontImage);
    }

    if (backImage && !backImage.includes("null") && !backImage.endsWith("/")) {
        galleryImages.push(backImage);
    }

    if (galleryImages.length === 0) {
        alert("ไม่พบรูปเอกสารโฉนด");
        return;
    }

    currentIndex = 0;
    showCurrentImage();

    document.getElementById("imageViewer").style.display = "flex";
}

const monitoringGalleries = {
    <c:forEach items="${monitorings}" var="monitoring" varStatus="mSt">
    "monitoring-${monitoring.monitoringId}": [
        <c:forEach items="${monitoring.images}" var="img" varStatus="iSt">
        "${pageContext.request.contextPath}/uploads/monitoring/${img.imagePath}"${not iSt.last ? ',' : ''}
        </c:forEach>
    ]${not mSt.last ? ',' : ''}
    </c:forEach>
};

function openProgressGallery(galleryId, index) {

    const images = monitoringGalleries[galleryId];

    if (!images || images.length === 0) {
        return;
    }

    galleryImages = images;
    currentIndex = index;

    showCurrentImage();

    document.getElementById("imageViewer").style.display = "flex";
}

function showCurrentImage() {

    if (galleryImages.length === 0) {
        return;
    }

    document.getElementById("viewerImage").src = galleryImages[currentIndex];

    document.getElementById("imageCounter").innerText =
        (currentIndex + 1) + " / " + galleryImages.length;
}

function closeGallery() {
    document.getElementById("imageViewer").style.display = "none";
    document.getElementById("viewerImage").src = "";
}

function nextImage() {

    if (galleryImages.length === 0) {
        return;
    }

    currentIndex = (currentIndex + 1) % galleryImages.length;
    showCurrentImage();
}

function prevImage() {

    if (galleryImages.length === 0) {
        return;
    }

    currentIndex =
        (currentIndex - 1 + galleryImages.length) % galleryImages.length;

    showCurrentImage();
}

document.addEventListener("keydown", function(e) {

    const viewer = document.getElementById("imageViewer");

    if (viewer && viewer.style.display === "flex") {

        if (e.key === "Escape") {
            closeGallery();
        }

        if (e.key === "ArrowRight") {
            nextImage();
        }

        if (e.key === "ArrowLeft") {
            prevImage();
        }
    }
});

const historyRequisitionStatus =
    document.getElementById(
        "historyRequisitionStatus"
    );

if (historyRequisitionStatus) {

    historyRequisitionStatus.addEventListener(
        "change",
        function () {

            const selectedStatus =
                this.value;

            const cards =
                document.querySelectorAll(
                    "#historyRequisitionList .cycle-requisition-card"
                );

            let visibleCount = 0;


            cards.forEach(function(card) {

                const status =
                    card.dataset.status;

                const visible =
                    selectedStatus === ""
                    ||
                    status === selectedStatus;


                card.style.display =
                    visible
                    ? "flex"
                    : "none";


                if (visible) {
                    visibleCount++;
                }

            });


            const countElement =
                document.getElementById(
                    "historyRequisitionCount"
                );


            if (countElement) {

                countElement.textContent =
                    visibleCount;
            }

        }
    );
}

document.addEventListener('DOMContentLoaded', function () {
    // Accept deep links to a history tab without changing the controller.
    const name = new URLSearchParams(window.location.search).get('tab');
    const tabMap = { overview: 'overview-tab', monitoring: 'monitoring-tab',
                     requisition: 'requisition-tab', finance: 'finance-tab' };
    const tabButton = document.getElementById(tabMap[name] || 'overview-tab');
    if (tabButton && window.bootstrap) bootstrap.Tab.getOrCreateInstance(tabButton).show();

    // LocalDate as yyyy-MM-dd -> day month Buddhist year; safe fallback for old records.
    const thaiMonths = ['ม.ค.','ก.พ.','มี.ค.','เม.ย.','พ.ค.','มิ.ย.',
                        'ก.ค.','ส.ค.','ก.ย.','ต.ค.','พ.ย.','ธ.ค.'];
    document.querySelectorAll('.hc-thai-date').forEach(function(el) {
        const v = (el.dataset.date || '').trim();
        const m = /^(\d{4})-(\d{2})-(\d{2})$/.exec(v);
        if (!m) return;
        const year = Number(m[1]), month = Number(m[2]), day = Number(m[3]);
        const d = new Date(Date.UTC(year, month - 1, day));
        if (d.getUTCFullYear() !== year || d.getUTCMonth() !== month - 1 ||
            d.getUTCDate() !== day) return;
        el.textContent = day + ' ' + thaiMonths[month - 1] + ' ' + (year + 543);
    });
    // Growing ends the day before the scheduled harvest starts (matches current cycle).
    document.querySelectorAll('.hc-growing-end').forEach(function(el) {
        const v = (el.dataset.harvestStart || '').trim();
        const m = /^(\d{4})-(\d{2})-(\d{2})$/.exec(v);
        if (!m) { el.textContent = 'ไม่ระบุวันสิ้นสุด'; return; }
        const y=Number(m[1]), mo=Number(m[2]), d=Number(m[3]);
        const end = new Date(Date.UTC(y,mo-1,d));
        if (end.getUTCFullYear()!==y || end.getUTCMonth()!==mo-1 || end.getUTCDate()!==d) {
            el.textContent = 'ไม่ระบุวันสิ้นสุด'; return;
        }
        end.setUTCDate(end.getUTCDate()-1);
        el.textContent = end.getUTCDate()+' '+thaiMonths[end.getUTCMonth()]+' '+(end.getUTCFullYear()+543);
    });
    document.querySelectorAll('.hc-thai-datetime').forEach(function(el) {
        const v = (el.dataset.datetime || '').trim();
        const m = /^(\d{4})-(\d{2})-(\d{2})[T ](\d{2}):(\d{2})/.exec(v);
        if (!m) return;
        const year=Number(m[1]), month=Number(m[2]), day=Number(m[3]);
        const d=new Date(Date.UTC(year,month-1,day));
        if (d.getUTCFullYear()!==year || d.getUTCMonth()!==month-1 || d.getUTCDate()!==day) return;
        el.textContent = day+' '+thaiMonths[month-1]+' '+(year+543)+' เวลา '+m[4]+':'+m[5]+' น.';
    });
});
</script>

</body>
</html>
