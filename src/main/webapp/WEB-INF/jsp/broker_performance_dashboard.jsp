<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>

<html lang="th">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Dashboard ผลประกอบการ - Potato Smart Farm
    </title>


    <!-- GOOGLE FONT -->

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap"
          rel="stylesheet">


    <!-- BOOTSTRAP -->

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">


    <!-- FONT AWESOME -->

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


    <!-- CSS -->

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/broker_performance_dashboard.css">

</head>


<body>


<!-- =========================================================
     NAVBAR
========================================================= -->

<nav class="navbar navbar-expand-lg navbar-dark top-navbar">

    <div class="container-fluid px-4">


        <a class="navbar-brand fw-bold d-flex align-items-center gap-2"
           href="${pageContext.request.contextPath}/broker/home">

            <div class="nav-logo-icon">

                <i class="fa-solid fa-seedling"></i>

            </div>

            <span>
                ระบบจัดการมันฝรั่ง - โบรกเกอร์
            </span>

        </a>


        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarContent">

            <span class="navbar-toggler-icon"></span>

        </button>


        <div class="collapse navbar-collapse"
             id="navbarContent">


            <ul class="navbar-nav ms-auto align-items-center gap-1">


                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/broker/home">

                        <i class="fa-solid fa-house me-1"></i>

                        หน้าแรก

                    </a>

                </li>


                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/broker/cycles">

                        <i class="fa-solid fa-seedling me-1"></i>

                        รอบเพาะปลูก

                    </a>

                </li>


                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/broker/requisitions">

                        <i class="fa-solid fa-file-lines me-1"></i>

                        ใบเบิก

                    </a>

                </li>


                <li class="nav-item">

                    <a class="nav-link active"
                       href="${pageContext.request.contextPath}/broker/performance-dashboard">

                        <i class="fa-solid fa-chart-pie me-1"></i>

                        ผลประกอบการ

                    </a>

                </li>


                <li class="nav-item ms-lg-3">

                    <a class="nav-link nav-logout"
                       href="${pageContext.request.contextPath}/logout">

                        <i class="fa-solid fa-right-from-bracket me-1"></i>

                        ออกจากระบบ

                    </a>

                </li>


            </ul>

        </div>

    </div>

</nav>



<!-- =========================================================
     PAGE
========================================================= -->

<main class="dashboard-container">


    <!-- =====================================================
         PAGE HEADER
    ====================================================== -->

    <section class="dashboard-header">


        <div>


            <span class="page-kicker">

                <i class="fa-solid fa-chart-line"></i>

                BUSINESS PERFORMANCE

            </span>


            <h1>
                Dashboard ผลประกอบการ
            </h1>


            <p>

                สรุปผลผลิต รายรับ ต้นทุน และรายได้สุทธิ
                ของแต่ละรอบเพาะปลูก

            </p>


        </div>


        <a href="${pageContext.request.contextPath}/broker/cycles"
           class="btn-cycle-list">

            <i class="fa-solid fa-list"></i>

            ดูรอบเพาะปลูกทั้งหมด

        </a>


    </section>



    <!-- =====================================================
         GLOBAL KPI
    ====================================================== -->

    <section class="dashboard-kpi-grid">


        <!-- TOTAL CYCLES -->

        <article class="dashboard-kpi-card">


            <div class="dashboard-kpi-icon blue">

                <i class="fa-solid fa-layer-group"></i>

            </div>


            <div>

                <span>
                    รอบเพาะปลูกทั้งหมด
                </span>

                <h3>

                    ${totalCycleCount}

                    <small>
                        รอบ
                    </small>

                </h3>

            </div>


        </article>



        <!-- PERFORMANCE CYCLES -->

        <article class="dashboard-kpi-card">


            <div class="dashboard-kpi-icon purple">

                <i class="fa-solid fa-chart-pie"></i>

            </div>


            <div>

                <span>
                    รอบที่มีผลประกอบการ
                </span>

                <h3>

                    ${performanceCycleCount}

                    <small>
                        รอบ
                    </small>

                </h3>

            </div>


        </article>



        <!-- NET QUANTITY -->

        <article class="dashboard-kpi-card">


            <div class="dashboard-kpi-icon cyan">

                <i class="fa-solid fa-weight-hanging"></i>

            </div>


            <div>

                <span>
                    ผลผลิตรับซื้อสุทธิรวม
                </span>

                <h3>

                    <fmt:formatNumber
                        value="${totalNetQuantity}"
                        pattern="#,##0.00"/>

                    <small>
                        กก.
                    </small>

                </h3>

            </div>


        </article>



        <!-- REVENUE -->

        <article class="dashboard-kpi-card">


            <div class="dashboard-kpi-icon green">

                <i class="fa-solid fa-coins"></i>

            </div>


            <div>

                <span>
                    รายรับรวม
                </span>

                <h3 class="kpi-revenue">

                    ฿<fmt:formatNumber
                        value="${totalRevenue}"
                        pattern="#,##0.00"/>

                </h3>

            </div>


        </article>



        <!-- COST -->

        <article class="dashboard-kpi-card">


            <div class="dashboard-kpi-icon orange">

                <i class="fa-solid fa-file-invoice-dollar"></i>

            </div>


            <div>

                <span>
                    ต้นทุนรวม
                </span>

                <h3 class="kpi-cost">

                    ฿<fmt:formatNumber
                        value="${totalCost}"
                        pattern="#,##0.00"/>

                </h3>

            </div>


        </article>



        <!-- NET INCOME -->

        <article class="dashboard-kpi-card featured">


            <div class="dashboard-kpi-icon emerald">

                <i class="fa-solid fa-arrow-trend-up"></i>

            </div>


            <div>

                <span>
                    รายได้สุทธิรวม
                </span>

                <h3>

                    ฿<fmt:formatNumber
                        value="${totalNetIncome}"
                        pattern="#,##0.00"/>

                </h3>

            </div>


        </article>


    </section>



    <!-- =====================================================
         CHART
    ====================================================== -->

    <section class="dashboard-card chart-card">


        <div class="card-title-row">


            <div>


                <span class="card-kicker">
                    FINANCIAL OVERVIEW
                </span>


                <h2>
                    เปรียบเทียบผลประกอบการแต่ละรอบ
                </h2>


                <p>
                    เปรียบเทียบรายรับ ต้นทุน และรายได้สุทธิ
                </p>


            </div>


        </div>


        <div class="chart-container">

            <canvas id="performanceChart"></canvas>

        </div>


    </section>



    <!-- =====================================================
         CYCLE LIST HEADER
    ====================================================== -->

    <section class="cycle-section">


        <div class="section-heading">


            <div>

                <span class="card-kicker">
                    CYCLE PERFORMANCE
                </span>

                <h2>
                    ผลประกอบการแยกตามรอบเพาะปลูก
                </h2>

            </div>


            <span class="total-record-badge">

                ${totalCycleCount}
                รอบ

            </span>


        </div>



        <!-- =================================================
             NO CYCLE
        ================================================== -->

        <c:if test="${empty cycles}">


            <div class="dashboard-card empty-dashboard">


                <div class="empty-dashboard-icon">

                    <i class="fa-solid fa-chart-column"></i>

                </div>


                <h3>
                    ยังไม่มีข้อมูลรอบเพาะปลูก
                </h3>


                <p>
                    เมื่อมีการสร้างรอบเพาะปลูก
                    ข้อมูลจะเริ่มแสดงใน Dashboard นี้
                </p>


            </div>


        </c:if>



        <!-- =================================================
             CYCLE CARDS
        ================================================== -->

        <div class="cycle-performance-grid">


            <c:forEach items="${cycles}"
                       var="item">


                <article class="cycle-performance-card">


                    <!-- =====================================
                         HEADER
                    ====================================== -->

                    <header class="cycle-card-header">


                        <div>


                            <div class="cycle-title-row">


                                <h3>
                                    ${item.cycle.cycleName}
                                </h3>


                                <c:choose>


                                    <c:when test="${item.cycle.status eq 'OPEN'}">

                                        <span class="cycle-status open">
                                            เปิดรับสมัคร
                                        </span>

                                    </c:when>


                                    <c:when test="${item.cycle.status eq 'PROGRESS'}">

                                        <span class="cycle-status progress">
                                            กำลังดำเนินการ
                                        </span>

                                    </c:when>


                                    <c:when test="${item.cycle.status eq 'CLOSE'}">

                                        <span class="cycle-status close">
                                            ปิดรอบแล้ว
                                        </span>

                                    </c:when>


                                    <c:otherwise>

                                        <span class="cycle-status default">
                                            ${item.cycle.status}
                                        </span>

                                    </c:otherwise>


                                </c:choose>


                            </div>


                            <p>

                                <i class="fa-solid fa-leaf"></i>

                                พันธุ์ ${item.cycle.potatoType}

                                <span>•</span>

                                รับซื้อ
                                ฿<fmt:formatNumber
                                    value="${item.cycle.purchasePrice}"
                                    pattern="#,##0.00"/>
                                /กก.

                            </p>


                        </div>


                        <c:choose>


                            <c:when test="${item.performanceStatus eq 'PROFIT'}">

                                <span class="financial-status profit">

                                    <i class="fa-solid fa-arrow-trend-up"></i>

                                    มีกำไร

                                </span>

                            </c:when>


                            <c:when test="${item.performanceStatus eq 'LOSS'}">

                                <span class="financial-status loss">

                                    <i class="fa-solid fa-arrow-trend-down"></i>

                                    ขาดทุน

                                </span>

                            </c:when>


                            <c:when test="${item.performanceStatus eq 'BREAK_EVEN'}">

                                <span class="financial-status even">

                                    <i class="fa-solid fa-minus"></i>

                                    เท่าทุน

                                </span>

                            </c:when>


                            <c:otherwise>

                                <span class="financial-status no-data">

                                    <i class="fa-solid fa-clock"></i>

                                    ยังไม่มีข้อมูล

                                </span>

                            </c:otherwise>


                        </c:choose>


                    </header>



                    <!-- =====================================
                         FARMER COVERAGE
                    ====================================== -->

                    <div class="coverage-section">


                        <div class="coverage-top">


                            <div>

                                <span>
                                    เกษตรกรที่มีข้อมูลรับซื้อ
                                </span>

                                <strong>

                                    ${item.performanceFarmerCount}
                                    /
                                    ${item.approvedFarmerCount}
                                    คน

                                </strong>

                            </div>


                            <b>
                                ${item.purchaseCoveragePercent}%
                            </b>


                        </div>


                        <div class="coverage-track">

                            <div class="coverage-fill"
                                 style="width:${item.purchaseCoveragePercent}%">
                            </div>

                        </div>


                        <c:if test="${item.hasPerformance
                                    && item.purchaseCoveragePercent lt 100}">

                            <div class="partial-data-note">

                                <i class="fa-solid fa-circle-info"></i>

                                ผลประกอบการยังเป็นข้อมูลระหว่างดำเนินการ
                                เนื่องจากยังมีเกษตรกรที่ไม่มีรายการรับซื้อ

                            </div>

                        </c:if>


                    </div>



                    <!-- =====================================
                         NO PERFORMANCE
                    ====================================== -->

                    <c:choose>


                        <c:when test="${not item.hasPerformance}">


                            <div class="no-performance">


                                <div class="no-performance-icon">

                                    <i class="fa-solid fa-chart-line"></i>

                                </div>


                                <div>

                                    <strong>
                                        ยังไม่มีข้อมูลผลประกอบการ
                                    </strong>

                                    <span>
                                        รอบนี้ยังไม่มีรายการรับซื้อผลผลิต
                                    </span>

                                </div>


                            </div>


                        </c:when>



                        <!-- =================================
                             HAS PERFORMANCE
                        ================================== -->

                        <c:otherwise>


                            <!-- QUANTITY -->

                            <div class="quantity-summary">


                                <div>

                                    <span>
                                        ผลผลิตทั้งหมด
                                    </span>

                                    <strong>

                                        <fmt:formatNumber
                                            value="${item.totalGrossQuantity}"
                                            pattern="#,##0.00"/>

                                        <small>กก.</small>

                                    </strong>

                                </div>


                                <div class="waste">

                                    <span>
                                        ของเสีย
                                    </span>

                                    <strong>

                                        <fmt:formatNumber
                                            value="${item.totalWasteQuantity}"
                                            pattern="#,##0.00"/>

                                        <small>กก.</small>

                                    </strong>

                                </div>


                                <div class="net">

                                    <span>
                                        รับซื้อสุทธิ
                                    </span>

                                    <strong>

                                        <fmt:formatNumber
                                            value="${item.totalNetQuantity}"
                                            pattern="#,##0.00"/>

                                        <small>กก.</small>

                                    </strong>

                                </div>


                            </div>



                            <!-- MONEY -->

                            <div class="financial-summary">


                                <div class="financial-box revenue">

                                    <span>
                                        รายรับ
                                    </span>

                                    <strong>

                                        ฿<fmt:formatNumber
                                            value="${item.totalRevenue}"
                                            pattern="#,##0.00"/>

                                    </strong>

                                </div>


                                <div class="financial-minus">

                                    <i class="fa-solid fa-minus"></i>

                                </div>


                                <div class="financial-box cost">

                                    <span>
                                        ต้นทุน
                                    </span>

                                    <strong>

                                        ฿<fmt:formatNumber
                                            value="${item.totalCost}"
                                            pattern="#,##0.00"/>

                                    </strong>

                                </div>


                                <div class="financial-equal">

                                    <i class="fa-solid fa-equals"></i>

                                </div>


                                <div class="financial-box income">

                                    <span>
                                        รายได้สุทธิ
                                    </span>

                                    <strong>

                                        ฿<fmt:formatNumber
                                            value="${item.netIncome}"
                                            pattern="#,##0.00"/>

                                    </strong>

                                </div>


                            </div>



                            <!-- FOOT STATS -->

                            <div class="cycle-extra-stats">


                                <div>

                                    <span>
                                        รายการรับซื้อ
                                    </span>

                                    <b>
                                        ${item.purchaseCount}
                                        รายการ
                                    </b>

                                </div>


                                <div>

                                    <span>
                                        Profit Margin
                                    </span>

                                    <b>

                                        <fmt:formatNumber
                                            value="${item.profitMargin}"
                                            pattern="#,##0.00"/>

                                        %

                                    </b>

                                </div>


                            </div>


                        </c:otherwise>


                    </c:choose>



                    <!-- =====================================
                         FOOTER
                    ====================================== -->

                    <footer class="cycle-card-footer">


                        <div class="cycle-date">

                            <i class="fa-regular fa-calendar"></i>

                            ${item.cycle.plantDate}

                            <i class="fa-solid fa-arrow-right"></i>

                            ${item.cycle.harvestDate}

                        </div>


                        <a href="${pageContext.request.contextPath}/broker/cycle/${item.cycle.cyleId}/approved-farmers"
                           class="btn-view-cycle">

                            ดูรายละเอียดเกษตรกร

                            <i class="fa-solid fa-arrow-right"></i>

                        </a>


                    </footer>


                </article>


            </c:forEach>


        </div>


    </section>


</main>



<!-- =========================================================
     SCRIPT
========================================================= -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>


<script>

const labels = [

    <c:forEach items="${cycles}"
               var="item"
               varStatus="st">

        "${item.cycle.cycleName}"${!st.last ? ',' : ''}

    </c:forEach>

];


const revenues = [

    <c:forEach items="${cycles}"
               var="item"
               varStatus="st">

        ${item.hasPerformance
            ? item.totalRevenue
            : 0}${!st.last ? ',' : ''}

    </c:forEach>

];


const costs = [

    <c:forEach items="${cycles}"
               var="item"
               varStatus="st">

        ${item.hasPerformance
            ? item.totalCost
            : 0}${!st.last ? ',' : ''}

    </c:forEach>

];


const netIncomes = [

    <c:forEach items="${cycles}"
               var="item"
               varStatus="st">

        ${item.hasPerformance
            ? item.netIncome
            : 0}${!st.last ? ',' : ''}

    </c:forEach>

];


const ctx =
        document.getElementById(
                "performanceChart"
        );


if (ctx) {

    new Chart(
        ctx,
        {

            type: "bar",

            data: {

                labels: labels,

                datasets: [

                    {
                        label: "รายรับ",
                        data: revenues,
                        backgroundColor:
                            "rgba(37, 99, 235, .75)",
                        borderRadius: 6
                    },

                    {
                        label: "ต้นทุน",
                        data: costs,
                        backgroundColor:
                            "rgba(249, 115, 22, .75)",
                        borderRadius: 6
                    },

                    {
                        label: "รายได้สุทธิ",
                        data: netIncomes,
                        backgroundColor:
                            "rgba(22, 163, 74, .75)",
                        borderRadius: 6
                    }

                ]

            },


            options: {

                responsive: true,

                maintainAspectRatio: false,

                interaction: {
                    mode: "index",
                    intersect: false
                },


                plugins: {

                    legend: {

                        position: "top",

                        labels: {
                            usePointStyle: true,
                            boxWidth: 8,
                            font: {
                                family:
                                    "Noto Sans Thai"
                            }
                        }
                    },


                    tooltip: {

                        callbacks: {

                            label: function(context) {

                                return context.dataset.label
                                    + ": ฿"
                                    + Number(
                                        context.raw
                                      ).toLocaleString(
                                        "th-TH",
                                        {
                                            minimumFractionDigits: 2,
                                            maximumFractionDigits: 2
                                        }
                                      );
                            }

                        }

                    }

                },


                scales: {

                    x: {

                        grid: {
                            display: false
                        },

                        ticks: {

                            font: {
                                family:
                                    "Noto Sans Thai"
                            }

                        }

                    },


                    y: {

                        beginAtZero: true,

                        ticks: {

                            callback: function(value) {

                                return "฿"
                                    + Number(value)
                                        .toLocaleString(
                                            "th-TH"
                                        );
                            },

                            font: {
                                family:
                                    "Noto Sans Thai"
                            }

                        }

                    }

                }

            }

        }
    );
}

</script>


</body>

</html>