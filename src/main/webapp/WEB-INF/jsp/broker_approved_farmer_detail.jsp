<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core"%>

<%@ taglib prefix="fmt"
           uri="http://java.sun.com/jsp/jstl/fmt"%>

<%@ taglib prefix="fn"
           uri="http://java.sun.com/jsp/jstl/functions"%>

<!DOCTYPE html>

<html lang="th">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        ${farmer.firstname} ${farmer.lastname}
        - ${cycle.cycleName}
    </title>


    <link rel="preconnect"
          href="https://fonts.googleapis.com">


    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>


    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap"
          rel="stylesheet">


    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">


    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">


    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/broker_approved_farmer_detail.css?v=12">


    <script defer
            src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>

</head>


<body class="broker-farmer-page">


<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">

    <jsp:param name="activePage"
               value="cycle"/>

</jsp:include>



<main class="page-container">


    <%-- =====================================================
         HEADER
    ====================================================== --%>

    <header class="page-header">


        <div class="header-left">


            <a href="${pageContext.request.contextPath}/broker/cycle/${cycle.cyleId}/approved-farmers"
               class="back-btn"
               title="ย้อนกลับ">

                <i class="fa-solid fa-arrow-left"></i>

            </a>


            <div class="header-avatar">


                <c:choose>

                    <c:when test="${not empty farmer.profileImagePath}">

                        <img src="${pageContext.request.contextPath}/uploads/profile/${farmer.profileImagePath}"
                             alt="รูปเกษตรกร">

                    </c:when>


                    <c:otherwise>

                        <i class="fa-solid fa-user"></i>

                    </c:otherwise>

                </c:choose>


            </div>


            <div class="header-info">


                <span class="eyebrow">
                    FARMER CYCLE DETAILS
                </span>


                <h1>

                    ${farmer.firstname}
                    ${farmer.lastname}

                </h1>


                <div class="header-meta">


                    <span>

                        <i class="fa-solid fa-at"></i>

                        ${farmer.userName}

                    </span>


                    <i class="meta-dot"></i>


                    <span>

                        <i class="fa-solid fa-seedling"></i>

                        ${cycle.cycleName}

                    </span>


                    <i class="meta-dot"></i>


                    <span>

                        <i class="fa-solid fa-leaf"></i>

                        ${cycle.potatoType}

                    </span>


                    <i class="meta-dot"></i>


                    <span>

                        <i class="fa-solid fa-baht-sign"></i>

                        <fmt:formatNumber
                            value="${cycle.purchasePrice}"
                            pattern="#,##0.00"/>

                        บาท/กก.

                    </span>


                </div>


            </div>


        </div>


        <div class="header-action-group">

            <c:choose>

                <c:when test="${canAddPurchase}">

                    <button type="button"
                            class="purchase-action-btn"
                            data-bs-toggle="modal"
                            data-bs-target="#purchaseModal">

                        <i class="fa-solid fa-scale-balanced"></i>

                        เพิ่มการรับซื้อผลผลิต

                    </button>

                </c:when>


                <c:when test="${cycle.status eq 'CLOSE'}">

                    <button type="button"
                            class="purchase-action-btn disabled"
                            disabled>

                        <i class="fa-solid fa-lock"></i>

                        ปิดการรับซื้อแล้ว

                    </button>

                </c:when>


                <c:otherwise>

                    <button type="button"
                            class="purchase-action-btn disabled"
                            disabled>

                        <i class="fa-solid fa-clock"></i>

                        ยังไม่สามารถรับซื้อได้

                    </button>

                </c:otherwise>

            </c:choose>


            <span class="approved-badge">

                <i class="fa-solid fa-circle-check"></i>

                อนุมัติแล้ว

            </span>

        </div>


    </header>



    <%-- =====================================================
         SUMMARY — matching farmer registered-cycle detail
    ====================================================== --%>
    <section class="summary-strip bf-summary-strip">
        <div class="summary-item">
            <div class="summary-icon green"><i class="fa-regular fa-calendar-check"></i></div>
            <div><span>วันที่ลงทะเบียน</span><strong><c:out value="${register.registerDate}"/></strong></div>
        </div>
        <div class="summary-item">
            <div class="summary-icon blue"><i class="fa-solid fa-baht-sign"></i></div>
            <div><span>ราคารับซื้อ</span><strong><fmt:formatNumber value="${cycle.purchasePrice}" pattern="#,##0.00"/> <small>บาท/กก.</small></strong></div>
        </div>
        <div class="summary-item">
            <div class="summary-icon yellow"><i class="fa-solid fa-seedling"></i></div>
            <div><span>พันธุ์หัวมันฝรั่ง</span><strong><c:out value="${cycle.potatoType}"/></strong></div>
        </div>
        <div class="summary-item">
            <div class="summary-icon orange"><i class="fa-solid fa-file-circle-plus"></i></div>
            <div><span>ใบเบิกสารเคมี</span><strong>${requisitionTotal} <small>ใบ</small></strong></div>
        </div>
    </section>

    <%-- =====================================================
         MAIN TABS
    ====================================================== --%>

    <nav class="detail-tabs">


        <div class="nav nav-pills"
             role="tablist">


            <button class="nav-link ${empty activeTab or activeTab eq 'overview' ? 'active' : ''}"
                    data-bs-toggle="pill"
                    data-bs-target="#overview-pane"
                    id="broker-overview-tab" type="button" role="tab">

                <i class="fa-solid fa-house"></i>

                ภาพรวมรอบ

            </button>



            <button class="nav-link ${activeTab eq 'monitoring' ? 'active' : ''}"
                    data-bs-toggle="pill"
                    data-bs-target="#monitoring-pane"
                    type="button">

                <i class="fa-solid fa-chart-line"></i>

                รายงานปัญหา


                <c:if test="${not empty monitorings}">

                    <span class="tab-count">

                        ${fn:length(monitorings)}

                    </span>

                </c:if>

            </button>



            <button class="nav-link ${activeTab eq 'requisition' ? 'active' : ''}"
                    data-bs-toggle="pill"
                    data-bs-target="#requisition-pane"
                    type="button">

                <i class="fa-solid fa-file-circle-plus"></i>

               ใบเบิกยาและสารเคมี


                <c:if test="${requisitionTotal gt 0}">

                    <span class="tab-count">

                        ${requisitionTotal}

                    </span>

                </c:if>

            </button>



            <button class="nav-link ${activeTab eq 'performance' ? 'active' : ''}"
                    data-bs-toggle="pill"
                    data-bs-target="#performance-pane"
                    type="button">

                <i class="fa-solid fa-chart-pie"></i>

            	ผลประกอบการ

            </button>


        </div>


    </nav>



    <div class="tab-content">



        <%-- =================================================
             BROKER FARMER OVERVIEW — Inspired by farmer registered-cycle overview
        ================================================== --%>
        <section class="tab-pane fade ${empty activeTab or activeTab eq 'overview' ? 'show active' : ''}"
                 id="overview-pane" role="tabpanel" aria-labelledby="broker-overview-tab">

            <%-- Calculate area in square wah; 1 rai = 400 sq.wah / 1 ngan = 100 sq.wah --%>
            <c:set var="bfTotalSquareWah" value="${0}"/>
            <c:forEach items="${lands}" var="bfAreaLand">
                <c:set var="bfTotalSquareWah"
                       value="${bfTotalSquareWah + bfAreaLand.rai * 400 + bfAreaLand.ngan * 100 + bfAreaLand.squreWah}"/>
            </c:forEach>

           

            <section class="bf-identity-card" aria-label="ข้อมูลเกษตรกรผู้ลงทะเบียน">
                <div class="bf-identity-main">
                    <div class="bf-identity-avatar"><i class="fa-solid fa-user-large"></i></div>
                    <div class="bf-identity-copy">
                        <span class="bf-label">ข้อมูลเกษตรกรผู้ลงทะเบียน</span>
                        <h3><c:out value="${farmer.firstname}"/> <c:out value="${farmer.lastname}"/></h3>
                        <p><i class="fa-solid fa-at"></i> <c:out value="${farmer.userName}"/></p>
                        <c:if test="${not empty register.approvedDate}">
                            <small><i class="fa-regular fa-circle-check"></i> อนุมัติเมื่อ <c:out value="${register.approvedDate}"/></small>
                        </c:if>
                    </div>
                </div>
                <div class="bf-contact-grid">
                   
                    <div class="bf-contact-item">
                        <span>เบอร์โทรศัพท์</span>
                        <strong><c:out value="${empty farmer.phoneNumber ? '-' : farmer.phoneNumber}"/></strong>
                    </div>
                    <div class="bf-contact-item ">
                        <span>ที่อยู่</span>
                        <strong><c:out value="${empty farmer.address ? '-' : farmer.address}"/></strong>
                    </div>
                </div>
            </section>

			
			<article class="bf-panel bf-land-panel"
			         aria-label="รายละเอียดพื้นที่เพาะปลูก">
			
			    <div class="bf-panel-header">
			
			        <div class="bf-panel-heading">
			
			            <div class="bf-panel-icon blue">
			                <i class="fa-solid fa-map-location-dot"></i>
			            </div>
			
			            <div>
			                <span class="bf-eyebrow">
			                    REGISTERED FARMLANDS
			                </span>
			
			                <h3>รายละเอียดพื้นที่เพาะปลูก</h3>
			
			                <p>
			                    แปลงที่เกษตรกรลงทะเบียน
			                    ขนาดพื้นที่ และรูปเอกสารสิทธิ์
			                </p>
			            </div>
			        </div>
			
			        <%-- สรุปพื้นที่รวมเดิม --%>
			        <div class="bf-land-metrics bf-land-summary-b">
			
			            <div class="bf-area-summary">
			
			                <span class="bf-area-summary-label">
			                    <i class="fa-solid fa-ruler-combined"></i>
			                    พื้นที่เพาะปลูกรวม
			                </span>
			
			                <strong class="bf-area-summary-total">
			
			                    <fmt:formatNumber
			                        value="${(bfTotalSquareWah - (bfTotalSquareWah mod 400)) div 400}"
			                        pattern="#,##0"/> ไร่
			
			                    <fmt:formatNumber
			                        value="${((bfTotalSquareWah mod 400) - (bfTotalSquareWah mod 100)) div 100}"
			                        pattern="#,##0"/> งาน
			
			                    <fmt:formatNumber
			                        value="${bfTotalSquareWah mod 100}"
			                        pattern="#,##0.##"/> ตร.ว.
			
			                </strong>
			
			                <span class="bf-area-summary-plots">
			
			                    <i class="fa-solid fa-layer-group"></i>
			                    ทั้งหมด <strong>${landCount}</strong> แปลง
			
			                </span>
			
			            </div>
			        </div>
			
			    </div>
			
			    <c:choose>
			
			        <c:when test="${not empty lands}">
			
			            <div class="bf-compact-land-list">
			
			                <c:forEach items="${lands}"
			                           var="land"
			                           varStatus="landIndex">
			
			                    <section class="bf-compact-land-item">
			
			                        <div class="bf-compact-land-main">
			
			                            <span class="bf-compact-land-icon">
			                                <i class="fa-solid fa-seedling"></i>
			                            </span>
			
			                            <div class="bf-compact-land-details">
			
			                                <strong class="bf-compact-land-title">
			                                    แปลงที่ ${landIndex.count}
			                                </strong>
			
			                                <div class="bf-compact-land-size">
			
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
			                                        class="bf-compact-deed-btn"
			
			                                        data-front="${pageContext.request.contextPath}/uploads/titledeed/${land.titleDeedImagePath}"
			
			                                        data-back="${pageContext.request.contextPath}/uploads/titledeed/${land.titleDeedBackImagePath}"
			
			                                        onclick="openLandGallery(this.dataset.front, this.dataset.back)">
			
			                                    <i class="fa-regular fa-images"></i>
			
			                                    <span>ดูรูปเอกสารสิทธิ์</span>
			
			                                    <i class="fa-solid fa-arrow-up-right-from-square"></i>
			
			                                </button>
			
			                            </c:when>
			
			                            <c:otherwise>
			
			                                <span class="bf-compact-deed-unavailable">
			
			                                    <i class="fa-regular fa-image"></i>
			
			                                    ไม่มีรูปเอกสาร
			
			                                </span>
			
			                            </c:otherwise>
			
			                        </c:choose>
			
			                    </section>
			
			                </c:forEach>
			
			            </div>
			
			        </c:when>
			
			        <c:otherwise>
			
			            <div class="bf-empty-state">
			
			                <i class="fa-solid fa-map-location-dot"></i>
			
			                <strong>
			                    ยังไม่มีข้อมูลแปลงที่ลงทะเบียน
			                </strong>
			
			                <p>
			                    ไม่พบแปลงเพาะปลูกของเกษตรกรรายนี้ในรอบนี้
			                </p>
			
			            </div>
			
			        </c:otherwise>
			
			    </c:choose>
			
			</article>
            

            <article class="bf-panel bf-schedule-panel" aria-label="กำหนดวันปลูกและวันเก็บเกี่ยว">
                <div class="bf-panel-header">
                    <div class="bf-panel-heading">
                        <div class="bf-panel-icon green"><i class="fa-regular fa-calendar-days"></i></div>
                        <div>
                            <span class="bf-eyebrow">FARMING SCHEDULE</span>
                            <h3>กำหนดการเพาะปลูก</h3>
                            <p>แสดงช่วงวันที่เริ่มและสิ้นสุดตามแผนของรอบเพาะปลูก</p>
                        </div>
                    </div>
                </div>
                <div class="bf-date-grid bf-period-grid">
                    <div class="bf-date-card plant">
                        <span class="bf-date-icon"><i class="fa-solid fa-seedling"></i></span>
                        <div class="bf-date-main">
                            <span>ช่วงเพาะปลูกและดูแล</span>
                            <strong class="bf-date-range">
                                <c:choose>
                                    <c:when test="${not empty growingStartDate and not empty growingEndDate}">
                                        <time class="bf-thai-date" data-date="${growingStartDate}"><c:out value="${growingStartDate}"/></time>
                                        <span class="bf-range-divider">–</span>
                                        <time class="bf-thai-date" data-date="${growingEndDate}"><c:out value="${growingEndDate}"/></time>
                                    </c:when>
                                    <c:when test="${not empty register.scheduledPlantDate}">
                                        <time class="bf-thai-date" data-date="${register.scheduledPlantDate}"><c:out value="${register.scheduledPlantDate}"/></time>
                                    </c:when>
                                    <c:otherwise>ยังไม่กำหนดช่วงเวลา</c:otherwise>
                                </c:choose>
                            </strong>
                            <small>เริ่มปลูกและดูแลแปลงตามกำหนดการ</small>
                        </div>
                    </div>
                    <div class="bf-date-card harvest">
                        <span class="bf-date-icon"><i class="fa-solid fa-basket-shopping"></i></span>
                        <div class="bf-date-main">
                            <span>ช่วงเก็บเกี่ยว</span>
                            <strong class="bf-date-range">
                                <c:choose>
                                    <c:when test="${not empty harvestStartDate and not empty harvestEndDate}">
                                        <time class="bf-thai-date" data-date="${harvestStartDate}"><c:out value="${harvestStartDate}"/></time>
                                    </c:when>
                                    <c:when test="${not empty register.scheduledHarvestDate}">
                                        <time class="bf-thai-date" data-date="${register.scheduledHarvestDate}"><c:out value="${register.scheduledHarvestDate}"/></time>
                                    </c:when>
                                    <c:otherwise>ยังไม่กำหนดช่วงเวลา</c:otherwise>
                                </c:choose>
                            </strong>
                            <small>วันเริ่มและสิ้นสุดเก็บเกี่ยวตามแผน</small>
                        </div>
                    </div>
                </div>
            </article>

            <article class="bf-panel bf-allocation-panel" aria-label="ปัจจัยการผลิตที่ได้รับ">
                <div class="bf-panel-header bf-allocation-header">
                    <div class="bf-panel-heading">
                        <div class="bf-panel-icon amber"><i class="fa-solid fa-boxes-stacked"></i></div>
                        <div>
                            <span class="bf-eyebrow">INITIAL ALLOCATION</span>
                            <h3>ปุ๋ยและหัวพันธุ์ที่ได้รับ</h3>
                            <p>รายละเอียดหัวพันธุ์และปุ๋ยที่โบรกเกอร์จัดสรรให้เกษตรกรรายนี้</p>
                        </div>
                    </div>
                    <c:if test="${not empty initialAllocation}">
                        <div class="bf-allocation-actions">
                            <span class="bf-allocation-count">${fn:length(initialAllocation.details)} รายการ</span>
                            <button class="bf-allocation-toggle" type="button"
                                    data-bs-toggle="collapse" data-bs-target="#brokerAllocationDetails"
                                    aria-controls="brokerAllocationDetails" aria-expanded="false">
                                <i class="fa-solid fa-list"></i> ดูรายการทั้งหมด
                                <i class="fa-solid fa-chevron-down"></i>
                            </button>
                        </div>
                    </c:if>
                </div>
                <div class="collapse ${empty initialAllocation ? 'show' : ''}" id="brokerAllocationDetails">
                    <c:choose>
                        <c:when test="${not empty initialAllocation and not empty initialAllocation.details}">
                            <div class="bf-allocation-list">
                                <c:forEach items="${initialAllocation.details}" var="detail">
                                    <div class="bf-allocation-item">
                                        <div class="bf-allocation-info">
                                            <span class="bf-allocation-icon ${detail.item.itemType eq 'SEED' ? 'seed' : 'fertilizer'}">
                                                <i class="fa-solid ${detail.item.itemType eq 'SEED' ? 'fa-seedling' : 'fa-flask'}"></i>
                                            </span>
                                            <div>
                                                <h4><c:out value="${detail.item.itemName}"/></h4>
                                                <span class="bf-type-label ${detail.item.itemType eq 'SEED' ? 'seed' : 'fertilizer'}">${detail.item.itemType eq 'SEED' ? 'หัวพันธุ์' : 'ปุ๋ย'}</span>
                                                <c:if test="${not empty detail.cause}">
                                                    <p><c:out value="${detail.cause}"/></p>
                                                </c:if>
                                            </div>
                                        </div>
                                        <div class="bf-allocation-numbers">
                                            <div><span>จำนวน</span><strong><fmt:formatNumber value="${detail.qty}" pattern="#,##0"/> <small><c:out value="${detail.item.unit}"/></small></strong></div>
                                            <div><span>ราคาต่อหน่วย</span><strong>฿<fmt:formatNumber value="${detail.unitPrice}" pattern="#,##0.00"/></strong></div>
                                            <div class="bf-amount"><span>มูลค่ารวม</span><strong>฿<fmt:formatNumber value="${detail.totalPrice}" pattern="#,##0.00"/></strong></div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="bf-empty-state compact">
                                <i class="fa-solid fa-box-open"></i>
                                <strong>ยังไม่มีข้อมูลปัจจัยการผลิต</strong>
                                <p>ไม่พบหัวพันธุ์หรือปุ๋ยที่จัดสรรให้เกษตรกรรายนี้</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </article>
        </section>


    <%-- =================================================
     PROBLEM REPORT
================================================== --%>

<div class="tab-pane fade
            ${activeTab eq 'monitoring'
              ? 'show active'
              : ''}"
     id="monitoring-pane">


    <section class="content-card broker-problem-section">


        <%-- =================================================
             HEADER
        ================================================== --%>

        <div class="section-heading">


            <div class="section-heading-icon orange">

                <i class="fa-solid fa-triangle-exclamation"></i>

            </div>


            <div>

                <span class="eyebrow">
                    FARMER PROBLEM REPORT
                </span>

                <h2>
                    รายงานปัญหาจากเกษตรกร
                </h2>

                <p>
                    ตรวจสอบปัญหาที่เกษตรกรแจ้ง
                    พร้อมให้คำแนะนำและตอบกลับแต่ละรายงาน
                </p>

            </div>


            <span class="section-counter">

                ${fn:length(monitorings)}

                <small>
                    รายงาน
                </small>

            </span>


        </div>



        <%-- =================================================
             REPORTS
        ================================================== --%>

        <c:choose>


            <c:when test="${not empty monitorings}">


                <div class="broker-problem-list">


                    <c:forEach items="${monitorings}"
                               var="monitoring">


                        <article class="broker-problem-card">


                            <%-- =====================================
                                 CARD HEADER
                            ====================================== --%>

                            <button type="button"
                                    class="broker-problem-head collapsed"
                                    data-bs-toggle="collapse"
                                    data-bs-target="#brokerProblemReport${monitoring.monitoringId}"
                                    aria-expanded="false"
                                    aria-controls="brokerProblemReport${monitoring.monitoringId}">


                                <div class="broker-problem-head-left">


                                    <div class="broker-problem-number">

                                        ${monitoring.weekNumber}

                                    </div>


                                    <div class="broker-problem-title">


                                        <span>
                                            รายงานปัญหาครั้งที่
                                            ${monitoring.weekNumber}
                                        </span>


                                        <h3>

                                            <c:choose>

                                                <c:when test="${monitoring.problemType eq 'LATE_BLIGHT'}">
                                                    โรคใบไหม้
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'EARLY_BLIGHT'}">
                                                    โรคใบจุด / ใบไหม้ระยะแรก
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'BACTERIAL_WILT'}">
                                                    โรคเหี่ยวจากแบคทีเรีย
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'VIRUS'}">
                                                    อาการคล้ายโรคไวรัส
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'ROT'}">
                                                    โรคเน่า
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'APHID'}">
                                                    เพลี้ยอ่อน
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'BEETLE'}">
                                                    ด้วง / แมลงกัดกิน
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'CATERPILLAR'}">
                                                    หนอนกัดกินใบ
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'OTHER_PEST'}">
                                                    แมลงศัตรูพืชอื่น ๆ
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'LACK_WATER'}">
                                                    ขาดน้ำ
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'TOO_WET'}">
                                                    น้ำมาก / ดินแฉะ
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'WEED_PROBLEM'}">
                                                    ปัญหาวัชพืช
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'YELLOW_LEAF'}">
                                                    ใบเหลือง
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'WILTING'}">
                                                    ต้นเหี่ยว
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'UNEVEN_GROWTH'}">
                                                    การเจริญเติบโตไม่สม่ำเสมอ
                                                </c:when>

                                                <c:when test="${monitoring.problemType eq 'OTHER'}">

                                                    <c:choose>

                                                        <c:when test="${not empty monitoring.otherProblem}">

                                                            <c:out value="${monitoring.otherProblem}"/>

                                                        </c:when>

                                                        <c:otherwise>
                                                            ปัญหาอื่น ๆ
                                                        </c:otherwise>

                                                    </c:choose>

                                                </c:when>

                                                <%-- รองรับข้อมูลเก่า --%>
                                                <c:when test="${monitoring.problemType eq 'NONE'}">
                                                    ไม่พบปัญหา
                                                </c:when>

                                                <c:otherwise>
                                                    <c:out value="${monitoring.problemType}"/>
                                                </c:otherwise>

                                            </c:choose>

                                        </h3>


                                        <div class="broker-problem-meta">


                                            <span>

                                                <i class="fa-regular fa-calendar"></i>

                                                <time class="bf-thai-date" data-date="${monitoring.monitoringDate}"><c:out value="${monitoring.monitoringDate}"/></time>

                                            </span>


                                            <span>

                                                <i class="fa-regular fa-images"></i>

                                                ${fn:length(monitoring.images)}
                                                รูป

                                            </span>


                                        </div>


                                    </div>


                                </div>



                                <%-- สถานะการตอบกลับและลูกศรย่อ/ขยาย --%>
                                <span class="broker-problem-head-right">

                                <%-- =================================
                                     REPLY STATUS
                                ================================== --%>

                                <c:choose>


                                    <c:when test="${not empty monitoring.brokerReply}">


                                        <span class="broker-problem-status replied">

                                            <i class="fa-solid fa-circle-check"></i>

                                            ตอบกลับแล้ว

                                        </span>


                                    </c:when>


                                    <c:otherwise>


                                        <span class="broker-problem-status waiting">

                                            <i class="fa-regular fa-clock"></i>

                                            รอตอบกลับ

                                        </span>


                                    </c:otherwise>


                                </c:choose>

                                    <span class="broker-collapse-arrow" aria-hidden="true">
                                        <i class="fa-solid fa-chevron-down"></i>
                                    </span>
                                </span>

                            </button>


                            <%-- ข้อมูลรายงาน รูปภาพ และฟอร์มตอบกลับภายในส่วนย่อ/ขยาย --%>
                            <div class="collapse" id="brokerProblemReport${monitoring.monitoringId}">
                                <div class="broker-problem-body">


                                <div class="broker-problem-info-grid">


                                    <%-- FIELD CONDITION --%>

                                    <div class="broker-problem-info">


                                        <div class="broker-problem-info-icon">

                                            <i class="fa-solid fa-seedling"></i>

                                        </div>


                                        <div>

                                            <span>
                                                สภาพแปลง
                                            </span>


                                            <strong>

                                                <c:choose>

                                                    <c:when test="${monitoring.fieldCondition eq 'NORMAL'}">
                                                        ปกติ
                                                    </c:when>

                                                    <c:when test="${monitoring.fieldCondition eq 'DRY'}">
                                                        ค่อนข้างแห้ง
                                                    </c:when>

                                                    <c:when test="${monitoring.fieldCondition eq 'WET'}">
                                                        ชื้นมาก / มีน้ำขัง
                                                    </c:when>

                                                    <c:when test="${monitoring.fieldCondition eq 'WEED'}">
                                                        มีวัชพืชมาก
                                                    </c:when>

                                                    <c:otherwise>
                                                        <c:out value="${monitoring.fieldCondition}"/>
                                                    </c:otherwise>

                                                </c:choose>

                                            </strong>

                                        </div>


                                    </div>



                                    <%-- PROBLEM --%>

                                    <div class="broker-problem-info danger">


                                        <div class="broker-problem-info-icon">

                                            <i class="fa-solid fa-bug"></i>

                                        </div>


                                        <div>

                                            <span>
                                                ปัญหาที่แจ้ง
                                            </span>


                                            <strong>

                                                <c:choose>

                                                    <c:when test="${monitoring.problemType eq 'LATE_BLIGHT'}">
                                                        โรคใบไหม้
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'EARLY_BLIGHT'}">
                                                        โรคใบจุด / ใบไหม้ระยะแรก
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'BACTERIAL_WILT'}">
                                                        โรคเหี่ยวจากแบคทีเรีย
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'VIRUS'}">
                                                        อาการคล้ายโรคไวรัส
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'ROT'}">
                                                        โรคเน่า
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'APHID'}">
                                                        เพลี้ยอ่อน
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'BEETLE'}">
                                                        ด้วง / แมลงกัดกิน
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'CATERPILLAR'}">
                                                        หนอนกัดกินใบ
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'OTHER_PEST'}">
                                                        แมลงศัตรูพืชอื่น ๆ
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'LACK_WATER'}">
                                                        ขาดน้ำ
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'TOO_WET'}">
                                                        น้ำมาก / ดินแฉะ
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'WEED_PROBLEM'}">
                                                        ปัญหาวัชพืช
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'YELLOW_LEAF'}">
                                                        ใบเหลือง
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'WILTING'}">
                                                        ต้นเหี่ยว
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'UNEVEN_GROWTH'}">
                                                        การเจริญเติบโตไม่สม่ำเสมอ
                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'OTHER'}">

                                                        <c:choose>

                                                            <c:when test="${not empty monitoring.otherProblem}">
                                                                <c:out value="${monitoring.otherProblem}"/>
                                                            </c:when>

                                                            <c:otherwise>
                                                                ปัญหาอื่น ๆ
                                                            </c:otherwise>

                                                        </c:choose>

                                                    </c:when>

                                                    <c:when test="${monitoring.problemType eq 'NONE'}">
                                                        ไม่พบปัญหา
                                                    </c:when>

                                                    <c:otherwise>
                                                        <c:out value="${monitoring.problemType}"/>
                                                    </c:otherwise>

                                                </c:choose>

                                            </strong>

                                        </div>


                                    </div>


                                </div>



                                <%-- =====================================
                                     FARMER NOTE
                                ====================================== --%>

                                <c:if test="${not empty monitoring.note}">


                                    <div class="broker-farmer-message">


                                        <div class="broker-farmer-message-head">


                                            <span>

                                                <i class="fa-solid fa-user"></i>

                                                รายละเอียดจากเกษตรกร

                                            </span>


                                        </div>


                                        <p>

                                            <c:out value="${monitoring.note}"/>

                                        </p>


                                    </div>


                                </c:if>



                                <%-- =====================================
                                     IMAGES
                                ====================================== --%>

                                <c:if test="${not empty monitoring.images}">


                                    <div class="monitoring-gallery broker-problem-gallery">


                                        <div class="monitoring-gallery-heading">


                                            <span>

                                                <i class="fa-regular fa-images"></i>

                                                รูปภาพประกอบปัญหา

                                                (${monitoring.images.size()} รูป)

                                            </span>


                                            <small>

                                                <i class="fa-solid fa-magnifying-glass-plus"></i>

                                                กดรูปเพื่อดูภาพขนาดใหญ่

                                            </small>


                                        </div>



                                        <div class="monitoring-gallery-grid">


                                            <c:forEach items="${monitoring.images}"
                                                       var="img"
                                                       varStatus="imgSt">


                                                <button type="button"
                                                        class="monitoring-image-btn"
                                                        onclick="openMonitoringGallery(
                                                            ${monitoring.monitoringId},
                                                            ${imgSt.index}
                                                        )">


                                                    <img
                                                        src="${pageContext.request.contextPath}/uploads/monitoring/${img.imagePath}"
                                                        alt="ภาพรายงานปัญหาครั้งที่ ${monitoring.weekNumber} รูปที่ ${imgSt.count}"
                                                    >


                                                    <span class="monitoring-image-overlay">

                                                        <i class="fa-solid fa-magnifying-glass-plus"></i>

                                                    </span>


                                                </button>


                                            </c:forEach>


                                        </div>


                                    </div>


                                </c:if>



                                <%-- =====================================
                                     BROKER RESPONSE AREA
                                ====================================== --%>

                                <div class="broker-response-area">


                                    <div class="broker-response-area-head">


                                        <div class="broker-response-title">


                                            <div class="broker-response-avatar">

                                                <i class="fa-solid fa-user-tie"></i>

                                            </div>


                                            <div>

                                                <span>
                                                    BROKER RESPONSE
                                                </span>

                                                <h4>
                                                    การตอบกลับเกษตรกร
                                                </h4>

                                            </div>


                                        </div>


                                        <c:if test="${not empty monitoring.brokerReply}">


                                            <span class="broker-response-date">

                                                <i class="fa-regular fa-clock"></i>

                                                <c:choose>

                                                    <c:when test="${not empty monitoring.brokerReplyDate}">
                                                        <time class="bf-thai-datetime" data-datetime="${monitoring.brokerReplyDate}"><c:out value="${monitoring.brokerReplyDate}"/></time>
                                                    </c:when>

                                                    <c:otherwise>
                                                        ตอบกลับแล้ว
                                                    </c:otherwise>

                                                </c:choose>

                                            </span>


                                        </c:if>


                                    </div>



                                    <%-- =================================
                                         ALREADY REPLIED
                                    ================================== --%>

                                    <c:if test="${not empty monitoring.brokerReply}">


                                        <div class="broker-existing-reply">


                                            <div class="broker-existing-reply-icon">

                                                <i class="fa-solid fa-circle-check"></i>

                                            </div>


                                            <div>

                                                <span>
                                                    ข้อความที่ส่งให้เกษตรกร
                                                </span>


                                                <p>

                                                    <c:out value="${monitoring.brokerReply}"/>

                                                </p>

                                            </div>


                                        </div>


                                    </c:if>



                                    <%-- =================================
                                         REPLY FORM
                                    ================================== --%>

                                    <%-- ตอบได้เฉพาะรายงานที่ยังไม่มีคำตอบเดิม; รายงานที่ตอบแล้วเป็นแบบอ่านอย่างเดียว --%>
                                    <c:if test="${empty monitoring.brokerReply}">
                                    <form method="post"
                                          action="${pageContext.request.contextPath}/broker/crop-monitoring/reply"
                                          class="broker-reply-form">


                                        <input type="hidden"
                                               name="monitoringId"
                                               value="${monitoring.monitoringId}">


                                        <input type="hidden"
                                               name="cycleId"
                                               value="${cycle.cyleId}">


                                        <input type="hidden"
                                               name="farmerId"
                                               value="${farmer.farmerId}">



                                        <div class="broker-reply-field">


                                            <label for="brokerReply${monitoring.monitoringId}">
                                                พิมพ์คำแนะนำหรือการตอบกลับ
                                            </label>



                                            <textarea
                                                id="brokerReply${monitoring.monitoringId}"
                                                name="brokerReply"
                                                rows="4"
                                                maxlength="1000"
                                                required
                                                placeholder="เช่น แนะนำให้แยกต้นที่พบอาการออกก่อน และตรวจสอบบริเวณใกล้เคียง หากอาการเพิ่มขึ้นให้แจ้งอีกครั้ง"></textarea>


                                            <div class="broker-reply-helper">


                                                <span>

                                                    <i class="fa-solid fa-circle-info"></i>

                                                    ข้อความนี้จะแสดงให้เกษตรกรเห็นในหน้าประวัติรายงานปัญหา

                                                </span>


                                                <small>
                                                    สูงสุด 1,000 ตัวอักษร
                                                </small>


                                            </div>


                                        </div>



                                        <div class="broker-reply-actions">


                                            <button type="submit" class="broker-reply-submit">
                                                <i class="fa-solid fa-paper-plane"></i>
                                                ส่งคำตอบให้เกษตรกร
                                            </button>


                                        </div>


                                    </form>
                                    </c:if>


                                </div>


                                </div>
                            </div>


                        </article>


                    </c:forEach>


                </div>


            </c:when>



            <%-- =================================================
                 EMPTY
            ================================================== --%>

            <c:otherwise>


                <div class="empty-state problem-empty-state">


                    <i class="fa-regular fa-comments"></i>


                    <h3>
                        ยังไม่มีรายงานปัญหา
                    </h3>


                    <p>
                        เมื่อเกษตรกรแจ้งปัญหาเกี่ยวกับโรค แมลง
                        หรือสภาพแปลง รายการจะแสดงในส่วนนี้
                    </p>


                </div>


            </c:otherwise>


        </c:choose>


    </section>


</div>



        <%-- =================================================
             REQUISITION
        ================================================== --%>

        <div class="tab-pane fade
                    ${activeTab eq 'requisition'
                      ? 'show active'
                      : ''}"
             id="requisition-pane">


            <section class="content-card">


                <div class="section-heading">


                    <div class="section-heading-icon orange">

                        <i class="fa-solid fa-file-circle-plus"></i>

                    </div>


                    <div>

                        <span class="eyebrow">
                            ITEM REQUISITION
                        </span>


                        <h2>
                            ใบเบิกเของเกษตรกร
                        </h2>


                        <p>
                            ตรวจสอบใบเบิกยาและสารเคมีของเกษตรกรรายนี้
                        </p>

                    </div>


                </div>



                <div class="requisition-kpi-grid">


                    <div class="req-kpi total">

                        <span>
                            ทั้งหมด
                        </span>

                        <strong>
                            ${requisitionTotal}
                        </strong>

                        <small>
                            ใบ
                        </small>

                    </div>


                    <div class="req-kpi waiting">

                        <span>
                            รอพิจารณา
                        </span>

                        <strong>
                            ${requisitionSubmittedCount}
                        </strong>

                        <small>
                            ใบ
                        </small>

                    </div>


                    <div class="req-kpi approved">

                        <span>
                            อนุมัติแล้ว
                        </span>

                        <strong>
                            ${requisitionApprovedCount}
                        </strong>

                        <small>
                            ใบ
                        </small>

                    </div>


                    <div class="req-kpi rejected">

                        <span>
                            ไม่อนุมัติ
                        </span>

                        <strong>
                            ${requisitionRejectedCount}
                        </strong>

                        <small>
                            ใบ
                        </small>

                    </div>


                </div>



                <c:choose>


                    <c:when test="${not empty requisitions}">


                        <div class="requisition-list">


                            <c:forEach items="${requisitions}"
                                       var="req">


                                <article class="requisition-card">


                                    <div class="req-main">


                                        <div class="req-icon">

                                            <i class="fa-solid fa-file-lines"></i>

                                        </div>


                                        <div>


                                            <div class="req-title">


                                                <h3>

                                                    REQ${req.requisitionId}

                                                </h3>


                                                <c:choose>


                                                    <c:when test="${req.status eq 'SUBMITTED'}">

                                                        <span class="req-status submitted">

                                                            รอพิจารณา

                                                        </span>

                                                    </c:when>


                                                    <c:when test="${req.status eq 'APPROVED'}">

                                                        <span class="req-status approved">

                                                            อนุมัติแล้ว

                                                        </span>

                                                    </c:when>


                                                    <c:otherwise>

                                                        <span class="req-status rejected">

                                                            ไม่อนุมัติ

                                                        </span>

                                                    </c:otherwise>


                                                </c:choose>


                                            </div>



                                            <div class="req-meta">


                                                <span>

                                                    <i class="fa-regular fa-calendar"></i>

                                                    ${req.submitDate}

                                                </span>


                                                <span>

                                                    <i class="fa-solid fa-box"></i>

                                                    ${fn:length(req.details)}

                                                    รายการ

                                                </span>


                                            </div>


                                        </div>


                                    </div>



                                    <a href="${pageContext.request.contextPath}/broker/requisition/${req.requisitionId}"
                                       class="req-view-btn">


                                        <i class="fa-regular fa-eye"></i>


                                        <c:choose>

                                            <c:when test="${req.status eq 'SUBMITTED'}">

                                                ตรวจสอบใบเบิก

                                            </c:when>

                                            <c:otherwise>

                                                ดูรายละเอียด

                                            </c:otherwise>

                                        </c:choose>


                                    </a>


                                </article>


                            </c:forEach>


                        </div>


                    </c:when>


                    <c:otherwise>


                        <div class="empty-state">


                            <i class="fa-regular fa-file-lines"></i>


                            <h3>
                                ยังไม่มีใบเบิกเพิ่มเติม
                            </h3>


                            <p>
                                เกษตรกรรายนี้ยังไม่ได้ส่งใบเบิกเพิ่มเติม
                            </p>


                        </div>


                    </c:otherwise>


                </c:choose>


            </section>


        </div>



        <%-- =================================================
             PERFORMANCE
        ================================================== --%>

        <div class="tab-pane fade
                    ${activeTab eq 'performance'
                      ? 'show active'
                      : ''}"
             id="performance-pane">


            <%-- สรุปต้นทุนให้ตรงกับทุกรายการที่แสดงในตารางด้านล่าง --%>
            <c:set var="bfCostRequisitions" value="${not empty allRequisitions ? allRequisitions : requisitions}"/>
            <c:set var="bfDisplayCost" value="${0}"/>
            <c:set var="bfHasCostRows" value="false"/>
            <c:if test="${not empty initialAllocation and not empty initialAllocation.details}">
                <c:set var="bfHasCostRows" value="true"/>
                <c:forEach items="${initialAllocation.details}" var="bfInitialSum">
                    <c:set var="bfDisplayCost" value="${bfDisplayCost + (empty bfInitialSum.totalPrice ? 0 : bfInitialSum.totalPrice)}"/>
                </c:forEach>
            </c:if>
            <c:forEach items="${bfCostRequisitions}" var="bfReqSum">
                <c:if test="${bfReqSum.status eq 'APPROVED' and bfReqSum.requisitionType ne 'INITIAL_ALLOCATION' and not empty bfReqSum.details}">
                    <c:set var="bfHasCostRows" value="true"/>
                    <c:forEach items="${bfReqSum.details}" var="bfAdditionalSum">
                        <c:set var="bfDisplayCost" value="${bfDisplayCost + (empty bfAdditionalSum.totalPrice ? 0 : bfAdditionalSum.totalPrice)}"/>
                    </c:forEach>
                </c:if>
            </c:forEach>
            <c:set var="bfHasPurchase" value="${not empty purchases}"/>
            <c:set var="bfDisplayRevenue" value="${bfHasPurchase ? (empty performance.totalRevenue ? 0 : performance.totalRevenue) : 0}"/>
            <c:set var="bfDisplayNet" value="${bfHasPurchase ? (bfDisplayRevenue - bfDisplayCost) : 0}"/>

            <section class="performance-summary-grid">


                <article class="finance-summary-card revenue">

                    <span>
                        รายรับจากการขายผลผลิต
                    </span>


                    <strong>

                        ฿<fmt:formatNumber
                            value="${bfDisplayRevenue}"
                            pattern="#,##0.00"/>

                    </strong>

                </article>



                <article class="finance-summary-card cost">

                    <span>
                        ต้นทุนรวม ณ ปัจจุบัน
                    </span>


                    <strong>

                        ฿<fmt:formatNumber
                            value="${bfDisplayCost}"
                            pattern="#,##0.00"/>

                    </strong>

                </article>



                <article class="finance-summary-card net">

                    <span>
                        รายได้สุทธิ
                    </span>


                    <strong class="${bfDisplayNet lt 0
                                    ? 'negative'
                                    : 'positive'}">

                        ฿<fmt:formatNumber
                            value="${bfDisplayNet}"
                            pattern="#,##0.00"/>

                    </strong>

                </article>


            </section>



            <section class="content-card">


                <div class="section-heading">


                    <div class="section-heading-icon blue">

                        <i class="fa-solid fa-scale-balanced"></i>

                    </div>


                    <div>

                        <h2>
                            รายละเอียดการขายผลผลิต
                        </h2>


                        <p>
                            รายการผลผลิตที่รับซื้อจากเกษตรกรรายนี้
                        </p>

                    </div>


                    <span class="section-counter">

                        ${fn:length(purchases)}

                        <small>
                            รายการ
                        </small>

                    </span>


                </div>



                <c:choose>


                    <c:when test="${not empty purchases}">


                        <div class="table-wrapper">


                            <table class="data-table purchase-table">


                                <thead>

                                <tr>

                                    <th>
                                        #
                                    </th>

                                    <th>
                                        วันที่รับซื้อ
                                    </th>

                                    <th>
                                        ผลผลิตทั้งหมด
                                    </th>

                                    <th>
                                        คัดทิ้ง
                                    </th>

                                    <th>
                                        รับซื้อสุทธิ
                                    </th>

                                    <th>
                                        ราคา/กก.
                                    </th>

                                    <th>
                                        ยอดขาย
                                    </th>

                                </tr>

                                </thead>


                                <tbody>


                                <c:forEach items="${purchases}"
                                           var="purchase"
                                           varStatus="st">


                                    <tr>


                                        <td>

                                            <span class="table-number">

                                                ${st.count}

                                            </span>

                                        </td>


                                        <td>

                                            ${purchase.purchaseDate}

                                        </td>


                                        <td>

                                            <fmt:formatNumber
                                                value="${purchase.quantity}"
                                                pattern="#,##0.00"/>

                                            กก.

                                        </td>


                                        <td class="waste-value">

                                            <fmt:formatNumber
                                                value="${purchase.wasteQuantity}"
                                                pattern="#,##0.00"/>

                                            กก.

                                        </td>


                                        <td class="net-quantity">

                                            <fmt:formatNumber
                                                value="${purchase.netQuantity}"
                                                pattern="#,##0.00"/>

                                            กก.

                                        </td>


                                        <td>

                                            <fmt:formatNumber
                                                value="${cycle.purchasePrice}"
                                                pattern="#,##0.00"/>

                                        </td>


                                        <td class="money">

                                            ฿<fmt:formatNumber
                                                value="${purchase.totalPrice}"
                                                pattern="#,##0.00"/>

                                        </td>


                                    </tr>


                                </c:forEach>


                                </tbody>


                                <tfoot>

                                <tr>

                                    <td colspan="2">
                                        รวม
                                    </td>


                                    <td>

                                        <fmt:formatNumber
                                            value="${performance.totalGrossQuantity}"
                                            pattern="#,##0.00"/>

                                        กก.

                                    </td>


                                    <td class="waste-value">

                                        <fmt:formatNumber
                                            value="${performance.totalWasteQuantity}"
                                            pattern="#,##0.00"/>

                                        กก.

                                    </td>


                                    <td class="net-quantity">

                                        <fmt:formatNumber
                                            value="${performance.totalNetQuantity}"
                                            pattern="#,##0.00"/>

                                        กก.

                                    </td>


                                    <td>
                                        -
                                    </td>


                                    <td class="money">

                                        ฿<fmt:formatNumber
                                            value="${performance.totalRevenue}"
                                            pattern="#,##0.00"/>

                                    </td>


                                </tr>

                                </tfoot>


                            </table>


                        </div>


                    </c:when>


                    <c:otherwise>


                        <div class="empty-state">

                            <i class="fa-solid fa-scale-balanced"></i>

                            <h3>
                                ยังไม่มีข้อมูลการขายผลผลิต
                            </h3>

                            <p>
                                เมื่อมีการรับซื้อผลผลิต
                                รายการจะแสดงในส่วนนี้
                            </p>

                        </div>


                    </c:otherwise>


                </c:choose>


            </section>



            <%-- ต้นทุนปัจจัยการผลิตและใบเบิก: ตารางเดียวแบบหน้ารอบปัจจุบัน V20 --%>
            <section class="content-card bf-unified-cost-section">
                <div class="section-heading">
                    <div class="section-heading-icon orange"><i class="fa-solid fa-file-invoice-dollar"></i></div>
                    <div>
                        <h2>ต้นทุนปัจจัยการผลิตและใบเบิก (ณ ปัจจุบัน)</h2>
                        <p>รวมหัวพันธุ์ ปุ๋ย และใบเบิกเพิ่มเติมที่อนุมัติแล้วไว้ในตารางเดียว</p>
                    </div>
                </div>
                <c:choose>
                    <c:when test="${bfHasCostRows}">
                        <div class="table-wrapper bf-unified-cost-wrapper">
                            <table class="data-table bf-unified-cost-table">
                                <thead>
                                    <tr>
                                        <th>รายการ</th>
                                        <th>วันที่อ้างอิง / วันที่ส่งใบเบิก</th>
                                        <th class="bf-num">จำนวน</th>
                                        <th class="bf-num">ราคาต่อหน่วย</th>
                                        <th class="bf-num">ราคารวม</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%-- หัวพันธุ์และปุ๋ย: วันอนุมัติเข้าร่วมเป็นวันอ้างอิง --%>
                                    <c:if test="${not empty initialAllocation and not empty initialAllocation.details}">
                                        <c:forEach items="${initialAllocation.details}" var="detail">
                                            <tr>
                                                <td>
                                                    <strong class="bf-cost-name"><c:out value="${detail.item.itemName}"/></strong>
                                                    <small class="bf-cost-kind initial"><i class="fa-solid fa-seedling"></i> ${detail.item.itemType eq 'SEED' ? 'หัวพันธุ์' : 'ปุ๋ย'}</small>
                                                </td>
                                                <td class="bf-date-cell">
                                                    <c:choose>
                                                        <c:when test="${not empty register.approvedDate}">
                                                            <time class="bf-thai-date" data-date="${register.approvedDate}"><c:out value="${register.approvedDate}"/></time>
                                                            <small>วันที่อนุมัติเข้าร่วม (วันอ้างอิง)</small>
                                                        </c:when>
                                                        <c:otherwise><span class="bf-date-unavailable">ยังไม่ระบุวันที่อ้างอิง</span></c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="bf-num"><fmt:formatNumber value="${detail.qty}" pattern="#,##0.##"/> <c:out value="${detail.item.unit}"/></td>
                                                <td class="bf-num">฿<fmt:formatNumber value="${detail.unitPrice}" pattern="#,##0.00"/></td>
                                                <td class="bf-num bf-cost-money">฿<fmt:formatNumber value="${detail.totalPrice}" pattern="#,##0.00"/></td>
                                            </tr>
                                        </c:forEach>
                                    </c:if>
                                    <%-- ใบเบิกเพิ่มเติมที่อนุมัติ: ใช้วันส่งใบเบิกจริง --%>
                                    <c:forEach items="${bfCostRequisitions}" var="req">
                                        <c:if test="${req.status eq 'APPROVED' and req.requisitionType ne 'INITIAL_ALLOCATION' and not empty req.details}">
                                            <c:forEach items="${req.details}" var="detail">
                                                <tr>
                                                    <td>
                                                        <strong class="bf-cost-name"><c:out value="${detail.item.itemName}"/></strong>
                                                        <small class="bf-cost-kind additional"><i class="fa-solid fa-file-circle-check"></i> ใบเบิก REQ${req.requisitionId}</small>
                                                    </td>
                                                    <td class="bf-date-cell">
                                                        <c:choose>
                                                            <c:when test="${not empty req.submitDate}">
                                                                <time class="bf-thai-date" data-date="${req.submitDate}"><c:out value="${req.submitDate}"/></time>
                                                                <small>วันที่ส่งใบเบิก</small>
                                                            </c:when>
                                                            <c:otherwise><span class="bf-date-unavailable">ยังไม่มีวันที่ส่งใบเบิก</span></c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="bf-num"><fmt:formatNumber value="${detail.qty}" pattern="#,##0.##"/> <c:out value="${detail.item.unit}"/></td>
                                                    <td class="bf-num">฿<fmt:formatNumber value="${detail.unitPrice}" pattern="#,##0.00"/></td>
                                                    <td class="bf-num bf-cost-money">฿<fmt:formatNumber value="${detail.totalPrice}" pattern="#,##0.00"/></td>
                                                </tr>
                                            </c:forEach>
                                        </c:if>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <i class="fa-solid fa-box-open"></i>
                            <h3>ยังไม่มีรายการต้นทุน</h3>
                            <p>รายการหัวพันธุ์ ปุ๋ย และใบเบิกที่อนุมัติจะแสดงที่นี่</p>
                        </div>
                    </c:otherwise>
                </c:choose>
                <div class="bf-cost-grand-total">
                    <span>ต้นทุนรวม ณ ปัจจุบัน (หัวพันธุ์ + ปุ๋ย + ใบเบิกที่อนุมัติ)</span>
                    <strong>฿<fmt:formatNumber value="${bfDisplayCost}" pattern="#,##0.00"/></strong>
                </div>
            </section>


        </div>


    </div>


</main>



<%-- =====================================================
     IMAGE VIEWER
====================================================== --%>

<div id="imageViewer"
     class="image-viewer">


    <button type="button"
            class="viewer-close"
            onclick="closeGallery()">

        <i class="fa-solid fa-xmark"></i>

    </button>


    <button type="button"
            class="viewer-arrow left"
            onclick="prevImage()">

        <i class="fa-solid fa-chevron-left"></i>

    </button>


    <div class="viewer-content">


        <img id="viewerImage"
             src=""
             alt="ภาพขยาย">


        <div id="imageCounter"
             class="image-counter">

            1 / 1

        </div>


    </div>


    <button type="button"
            class="viewer-arrow right"
            onclick="nextImage()">

        <i class="fa-solid fa-chevron-right"></i>

    </button>


</div>

<c:if test="${canAddPurchase}">

    <div class="modal fade"
         id="purchaseModal"
         tabindex="-1"
         aria-labelledby="purchaseModalLabel"
         aria-hidden="true">

        <div class="modal-dialog modal-dialog-centered">

            <div class="modal-content purchase-modal-card">


                <div class="modal-header purchase-modal-header">

                    <div>

                        <span class="modal-badge-mini">
                            HARVEST PURCHASE
                        </span>

                        <h4 id="purchaseModalLabel"
                            class="mb-0 fs-5 fw-bold">

                            <i class="fa-solid fa-scale-balanced me-1"></i>

                            บันทึกการรับซื้อผลผลิต

                        </h4>

                        <p class="mb-0 modal-subtext">

                            ${farmer.firstname}
                            ${farmer.lastname}

                            ·

                            ${cycle.cycleName}

                        </p>

                    </div>


                    <button type="button"
                            class="btn-close"
                            data-bs-dismiss="modal"
                            aria-label="Close">
                    </button>

                </div>


                <form action="${pageContext.request.contextPath}/broker/purchase/create"
                      method="post"
                      onsubmit="return confirmPurchase();">


                    <input type="hidden"
                           name="registerId"
                           value="${register.registerId}">


                    <input type="hidden"
                           name="cycleId"
                           value="${cycle.cyleId}">


                    <input type="hidden"
                           name="farmerId"
                           value="${farmer.farmerId}">


                    <input type="hidden"
                           name="purchaseDate"
                           value="${today}">


                    <div class="modal-body p-4">


                        <div class="purchase-context-banner">


                            <div class="context-item">

                                <span>
                                    เกษตรกร
                                </span>

                                <strong>
                                    ${farmer.firstname}
                                    ${farmer.lastname}
                                </strong>

                            </div>


                            <div class="context-item">

                                <span>
                                    รอบเพาะปลูก
                                </span>

                                <strong>
                                    ${cycle.cycleName}
                                </strong>

                            </div>


                            <div class="context-item">

                                <span>
                                    ราคารับซื้อ
                                </span>

                                <strong class="purchase-price">

                                    ฿<fmt:formatNumber
                                        value="${cycle.purchasePrice}"
                                        pattern="#,##0.00"/>

                                    /กก.

                                </strong>

                            </div>


                            <div class="context-item">

                                <span>
                                    วันที่รับซื้อ
                                </span>

                                <strong>
                                    ${today}
                                </strong>

                            </div>

                        </div>


                        <div class="purchase-form-group">

                            <label for="purchaseQuantity">

                                ปริมาณผลผลิตทั้งหมด

                                <span class="required">*</span>

                            </label>


                            <div class="input-unit-wrap">

                                <input type="number"
                                       id="purchaseQuantity"
                                       name="quantity"
                                       class="purchase-input"
                                       min="0.01"
                                       step="0.01"
                                       placeholder="0.00"
                                       required
                                       oninput="calculatePurchaseTotal()">

                                <span class="unit-text">
                                    กก.
                                </span>

                            </div>

                        </div>


                        <div class="purchase-form-group">

                            <label for="wasteQuantity">

                                ปริมาณของเสีย / คัดทิ้ง

                            </label>


                            <div class="input-unit-wrap">

                                <input type="number"
                                       id="wasteQuantity"
                                       name="wasteQuantity"
                                       class="purchase-input"
                                       min="0"
                                       step="0.01"
                                       value="0"
                                       oninput="calculatePurchaseTotal()">

                                <span class="unit-text">
                                    กก.
                                </span>

                            </div>


                            <small class="purchase-help">

                                เช่น หัวเน่า หัวเสีย หรือผลผลิตที่ไม่ได้มาตรฐาน

                            </small>

                        </div>


                        <div class="purchase-calculation-card">


                            <div class="calc-row">

                                <span>
                                    ผลผลิตทั้งหมด
                                </span>

                                <strong id="summaryQuantity">
                                    0.00 กก.
                                </strong>

                            </div>


                            <div class="calc-row waste">

                                <span>
                                    หักของเสีย / คัดทิ้ง
                                </span>

                                <strong id="summaryWaste">
                                    - 0.00 กก.
                                </strong>

                            </div>


                            <div class="calc-divider"></div>


                            <div class="calc-row net">

                                <span>
                                    ปริมาณสุทธิที่รับซื้อ
                                </span>

                                <strong id="summaryNetQuantity">
                                    0.00 กก.
                                </strong>

                            </div>


                            <div class="calc-row">

                                <span>
                                    ราคารับซื้อ
                                </span>

                                <strong>

                                    ฿<fmt:formatNumber
                                        value="${cycle.purchasePrice}"
                                        pattern="#,##0.00"/>

                                    /กก.

                                </strong>

                            </div>


                            <div class="calc-row total">

                                <span>
                                    ยอดรับซื้อรวม
                                </span>

                                <strong id="purchaseTotalPreview">
                                    ฿0.00
                                </strong>

                            </div>

                        </div>


                    </div>


                    <div class="modal-footer">

                        <button type="button"
                                class="btn-purchase-cancel"
                                data-bs-dismiss="modal">

                            ยกเลิก

                        </button>


                        <button type="submit"
                                class="btn-purchase-confirm">

                            <i class="fa-solid fa-floppy-disk"></i>

                            บันทึกการรับซื้อ

                        </button>

                    </div>


                </form>


            </div>

        </div>

    </div>

</c:if>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


<script>

/* =========================================================
   IMAGE VIEWER
========================================================= */

let galleryImages = [];

let currentIndex = 0;


function openLandGallery(
        frontImage,
        backImage) {


    galleryImages = [];


    if (
        frontImage
        &&
        !frontImage.includes("null")
        &&
        !frontImage.endsWith("/")
    ) {

        galleryImages.push(
            frontImage
        );
    }


    if (
        backImage
        &&
        !backImage.includes("null")
        &&
        !backImage.endsWith("/")
    ) {

        galleryImages.push(
            backImage
        );
    }


    if (
        galleryImages.length === 0
    ) {

        alert(
            "ไม่พบรูปเอกสารโฉนด"
        );

        return;
    }


    currentIndex = 0;


    showCurrentImage();


    document
        .getElementById(
            "imageViewer"
        )
        .style.display =
            "flex";
}


/* =========================================================
   MONITORING GALLERIES
========================================================= */

const monitoringGalleries = {

    <c:forEach items="${monitorings}"
               var="monitoring"
               varStatus="monitoringSt">

        "${monitoring.monitoringId}": [

            <c:forEach items="${monitoring.images}"
                       var="img"
                       varStatus="imgSt">

                "${pageContext.request.contextPath}/uploads/monitoring/${img.imagePath}"${not imgSt.last ? ',' : ''}

            </c:forEach>

        ]${not monitoringSt.last ? ',' : ''}

    </c:forEach>

};


/* =========================================================
   OPEN MONITORING GALLERY
========================================================= */

function openMonitoringGallery(
        monitoringId,
        imageIndex
) {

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


function showCurrentImage() {

    if (
        galleryImages.length === 0
    ) {
        return;
    }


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
        .textContent =
            (currentIndex + 1)
            + " / "
            + galleryImages.length;
}


function nextImage() {

    if (
        galleryImages.length === 0
    ) {
        return;
    }


    currentIndex =
        (
            currentIndex
            + 1
        )
        %
        galleryImages.length;


    showCurrentImage();
}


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


function closeGallery() {

    document
        .getElementById(
            "imageViewer"
        )
        .style.display =
            "none";


    document
        .getElementById(
            "viewerImage"
        )
        .src =
            "";
}


/* =========================================================
   MAIN TABS -> URL
========================================================= */

document
    .querySelectorAll(
        ".detail-tabs .nav-link"
    )
    .forEach(
        function(button) {


            button.addEventListener(
                "shown.bs.tab",
                function() {


                    let tab =
                        "overview";


                    if (
                        button.dataset.bsTarget
                        === "#monitoring-pane"
                    ) {

                        tab =
                            "monitoring";
                    }


                    if (
                        button.dataset.bsTarget
                        === "#requisition-pane"
                    ) {

                        tab =
                            "requisition";
                    }


                    if (
                        button.dataset.bsTarget
                        === "#performance-pane"
                    ) {

                        tab =
                            "performance";
                    }


                    const url =
                        new URL(
                            window.location.href
                        );


                    url.searchParams.set(
                        "tab",
                        tab
                    );


                    window.history
                        .replaceState(
                            {},
                            "",
                            url
                        );

                }
            );

        }
    );


/* =========================================================
   VIEWER KEYBOARD
========================================================= */

document.addEventListener(
    "keydown",
    function(event) {


        const viewer =
            document.getElementById(
                "imageViewer"
            );


        if (
            viewer.style.display
            !== "flex"
        ) {
            return;
        }


        if (
            event.key
            === "Escape"
        ) {

            closeGallery();
        }


        if (
            event.key
            === "ArrowRight"
        ) {

            nextImage();
        }


        if (
            event.key
            === "ArrowLeft"
        ) {

            prevImage();
        }

    }
);
const PURCHASE_PRICE =
    parseFloat(
        "${cycle.purchasePrice}"
    ) || 0;


function calculatePurchaseTotal() {

    const quantityInput =
        document.getElementById(
            "purchaseQuantity"
        );

    const wasteInput =
        document.getElementById(
            "wasteQuantity"
        );


    if (!quantityInput
            || !wasteInput) {

        return;
    }


    let quantity =
        parseFloat(
            quantityInput.value
        ) || 0;


    let waste =
        parseFloat(
            wasteInput.value
        ) || 0;


    if (quantity < 0) {
        quantity = 0;
    }


    if (waste < 0) {
        waste = 0;
    }


    let net =
        quantity - waste;


    if (net < 0) {
        net = 0;
    }


    const total =
        net * PURCHASE_PRICE;


    document
        .getElementById(
            "summaryQuantity"
        )
        .textContent =
            formatPurchaseKg(
                quantity
            );


    document
        .getElementById(
            "summaryWaste"
        )
        .textContent =
            "- "
            + formatPurchaseKg(
                waste
            );


    document
        .getElementById(
            "summaryNetQuantity"
        )
        .textContent =
            formatPurchaseKg(
                net
            );


    document
        .getElementById(
            "purchaseTotalPreview"
        )
        .textContent =
            formatPurchaseMoney(
                total
            );
}


function formatPurchaseKg(value) {

    return value.toLocaleString(
        "th-TH",
        {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        }
    )
    + " กก.";
}


function formatPurchaseMoney(value) {

    return "฿"
        + value.toLocaleString(
            "th-TH",
            {
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            }
        );
}


function confirmPurchase() {

    const quantity =
        parseFloat(
            document
                .getElementById(
                    "purchaseQuantity"
                )
                .value
        ) || 0;


    const waste =
        parseFloat(
            document
                .getElementById(
                    "wasteQuantity"
                )
                .value
        ) || 0;


    if (quantity <= 0) {

        alert(
            "กรุณาระบุปริมาณผลผลิต"
        );

        return false;
    }


    if (waste < 0) {

        alert(
            "ปริมาณของเสียต้องไม่ติดลบ"
        );

        return false;
    }


    if (waste > quantity) {

        alert(
            "ปริมาณของเสียต้องไม่มากกว่าผลผลิตทั้งหมด"
        );

        return false;
    }


    const net =
        quantity - waste;


    const total =
        net * PURCHASE_PRICE;


    return confirm(

        "ยืนยันการรับซื้อผลผลิต?\n\n"

        + "ผลผลิตทั้งหมด: "
        + formatPurchaseKg(quantity)
        + "\n"

        + "ของเสีย/คัดทิ้ง: "
        + formatPurchaseKg(waste)
        + "\n"

        + "รับซื้อสุทธิ: "
        + formatPurchaseKg(net)
        + "\n"

        + "ยอดรับซื้อรวม: "
        + formatPurchaseMoney(total)

    );
}
</script>


<script>
/* Display only: ISO LocalDate YYYY-MM-DD => Thai Buddhist short date */
(function () {
    const monthNames = ["ม.ค.", "ก.พ.", "มี.ค.", "เม.ย.", "พ.ค.", "มิ.ย.", "ก.ค.", "ส.ค.", "ก.ย.", "ต.ค.", "พ.ย.", "ธ.ค."];
    document.querySelectorAll(".bf-thai-date[data-date]").forEach(function (el) {
        const raw = (el.getAttribute("data-date") || "").trim();
        const parts = /^(\d{4})-(\d{1,2})-(\d{1,2})$/.exec(raw);
        if (!parts) return;
        const year = Number(parts[1]);
        const month = Number(parts[2]);
        const day = Number(parts[3]);
        if (month < 1 || month > 12 || day < 1 || day > 31) return;
        el.textContent = day + " " + monthNames[month - 1] + " " + (year + 543);
    });
    document.querySelectorAll(".bf-thai-datetime[data-datetime]").forEach(function (el) {
        const raw = (el.getAttribute("data-datetime") || "").trim();
        const parts = /^(\d{4})-(\d{1,2})-(\d{1,2})[T\s](\d{1,2}):(\d{2})/.exec(raw);
        if (!parts) return;
        const year = Number(parts[1]);
        const month = Number(parts[2]);
        const day = Number(parts[3]);
        const hour = Number(parts[4]);
        const minute = Number(parts[5]);
        if (month < 1 || month > 12 || day < 1 || day > 31 || hour > 23 || minute > 59) return;
        el.textContent = day + " " + monthNames[month - 1] + " " + (year + 543)
            + " เวลา " + String(hour).padStart(2,"0") + ":" + String(minute).padStart(2,"0") + " น.";
    });
})();
</script>
</body>

