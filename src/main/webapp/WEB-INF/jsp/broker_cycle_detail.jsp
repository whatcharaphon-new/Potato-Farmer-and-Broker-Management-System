<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="th">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        รายละเอียดรอบการเพาะปลูก - โบรกเกอร์
    </title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_cycle_detail.css?v=17">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">

    <script defer src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>
</head>

<body>

<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="cycle"/>
</jsp:include>

<main class="page-container">

    <c:if test="${param.saleSuccess eq 'true' || saleSuccess}">
        <div class="alert alert-success custom-alert">
            <i class="fa-solid fa-circle-check me-2"></i>
            บันทึกการขายผลผลิตเรียบร้อยแล้ว
        </div>
    </c:if>

    <c:if test="${not empty param.saleError || not empty saleError}">
        <div class="alert alert-danger custom-alert">
            <i class="fa-solid fa-circle-exclamation me-2"></i>
            ${not empty param.saleError ? param.saleError : saleError}
        </div>
    </c:if>

    <section class="page-header">
        <div class="header-left">
            <a href="${pageContext.request.contextPath}/broker/cycles" class="back-btn" title="กลับไปหน้ารอบเพาะปลูก">
                <i class="fa-solid fa-arrow-left"></i>
            </a>

            <div class="header-icon-box">
                <i class="fa-solid fa-calendar-week"></i>
            </div>

            <div>
                <div class="header-label-row">
                    <span class="sub-badge">
                        CYCLE MANAGEMENT
                    </span>
                    <span class="cycle-id-pill">
                        <i class="fa-solid fa-hashtag"></i>
                        CC${cycle.cyleId}
                    </span>
                </div>

                <h1>
                    ${cycle.cycleName}
                </h1>

                <p>
                    ตรวจสอบข้อมูลรอบเพาะปลูก ปัจจัยการผลิต การรับซื้อ และผลประกอบการของโบรกเกอร์
                </p>
            </div>
        </div>

        <div class="action-btn-group">
            <a href="${pageContext.request.contextPath}/broker/cycle/${cycle.cyleId}/farmers" class="action-btn farmers">
                <i class="fa-solid fa-users-gear"></i>
                จัดการเกษตรกร
            </a>

			<a href="${pageContext.request.contextPath}/broker/cycle/edit/${cycle.cyleId}"
			   class="action-btn edit">
			    <i class="fa-solid fa-pen-to-square"></i>
			    แก้ไขรอบ
			</a>
        </div>
    </section>

    <section class="cycle-tab-container">
        <ul class="nav nav-pills cycle-tabs" id="cycleTab" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="overview-tab" data-bs-toggle="pill" data-bs-target="#overview-pane" type="button" role="tab">
                    <i class="fa-solid fa-circle-info"></i>
                    ภาพรวมรอบ
                </button>
            </li>

            <li class="nav-item" role="presentation">
                <button class="nav-link" id="performance-tab" data-bs-toggle="pill" data-bs-target="#performance-pane" type="button" role="tab">
                    <i class="fa-solid fa-chart-line"></i>
                    ผลประกอบการรอบ
                </button>
            </li>
        </ul>
    </section>

    <div class="tab-content" id="cycleTabContent">

        <section class="tab-pane fade show active" id="overview-pane" role="tabpanel" aria-labelledby="overview-tab">
            <div class="status-card">
                <div>
                    <c:choose>
                        <c:when test="${cycle.status eq 'OPEN'}">
                            <span class="cycle-status open">
                                <i class="fa-solid fa-circle-dot"></i>
                                เปิดรับลงทะเบียน
                            </span>
                            <h3>
                                รอบกำลังเปิดรับสมัครเกษตรกร
                            </h3>
                            <p>
                                เกษตรกรสามารถส่งคำขอลงทะเบียนเข้าร่วมรอบได้
                            </p>
                        </c:when>
                        <c:when test="${cycle.status eq 'PROGRESS'}">
                            <span class="cycle-status progress">
                                <i class="fa-solid fa-tractor"></i>
                                กำลังดำเนินการ
                            </span>
                            <h3>
                                รอบเพาะปลูกกำลังดำเนินการ
                            </h3>
                            <p>
                                อยู่ระหว่างเพาะปลูก ติดตามแปลง และรับซื้อผลผลิต
                            </p>
                        </c:when>
                        <c:when test="${cycle.status eq 'CANCEL'}">
                            <span class="cycle-status cancel">
                                <i class="fa-solid fa-ban"></i>
                                ยกเลิกรอบ
                            </span>
                            <h3>
                                รอบเพาะปลูกนี้ถูกยกเลิกแล้ว
                            </h3>
                        </c:when>
                        <c:otherwise>
                            <span class="cycle-status close">
                                <i class="fa-solid fa-lock"></i>
                                ปิดรอบแล้ว
                            </span>
                            <h3>
                                การดำเนินงานของรอบเสร็จสิ้นแล้ว
                            </h3>
                            <p>
                                ไม่สามารถบันทึกการรับซื้อผลผลิตเพิ่มเติมได้
                            </p>
                        </c:otherwise>
                    </c:choose>
                </div>

                <div class="registration-stat">
                    <span>
                        ลงทะเบียน
                    </span>
                    <strong>
                        ${registered}
                        <small>
                            / ${cycle.maxpeople} ราย
                        </small>
                    </strong>
                </div>
            </div>

            <div class="overview-grid">
                <article class="content-card">
                    <div class="card-header">
                        <div class="card-icon blue">
                            <i class="fa-regular fa-calendar-check"></i>
                        </div>
                        <div>
                            <h3>
                                กำหนดการรอบเพาะปลูก
                            </h3>
                            <span>
                                วันที่สำคัญของรอบ
                            </span>
                        </div>
                    </div>

                    <div class="timeline-list">
                        <div class="timeline-row pink">
                            <i class="fa-regular fa-calendar-plus"></i>
                            <div>
                                <span>
                                    เปิดรับลงทะเบียน
                                </span>
                                <strong>
                                    ${cycle.openRegDate}
                                </strong>
                            </div>
                        </div>

                        <div class="timeline-row red">
                            <i class="fa-regular fa-calendar-xmark"></i>
                            <div>
                                <span>
                                    ปิดรับลงทะเบียน
                                </span>
                                <strong>
                                    ${cycle.endRegDate}
                                </strong>
                            </div>
                        </div>

                        <div class="timeline-row blue">
                            <i class="fa-solid fa-tractor"></i>
                            <div>
                                <span>
                                    วันเริ่มปลูก
                                </span>
                                <strong>
                                    ${cycle.plantDate}
                                </strong>
                            </div>
                        </div>

                        <div class="timeline-row green">
                            <i class="fa-solid fa-basket-shopping"></i>
                            <div>
                                <span>
                                    วันเริ่มเก็บเกี่ยว
                                </span>
                                <strong>
                                    ${cycle.harvestDate}
                                </strong>
                            </div>
                        </div>
                    </div>
                </article>

                <article class="content-card">
                    <div class="card-header">
                        <div class="card-icon green">
                            <i class="fa-solid fa-seedling"></i>
                        </div>
                        <div>
                            <h3>
                                ข้อมูลรอบและโควตา
                            </h3>
                            <span>
                                พันธุ์ ราคา และจำนวนเกษตรกร
                            </span>
                        </div>
                    </div>

                    <div class="cycle-info-list">
                        <div class="info-row">
                            <div class="info-icon seed">
                                <i class="fa-solid fa-leaf"></i>
                            </div>
                            <div>
                                <span>
                                    พันธุ์มันฝรั่ง
                                </span>
                                <strong>
                                    ${cycle.potatoType}
                                </strong>
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-icon price">
                                <i class="fa-solid fa-tag"></i>
                            </div>
                            <div>
                                <span>
                                    ราคารับซื้อ
                                </span>
                                <strong class="orange">
                                    ฿<fmt:formatNumber value="${cycle.purchasePrice}" pattern="#,##0.00"/>
                                    /กก.
                                </strong>
                            </div>
                        </div>

                        <div class="quota-card">
                            <div class="quota-top">
                                <div>
                                    <span>
                                        จำนวนโควตาเกษตรกร
                                    </span>
                                    <strong>
                                        ${registered}
                                        <small>
                                            / ${cycle.maxpeople} ราย
                                        </small>
                                    </strong>
                                </div>
                                <b>
                                    ${percent}%
                                </b>
                            </div>

                            <div class="quota-track">
                                <div class="quota-fill" style="width:${percent}%;"></div>
                            </div>

                            <div class="quota-bottom">
                                <span>
                                    จำนวนที่เหลือ
                                </span>
                                <strong>
                                    ${remaining} ที่
                                </strong>
                            </div>
                        </div>
                    </div>
                </article>
            </div>
        </section>

        <section class="tab-pane fade" id="performance-pane" role="tabpanel" aria-labelledby="performance-tab">
            <%-- =====================================================
                 FARMER SUMMARY: only approved farmer count
            ===================================================== --%>
            <section class="perf-status-card farmer-summary-card" aria-labelledby="farmer-summary-title">
                <div class="farmer-summary-head">
                    <div class="perf-title-group">
                        <div class="perf-icon-badge">
                            <i class="fa-solid fa-users"></i>
                        </div>
                        <div>
                            <span class="perf-sub-kicker">FARMER SUMMARY</span>
                            <h3 id="farmer-summary-title">สรุปจำนวนเกษตรกร</h3>
                            <p>จำนวนเกษตรกรที่ได้รับอนุมัติให้เข้าร่วมรอบเพาะปลูก</p>
                        </div>
                    </div>
                    <div class="farmer-summary-total">
                        <span>จำนวนเกษตรกร</span>
                        <strong>
                            <fmt:formatNumber value="${performance.approvedFarmerCount}" pattern="#,##0"/>
                            <small>ราย</small>
                        </strong>
                    </div>
                </div>
            </section>

            <%-- =====================================================
                 UNIFIED INPUT COST TABLE
                 SEED + FERTILIZER + CHEMICAL in one list
            ===================================================== --%>
            <article class="content-card perf-allocation-card unified-cost-card">
                <div class="card-header">
                    <div class="card-icon green">
                        <i class="fa-solid fa-boxes-stacked"></i>
                    </div>
                    <div>
                        <h3>รายการต้นทุนปัจจัยการผลิต</h3>
                        <span>รวมยอดแจกแต่ละชนิดของทั้งรอบ ไม่แยกตามเกษตรกร</span>
                    </div>
                </div>

                <%-- Cost tabs: Controller supplies cycleCostRows with original source for every item. --%>
                <div class="cycle-cost-tabs" role="tablist" aria-label="เลือกประเภทต้นทุน">
                    <button type="button" class="cycle-cost-tab active" data-cost-tab="INITIAL" role="tab" aria-selected="true" aria-controls="cycleCostTable"><i class="fa-solid fa-seedling"></i> หัวพันธุ์และปุ๋ย</button>
                    <button type="button" class="cycle-cost-tab" data-cost-tab="REQUISITION" role="tab" aria-selected="false" aria-controls="cycleCostTable"><i class="fa-solid fa-file-invoice"></i> ใบเบิกที่อนุมัติ</button>
                </div>
                <div class="alloc-table-container unified-cost-scroll cycle-cost-table-area">
                    <table class="alloc-custom-table unified-cost-table" id="cycleCostTable">
                        <thead>
                            <tr>
                                <th scope="col">รายการ</th>
                                <th scope="col">แหล่งที่มา</th>
                                <th scope="col" class="text-end">จำนวน</th>
                                <th scope="col" class="text-end">ราคาเฉลี่ย/หน่วย</th>
                                <th scope="col" class="text-end">รวม</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${cycleCostRows}" var="costRow">
                                <tr class="cycle-cost-row" data-cost-group="${costRow.costGroup}" data-cost-amount="${costRow.totalAmount}">
                                    <td>
                                        <div class="alloc-item-cell">
                                            <span class="alloc-icon-pill ${costRow.itemType eq 'SEED' ? 'seed' : costRow.itemType eq 'FERTILIZER' ? 'fertilizer' : 'chemical'}">
                                                <i class="fa-solid ${costRow.itemType eq 'SEED' ? 'fa-seedling' : costRow.itemType eq 'FERTILIZER' ? 'fa-flask' : 'fa-flask-vial'}"></i>
                                            </span>
                                            <div>
                                                <strong class="item-main-name"><c:out value="${costRow.itemName}"/></strong>
                                                <small class="item-unit-text">หน่วย: <c:out value="${costRow.unit}"/></small>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${costRow.costGroup eq 'INITIAL'}">
                                                <span class="cost-source-tag initial">หัวพันธุ์ / ปุ๋ย </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="cost-source-tag requisition">ใบเบิก</span>
                                            </c:otherwise>
                                        </c:choose>
                                        <small class="cost-source-farmer">รวมทั้งหมด <fmt:formatNumber value="${costRow.distributionCount}" pattern="#,##0"/> รายการในรอบนี้</small>
                                    </td>
                                    <td class="text-end"><strong class="alloc-qty-text"><fmt:formatNumber value="${costRow.qty}" pattern="#,##0.##"/> <c:out value="${costRow.unit}"/></strong></td>
                                    <td class="text-end alloc-price-text">฿<fmt:formatNumber value="${costRow.unitPrice}" pattern="#,##0.00"/></td>
                                    <td class="text-end"><strong class="alloc-subtotal-text">฿<fmt:formatNumber value="${costRow.totalAmount}" pattern="#,##0.00"/></strong></td>
                                </tr>
                            </c:forEach>
                            <tr id="cycleCostEmpty" hidden><td colspan="5" class="unified-cost-empty"><i class="fa-solid fa-box-open"></i><strong>ไม่มีรายการในหมวดนี้</strong><span>ลองเลือกแท็บประเภทอื่นเพื่อดูรายการ</span></td></tr>
                        </tbody>
                        <tfoot>
                            <tr>
                                <td colspan="4" class="text-end"><strong id="cycleCostFooterLabel">รวมหัวพันธุ์และปุ๋ย</strong></td>
                                <td class="text-end"><strong id="cycleCostFooterTotal">฿0.00</strong></td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </article>

            <%-- ============================================================
                 PURCHASE DETAILS (รับซื้อจากเกษตรกร)
                 Optional Controller attribute: purchaseDetails
                 List of maps/beans with fields:
                 purchaseDate, farmerName, quantity, wasteQuantity,
                 netQuantity, unitPrice, totalPrice.
                 This is separate from the broker's final product sale.
            ============================================================ --%>
            <article class="content-card perf-purchase-detail-card" aria-labelledby="purchase-detail-heading">
                <div class="card-header purchase-detail-header">
                    <div class="card-icon blue">
                        <i class="fa-solid fa-scale-balanced"></i>
                    </div>
                    <div class="purchase-detail-heading-text">
                        <h3 id="purchase-detail-heading">รายละเอียดการรับซื้อผลผลิต</h3>
                        <span>รายการผลผลิตที่รับซื้อจากเกษตรกรในรอบเพาะปลูกนี้</span>
                    </div>
                    <c:if test="${not empty purchaseDetails}">
                        <span class="purchase-record-count">
                            <i class="fa-solid fa-receipt"></i>
                            ${purchaseDetails.size()} รายการ
                        </span>
                    </c:if>
                </div>

                <div class="purchase-detail-summary" aria-label="ข้อมูลสรุปการรับซื้อ">
                    <div class="purchase-summary-item">
                        <span><i class="fa-solid fa-weight-hanging"></i> ผลผลิตสุทธิที่รับซื้อ</span>
                        <strong>
                            <fmt:formatNumber value="${performance.totalNetQuantity}" pattern="#,##0.00"/>
                            <small>กก.</small>
                        </strong>
                    </div>
                    <div class="purchase-summary-item">
                        <span><i class="fa-solid fa-tag"></i> ราคารับซื้อของรอบ</span>
                        <strong>
                            ฿<fmt:formatNumber value="${cycle.purchasePrice}" pattern="#,##0.00"/>
                            <small>/กก.</small>
                        </strong>
                    </div>
                    <div class="purchase-summary-item highlighted">
                        <span><i class="fa-solid fa-money-bill-wave"></i> มูลค่ารับซื้อรวม</span>
                        <strong>฿<fmt:formatNumber value="${grossPurchaseValue}" pattern="#,##0.00"/></strong>
                    </div>
                </div>


                <c:set var="purchaseGrossTotal" value="${0}"/>
                <c:set var="purchaseFarmerCostTotal" value="${0}"/>
                <c:set var="purchaseFarmerIncomeTotal" value="${0}"/>
                <c:set var="purchaseNetTotal" value="${0}"/>
                <c:set var="purchaseAmountTotal" value="${0}"/>

                <div class="alloc-table-container purchase-detail-table-wrap">
                    <table class="alloc-custom-table purchase-detail-table">
                        <thead>
                            <tr>
                                <th scope="col">วันที่รับซื้อ</th>
                                <th scope="col">เกษตรกร</th>
                                <th scope="col" class="text-end">ต้นทุนของเกษตรกร</th>
                                <th scope="col" class="text-end">ผลผลิตสุทธิ</th>
                                <th scope="col" class="text-end">รายได้</th>
                                <th scope="col" class="text-end">รายได้หลังหักต้นทุน</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty purchaseDetails}">
                                    <c:forEach items="${purchaseDetails}" var="purchase" varStatus="row">
                                        <c:set var="purchaseGrossTotal" value="${purchaseGrossTotal + purchase.quantity}"/>
                                        <c:set var="purchaseFarmerCostTotal" value="${purchaseFarmerCostTotal + purchase.farmerInputCost}"/>
                                        <c:set var="purchaseFarmerIncomeTotal" value="${purchaseFarmerIncomeTotal + purchase.farmerNetIncome}"/>
                                        <c:set var="purchaseNetTotal" value="${purchaseNetTotal + purchase.netQuantity}"/>
                                        <c:set var="purchaseAmountTotal" value="${purchaseAmountTotal + purchase.totalPrice}"/>
                                        <tr>
                                            <td class="purchase-date-cell">
                                                <i class="fa-regular fa-calendar"></i>
                                                <c:out value="${purchase.purchaseDate}" default="-"/>
                                            </td>
                                            <td class="purchase-farmer-cell">
                                                <span class="purchase-farmer-content">
                                                    <span class="purchase-row-number">${row.count}</span>
                                                    <strong><c:out value="${purchase.farmerName}" default="ไม่ระบุชื่อ"/></strong>
                                                </span>
                                            </td>

                                            <td class="text-end purchase-cost-cell">
                                                ฿<fmt:formatNumber value="${purchase.farmerInputCost}" pattern="#,##0.00"/>
                                            </td>
                                            <td class="text-end purchase-net-cell">
                                                <fmt:formatNumber value="${purchase.netQuantity}" pattern="#,##0.00"/> กก.
                                            </td>
  
                                            <td class="text-end purchase-money-cell">
                                                ฿<fmt:formatNumber value="${purchase.totalPrice}" pattern="#,##0.00"/>
                                            </td>
                                            <td class="text-end purchase-net-income-cell ${purchase.farmerNetIncome lt 0 ? 'is-negative' : ''}">
                                                <c:if test="${purchase.farmerNetIncome lt 0}">−</c:if>฿<fmt:formatNumber value="${purchase.farmerNetIncome lt 0 ? -purchase.farmerNetIncome : purchase.farmerNetIncome}" pattern="#,##0.00"/>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="8" class="purchase-empty-cell">
                                            <div class="purchase-empty-content" role="status">
                                                <span class="purchase-empty-icon"><i class="fa-solid fa-clipboard-list"></i></span>
                                                <strong>ยังไม่มีรายละเอียดการรับซื้อผลผลิต</strong>
                                                <small>
                                                    <c:choose>
                                                        <c:when test="${performance.totalNetQuantity gt 0}">
                                                            มีข้อมูลรับซื้อสะสมแล้ว แต่ยังไม่มีรายการรับซื้อแยกรายครั้งให้แสดง
                                                        </c:when>
                                                        <c:otherwise>
                                                            เมื่อมีรายการรับซื้อจากเกษตรกร ข้อมูลแต่ละครั้งจะแสดงที่นี่
                                                        </c:otherwise>
                                                    </c:choose>
                                                </small>
                                            </div>
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                        <c:if test="${not empty purchaseDetails}">
                            <tfoot>
                                <tr>
                                    <td colspan="2">รวมรายการรับซื้อ</td>
                                    <td class="text-end purchase-cost-cell">฿<fmt:formatNumber value="${purchaseFarmerCostTotal}" pattern="#,##0.00"/></td>
                                    <td class="text-end"><fmt:formatNumber value="${purchaseNetTotal}" pattern="#,##0.00"/> กก.</td>
                                    <td class="text-end purchase-money-cell">
                                        ฿<fmt:formatNumber value="${purchaseAmountTotal}" pattern="#,##0.00"/>
                                    </td>
                                    <td class="text-end purchase-net-income-cell ${purchaseFarmerIncomeTotal lt 0 ? 'is-negative' : ''}">
                                        <c:if test="${purchaseFarmerIncomeTotal lt 0}">−</c:if>฿<fmt:formatNumber value="${purchaseFarmerIncomeTotal lt 0 ? -purchaseFarmerIncomeTotal : purchaseFarmerIncomeTotal}" pattern="#,##0.00"/>
                                    </td>
                                </tr>
                            </tfoot>
                        </c:if>
                    </table>
                </div>

            </article>

            <%-- =====================================================
                 SALES: always visible, no one-sale UI restriction.
                 Controller should expose sales = saleService.findAllByCycleId(cycleId).
                 Fallback supports legacy single sale attribute until controller is updated.
                 Viewing is available in any cycle status; recording is still server-validated.
            ===================================================== --%>
            <c:set var="saleTotalQty" value="${0}"/>
            <c:set var="saleTotalRevenue" value="${0}"/>
            <c:set var="receivedNetQty" value="${empty performance.totalNetQuantity ? 0 : performance.totalNetQuantity}"/>
            <c:set var="hasSaleRows" value="${not empty sales or not empty sale}"/>

            <c:choose>
                <c:when test="${not empty sales}">
                    <c:forEach items="${sales}" var="saleRecord">
                        <c:set var="saleTotalQty" value="${saleTotalQty + (empty saleRecord.qty ? 0 : saleRecord.qty)}"/>
                        <c:set var="saleTotalRevenue" value="${saleTotalRevenue + (empty saleRecord.revenue ? 0 : saleRecord.revenue)}"/>
                    </c:forEach>
                </c:when>
                <c:when test="${not empty sale}">
                    <c:set var="saleTotalQty" value="${empty sale.qty ? 0 : sale.qty}"/>
                    <c:set var="saleTotalRevenue" value="${empty sale.revenue ? 0 : sale.revenue}"/>
                </c:when>
            </c:choose>

            <c:set var="saleRemainingRaw" value="${receivedNetQty - saleTotalQty}"/>
            <c:set var="saleRemainingQty" value="${saleRemainingRaw gt 0 ? saleRemainingRaw : 0}"/>
            <c:set var="saleCumulativeProfit" value="${saleTotalRevenue - (empty fullBrokerCost ? 0 : fullBrokerCost)}"/>
            <c:set var="canSubmitSale" value="${cycle.status eq 'CLOSE' and purchaseComplete and saleRemainingQty gt 0}"/>

            <article class="content-card perf-sale-card" aria-labelledby="saleCycleHeading">
                <div class="card-header sale-always-header">
                    <div class="card-icon blue"><i class="fa-solid fa-truck-ramp-box"></i></div>
                    <div>
                        <h3 id="saleCycleHeading">การขายผลผลิตของรอบ</h3>
                        <span>ดูยอดขายสะสม ผลผลิตคงเหลือ และรายการขายแต่ละครั้งได้ตลอด</span>
                    </div>
                </div>

                <div class="sale-overview-grid" aria-label="สรุปผลผลิตและยอดขาย">
                    <div class="sale-overview-stat">
                        <span>ผลผลิตสุทธิที่รับซื้อ</span>
                        <strong><fmt:formatNumber value="${receivedNetQty}" pattern="#,##0.00"/> <small>กก.</small></strong>
                    </div>
                    <div class="sale-overview-stat sold">
                        <span>ขายไปแล้ว</span>
                        <strong><fmt:formatNumber value="${saleTotalQty}" pattern="#,##0.00"/> <small>กก.</small></strong>
                    </div>
                    <div class="sale-overview-stat remaining">
                        <span>ผลผลิตคงเหลือ</span>
                        <strong><fmt:formatNumber value="${saleRemainingQty}" pattern="#,##0.00"/> <small>กก.</small></strong>
                    </div>
                    <div class="sale-overview-stat revenue">
                        <span>ยอดขายทั้งหมด</span>
                        <strong>฿<fmt:formatNumber value="${saleTotalRevenue}" pattern="#,##0.00"/></strong>
                    </div>
                </div>

                <div class="sale-records-head">
                    <div>
                        <h4><i class="fa-solid fa-list-check"></i> ประวัติการขายผลผลิต</h4>
                        <p>แสดงรายการแยกตามวันที่และจำนวนกิโลกรัมที่ขายแต่ละครั้ง</p>
                    </div>
                    <button type="button" class="btn-open-sale"
                            data-bs-toggle="modal" data-bs-target="#saleModal">
                        <i class="fa-solid ${canSubmitSale ? 'fa-plus' : 'fa-eye'}"></i>
                        ${canSubmitSale ? 'เพิ่มรายการขาย' : 'ดูข้อมูลการขาย'}
                    </button>
                </div>

                <div class="alloc-table-container sale-history-table">
                    <table class="alloc-custom-table">
                        <thead>
                            <tr>
                                <th>วันที่ขาย</th>
                                <th class="text-end">จำนวนที่ขาย</th>
                                <th class="text-end">ราคาขาย/กก.</th>
                                <th class="text-end">รายได้</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty sales}">
                                    <c:forEach items="${sales}" var="saleRecord">
                                        <tr>
                                            <td><strong><c:out value="${saleRecord.saleDate}"/></strong></td>
                                            <td class="text-end"><fmt:formatNumber value="${saleRecord.qty}" pattern="#,##0.00"/> กก.</td>
                                            <td class="text-end">฿<fmt:formatNumber value="${saleRecord.salePrice}" pattern="#,##0.00"/></td>
                                            <td class="text-end"><strong class="text-success">฿<fmt:formatNumber value="${saleRecord.revenue}" pattern="#,##0.00"/></strong></td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:when test="${not empty sale}">
                                    <tr>
                                        <td><strong><c:out value="${sale.saleDate}"/></strong></td>
                                        <td class="text-end"><fmt:formatNumber value="${sale.qty}" pattern="#,##0.00"/> กก.</td>
                                        <td class="text-end">฿<fmt:formatNumber value="${sale.salePrice}" pattern="#,##0.00"/></td>
                                        <td class="text-end"><strong class="text-success">฿<fmt:formatNumber value="${sale.revenue}" pattern="#,##0.00"/></strong></td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="4" class="sale-empty-cell">
                                            <div class="sale-empty-display">
                                                <span class="sale-empty-icon"><i class="fa-solid fa-box-open"></i></span>
                                                <strong>ยังไม่มีข้อมูลการขายผลผลิต</strong>
                                                <small>สามารถเข้าดูหน้านี้ได้ตลอด และเมื่อเริ่มขายรายการจะปรากฏที่นี่</small>
                                            </div>
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                        <c:if test="${hasSaleRows}">
                            <tfoot>
                                <tr class="sale-total-row">
                                    <td><strong>รวมทั้งหมด</strong></td>
                                    <td class="text-end"><strong><fmt:formatNumber value="${saleTotalQty}" pattern="#,##0.00"/> กก.</strong></td>
                                    <td class="text-end">—</td>
                                    <td class="text-end"><strong>฿<fmt:formatNumber value="${saleTotalRevenue}" pattern="#,##0.00"/></strong></td>
                                </tr>
                            </tfoot>
                        </c:if>
                    </table>
                </div>

                <div class="sale-view-note">
                    <i class="fa-solid fa-circle-info"></i>
                    <c:choose>
                        <c:when test="${canSubmitSale}">
                            <span>ยังมีผลผลิตคงเหลือ สามารถเพิ่มรายการขายได้ โดยระบบตรวจจำนวนคงเหลือก่อนบันทึกทุกครั้ง</span>
                        </c:when>
                        <c:when test="${saleRemainingQty le 0 and receivedNetQty gt 0}">
                            <span>ขายผลผลิตสุทธิครบแล้ว ยังดูประวัติและยอดขายได้ตามปกติ</span>
                        </c:when>
                        <c:when test="${cycle.status ne 'CLOSE'}">
                            <span>ข้อมูลการขายเปิดให้ดูได้ตลอด แต่การบันทึกขายจริงทำได้หลังปิดรอบและรับซื้อครบเท่านั้น</span>
                        </c:when>
                        <c:otherwise>
                            <span>ข้อมูลการขายเปิดให้ดูได้ตลอด ขณะนี้ยังไม่ครบเงื่อนไขสำหรับบันทึกการขายใหม่</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <c:if test="${hasSaleRows}">
                    <section class="gross-profit-section" aria-labelledby="grossProfitHeading">
                        <div class="gross-profit-heading">
                            <span class="gross-profit-heading-icon"><i class="fa-solid fa-calculator"></i></span>
                            <div>
                                <span class="gross-profit-eyebrow">BROKER PERFORMANCE</span>
                                <h4 id="grossProfitHeading">ส่วนต่างรายได้ขายสะสมหลังหักต้นทุนทั้งรอบ</h4>
                                <p>รายได้จากการขายที่บันทึกแล้ว − ต้นทุนรวมของรอบ (หักเพียงครั้งเดียว)</p>
                            </div>
                        </div>
                        <div class="gross-profit-equation">
                            <div class="gross-profit-figure revenue">
                                <span>ยอดขายทั้งหมด</span>
                                <strong>฿<fmt:formatNumber value="${saleTotalRevenue}" pattern="#,##0.00"/></strong>
                            </div>
                            <span class="gross-profit-operator" aria-hidden="true">−</span>
                            <div class="gross-profit-figure cost">
                                <span>ต้นทุน</span>
                                <strong>฿<fmt:formatNumber value="${fullBrokerCost}" pattern="#,##0.00"/></strong>
                            </div>
                            <span class="gross-profit-operator" aria-hidden="true">=</span>
                            <div class="gross-profit-figure result ${saleCumulativeProfit lt 0 ? 'is-loss' : 'is-gain'}">
                                <span>กำไร</span>
                                <strong><c:if test="${saleCumulativeProfit lt 0}">−</c:if>฿<fmt:formatNumber value="${saleCumulativeProfit lt 0 ? -saleCumulativeProfit : saleCumulativeProfit}" pattern="#,##0.00"/></strong>
                            </div>
                        </div>
                        <p class="gross-profit-footnote">
                            <i class="fa-solid fa-circle-info"></i>
                            ระหว่างแบ่งขายไม่ครบ ส่วนต่างอาจติดลบ เพราะแสดงต้นทุนทั้งรอบเทียบกับยอดขายที่เกิดขึ้นแล้ว
                            โดยไม่ใช่กำไรของการขายแต่ละครั้ง และยังไม่รวมค่าใช้จ่ายอื่น
                        </p>
                    </section>
                </c:if>
            </article>
        </section>

    </div>
</main>

<%-- Sale dialog opens in every cycle status; submit remains guarded by backend rules. --%>
<div class="modal fade" id="saleModal" tabindex="-1" aria-labelledby="saleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content sale-modal">
            <div class="modal-header sale-modal-header">
                <div>
                    <span class="sale-modal-kicker">PRODUCT SALE</span>
                    <h4 id="saleModalLabel"><i class="fa-solid fa-truck-ramp-box me-1"></i> ข้อมูลการขายผลผลิต</h4>
                    <p><c:out value="${cycle.cycleName}"/> · <c:out value="${cycle.potatoType}"/></p>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="ปิด"></button>
            </div>
            <form action="${pageContext.request.contextPath}/broker/cycle/sale"
                  method="post" onsubmit="return confirmSale();">
                <input type="hidden" name="cycleId" value="${cycle.cyleId}">
                <div class="modal-body">
                    <div class="sale-modal-quantity">
                        <span>ผลผลิตสุทธิคงเหลือที่ยังไม่ขาย</span>
                        <strong><fmt:formatNumber value="${saleRemainingQty}" pattern="#,##0.00"/> <small>กก.</small></strong>
                        <p>รับซื้อสุทธิ <fmt:formatNumber value="${receivedNetQty}" pattern="#,##0.00"/> กก. · ขายสะสม <fmt:formatNumber value="${saleTotalQty}" pattern="#,##0.00"/> กก.</p>
                    </div>
                    <div class="sale-modal-info-grid">
                        <div><span>ต้นทุนรวมของรอบ</span><strong>฿<fmt:formatNumber value="${fullBrokerCost}" pattern="#,##0.00"/></strong></div>
                        <div><span>รายได้ขายสะสม</span><strong>฿<fmt:formatNumber value="${saleTotalRevenue}" pattern="#,##0.00"/></strong></div>
                        <div><span>จำนวนที่ขายไปแล้ว</span><strong><fmt:formatNumber value="${saleTotalQty}" pattern="#,##0.00"/> กก.</strong></div>
                        <div><span>ราคาขายแนะนำ</span><strong>฿<fmt:formatNumber value="${suggestedSalePrice}" pattern="#,##0.00"/> /กก.</strong></div>
                    </div>

                   

                    <div class="sale-form-group">
                        <label for="saleDate"><i class="fa-regular fa-calendar"></i> วันที่ขาย</label>
                        <input type="date" id="saleDate" name="saleDate" class="form-control" required>
                    </div>
                    <div class="sale-form-group">
                        <label for="saleQty"><i class="fa-solid fa-weight-hanging"></i> จำนวนผลผลิตที่จะขายครั้งนี้</label>
                        <div class="input-group">
                            <input type="number" id="saleQty" name="qty" class="form-control"
                                   min="0.01" max="${saleRemainingQty}" step="0.01" placeholder="ระบุจำนวน กก."
                                   oninput="calculateSalePreview()" required>
                            <span class="input-group-text">กก.</span>
                        </div>
                        <small class="sale-help">ขายได้ไม่เกิน <fmt:formatNumber value="${saleRemainingQty}" pattern="#,##0.00"/> กก. ในครั้งนี้</small>
                    </div>
                    <div class="sale-form-group">
                        <div class="sale-label-row">
                            <label for="salePrice"><i class="fa-solid fa-tag"></i> ราคาขายต่อกิโลกรัม</label>
                            <span>แนะนำ ฿<fmt:formatNumber value="${suggestedSalePrice}" pattern="#,##0.00"/></span>
                        </div>
                        <div class="input-group">
                            <span class="input-group-text">฿</span>
                            <input type="number" id="salePrice" name="salePrice" class="form-control"
                                   value="${empty suggestedSalePrice ? cycle.purchasePrice : suggestedSalePrice}"
                                   min="${cycle.purchasePrice}" step="0.01" required oninput="calculateSalePreview()">
                            <span class="input-group-text">/กก.</span>
                        </div>
                        <small class="sale-help">ราคาขายต้องไม่ต่ำกว่า ฿<fmt:formatNumber value="${cycle.purchasePrice}" pattern="#,##0.00"/>/กก.</small>
                    </div>
                    <div class="sale-calculation-preview">
                        <div><span>รายได้จากการขายครั้งนี้</span><strong id="previewRevenue">฿0.00</strong></div>
                        <div><span>ต้นทุนเฉลี่ยจัดสรรให้การขายครั้งนี้ (ประมาณ)</span><strong id="previewCost">฿0.00</strong></div>
                        <div class="preview-profit"><span>ส่วนต่างหลังหักต้นทุนจัดสรร (ประมาณ)</span><strong id="previewProfit">฿0.00</strong></div>
                    </div>
                    <small class="sale-help">ต้นทุนในตัวอย่างคำนวณตามสัดส่วนน้ำหนักที่ขายเทียบกับผลผลิตสุทธิทั้งรอบ ใช้เพื่อช่วยประมาณ ไม่ใช่กำไรบัญชีของรายการขาย</small>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">ปิด</button>
                    <button type="submit" class="btn-confirm-sale" ${canSubmitSale ? '' : 'disabled'}>
                        <i class="fa-solid fa-circle-check"></i> ยืนยันการขายครั้งนี้
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
(function () {
    "use strict";
    const remaining = Number("${saleRemainingQty}") || 0;
    const received = Number("${receivedNetQty}") || 0;
    const fullCost = Number("${empty fullBrokerCost ? 0 : fullBrokerCost}") || 0;
    const minPrice = Number("${cycle.purchasePrice}") || 0;
    const canSubmit = ${canSubmitSale ? 'true' : 'false'};
    const money = number => "฿" + number.toLocaleString("th-TH", {
        minimumFractionDigits: 2, maximumFractionDigits: 2
    });
    function get(name) { return document.getElementById(name); }

    window.calculateSalePreview = function () {
        const qty = Number(get("saleQty")?.value) || 0;
        const price = Number(get("salePrice")?.value) || 0;
        const revenue = qty * price;
        const estimatedCost = received > 0 ? fullCost * qty / received : 0;
        const profit = revenue - estimatedCost;
        if (get("previewRevenue")) get("previewRevenue").textContent = money(revenue);
        if (get("previewCost")) get("previewCost").textContent = money(estimatedCost);
        if (get("previewProfit")) {
            get("previewProfit").textContent = money(profit);
            get("previewProfit").classList.toggle("negative", profit < 0);
        }
    };

    window.confirmSale = function () {
        if (!canSubmit) return false;
        const qty = Number(get("saleQty")?.value);
        const price = Number(get("salePrice")?.value);
        if (!Number.isFinite(qty) || qty <= 0 || qty > remaining) {
            alert("จำนวนผลผลิตต้องมากกว่า 0 และไม่เกินยอดคงเหลือ " + remaining.toFixed(2) + " กก.");
            return false;
        }
        if (Math.round(qty * 100) !== qty * 100 && Math.abs(Math.round(qty * 100) - qty * 100) > 1e-7) {
            alert("จำนวนผลผลิตมีทศนิยมได้ไม่เกิน 2 ตำแหน่ง");
            return false;
        }
        if (!Number.isFinite(price) || price <= 0 || price < minPrice) {
            alert("ราคาขายต้องไม่ต่ำกว่าราคารับซื้อประกัน");
            return false;
        }
        const d = get("saleDate");
        if (!d || !d.value || (d.max && d.value > d.max)) {
            alert("กรุณาระบุวันที่ขายที่ไม่เกินวันที่ปัจจุบัน");
            return false;
        }
        return confirm("ยืนยันการขายครั้งนี้?\nจำนวน " + qty.toLocaleString("th-TH") +
            " กก.\nราคา " + money(price) + "/กก.\nรายได้ครั้งนี้ " + money(qty * price) +
            "\nหลังบันทึกจะสามารถขายผลผลิตที่เหลือต่อในครั้งถัดไปได้");
    };

    document.addEventListener("DOMContentLoaded", function () {
        const dateInput = get("saleDate");
        if (dateInput) {
            const parts = new Intl.DateTimeFormat("en-CA", {timeZone: "Asia/Bangkok", year: "numeric", month: "2-digit", day: "2-digit"}).formatToParts(new Date());
            const byType = t => parts.find(p => p.type === t)?.value;
            const today = byType("year") + "-" + byType("month") + "-" + byType("day");
            dateInput.max = today;
            dateInput.value = today;
        }
        calculateSalePreview();
    });
})();
</script>

<script>
(function () {
    const tabs = document.querySelectorAll('.cycle-cost-tab');
    const rows = document.querySelectorAll('#cycleCostTable .cycle-cost-row');
    const emptyRow = document.getElementById('cycleCostEmpty');
    const footerLabel = document.getElementById('cycleCostFooterLabel');
    const footerValue = document.getElementById('cycleCostFooterTotal');
    const labels = { INITIAL: 'รวมหัวพันธุ์และปุ๋ย', REQUISITION: 'รวมใบเบิกที่อนุมัติแล้ว' };
    const formatter = new Intl.NumberFormat('th-TH', {minimumFractionDigits:2,maximumFractionDigits:2});
    function setTab(group) {
        tabs.forEach(function(tab){
            const active = tab.dataset.costTab === group;
            tab.classList.toggle('active', active);
            tab.setAttribute('aria-selected', String(active));
            tab.tabIndex = active ? 0 : -1;
        });
        let sum = 0, count = 0;
        rows.forEach(function(row){
            const show = row.dataset.costGroup === group;
            row.hidden = !show;
            if(show){sum += Number(row.dataset.costAmount) || 0;count++;}
        });
        if(emptyRow) emptyRow.hidden = count > 0;
        if(footerLabel) footerLabel.textContent = labels[group];
        if(footerValue) footerValue.textContent = '฿' + formatter.format(sum);
    }
    tabs.forEach(function(tab){tab.addEventListener('click', function(){setTab(tab.dataset.costTab);});});
    setTab('INITIAL');
})();
</script>
</body>
</html>