
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>ประวัติการเพาะปลูก - Potato Smart Farm</title>

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@400;500;600;700;800;900&display=swap"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/broker_farmer_history_list.css?v=5">

    <script defer
            src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>
</head>

<body class="broker-history-list-page">

<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="cycle"/>
</jsp:include>

<c:url var="fallbackBackUrl" value="/broker/cycles"/>

<c:if test="${not empty fromCycleId}">
    <c:url var="fallbackBackUrl"
           value="/broker/cycle/${fromCycleId}/farmers"/>
</c:if>

<main class="bhl-page">

    <%-- ========================================
         PAGE HEADER
    ======================================== --%>

    <header class="bhl-header">

        <a href="${fallbackBackUrl}"
           class="bhl-back-btn"
           title="กลับไปหน้าจัดการเกษตรกร"
           aria-label="กลับ">

            <i class="fa-solid fa-arrow-left"></i>
        </a>

        <div class="bhl-header-icon" aria-hidden="true">
            <i class="fa-solid fa-clipboard-list"></i>
        </div>

        <div class="bhl-heading">

            <span class="bhl-eyebrow">
                FARMER PLANTING HISTORY
            </span>

            <h1>ประวัติการเพาะปลูก</h1>

            <div class="bhl-farmer-identity">

                <span class="bhl-farmer-label">
                    เกษตรกร
                </span>

                <strong class="bhl-farmer-name">

                    <c:out value="${farmer.firstname}"/>

                    <c:out value="${farmer.lastname}"/>

                </strong>

                <span class="bhl-farmer-code">

                    #<c:out value="${farmer.farmerId}"/>

                </span>

            </div>

        </div>

    </header>

    <%-- ========================================
         HISTORY FILTER
    ======================================== --%>

    <div class="bhl-filter-bar"
         aria-label="รายการประวัติรอบเพาะปลูก">

        <div class="bhl-active-tab">

            <i class="fa-solid fa-clock-rotate-left"
               aria-hidden="true"></i>

            <span>ประวัติการเพาะปลูก</span>

            <span class="bhl-count">
                <c:out value="${total}"/>
            </span>

        </div>

    </div>

    <%-- ========================================
         HISTORY LIST
    ======================================== --%>

    <c:choose>

        <c:when test="${empty registers}">

            <section class="bhl-empty"
                     aria-label="ยังไม่มีประวัติการเพาะปลูก">

                <div class="bhl-empty-icon">
                    <i class="fa-solid fa-seedling"></i>
                </div>

                <h2>
                    ยังไม่มีประวัติการเพาะปลูกที่เสร็จสิ้น
                </h2>

                <p>
                    ระบบจะแสดงรอบที่เกษตรกรเคยเข้าร่วม
                    และดำเนินการเสร็จแล้วในหน้านี้
                </p>

            </section>

        </c:when>

        <c:otherwise>

            <section class="bhl-cycle-list"
                     aria-label="รอบเพาะปลูกที่ผ่านมา">

                <c:forEach items="${registers}"
                           var="reg">

                    <%-- URL สำหรับเข้าหน้ารายละเอียด --%>

                    <c:url var="detailUrl"
                           value="/broker/farmer/${farmer.farmerId}/history/${reg.registerId}">

                        <c:if test="${not empty fromCycleId}">

                            <c:param name="fromCycleId"
                                     value="${fromCycleId}"/>

                        </c:if>

                    </c:url>

                    <%-- ====================================
                         CYCLE CARD
                    ==================================== --%>

                    <article class="bhl-cycle-card">

                        <div class="bhl-cycle-icon"
                             aria-hidden="true">

                            <i class="fa-solid fa-seedling"></i>

                        </div>

                        <div class="bhl-cycle-content">

                            <%-- ชื่อรอบ --%>

                            <h2>
                                <c:out value="${reg.cycle.cycleName}"/>
                            </h2>

                            <%-- รายละเอียดรอบ --%>

                            <div class="bhl-cycle-meta">

                                <span>

                                    <i class="fa-regular fa-calendar"
                                       aria-hidden="true"></i>

                                    ลงทะเบียน

                                    <c:out value="${reg.registerDate}"/>

                                </span>

                                <span>

                                    <i class="fa-solid fa-leaf"
                                       aria-hidden="true"></i>

                                    <c:out value="${reg.cycle.potatoType}"/>

                                </span>

                            </div>

                            <%-- ====================================
                                 NET PRODUCTION
                                 ผลผลิตสุทธิจากการรับซื้อจริง
                            ==================================== --%>

                            <div class="bhl-net-yield"
                                 aria-label="ผลผลิตสุทธิจากการรับซื้อ">

                                <span class="bhl-net-yield-label">

                                    <i class="fa-solid fa-weight-hanging"
                                       aria-hidden="true"></i>

                                    ผลผลิตสุทธิ

                                </span>

                                <c:choose>

                                    <%-- มีรายการรับซื้อ --%>

                                    <c:when test="${hasPurchasesByRegisterId[reg.registerId]}">

                                        <strong class="bhl-net-yield-value">

                                            <fmt:formatNumber
                                                value="${netProductionByRegisterId[reg.registerId]}"
                                                pattern="#,##0.##"/>

                                            <small>กก.</small>

                                        </strong>

                                    </c:when>

                                    <%-- ยังไม่มีรายการรับซื้อ --%>

                                    <c:otherwise>

                                        <span class="bhl-net-yield-empty">
                                            ยังไม่มีข้อมูลการรับซื้อ
                                        </span>

                                    </c:otherwise>

                                </c:choose>

                            </div>

                        </div>

                        <%-- ปุ่มรายละเอียด --%>

                        <a class="bhl-detail-button"
                           href="${detailUrl}"
                           aria-label="ดูรายละเอียด ${reg.cycle.cycleName}">

                            ดูรายละเอียด

                            <i class="fa-solid fa-arrow-right"
                               aria-hidden="true"></i>

                        </a>

                    </article>

                </c:forEach>

            </section>

        </c:otherwise>

    </c:choose>

</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
