<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core"%>

<%@ taglib prefix="fmt"
           uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>สรุปผลประกอบการเกษตรกร</title>

<link rel="preconnect"
      href="https://fonts.googleapis.com">

<link rel="preconnect"
      href="https://fonts.gstatic.com"
      crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@100..900&display=swap"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/broker_farmer_performance.css">

</head>


<body>


<!-- =====================================================
     NAVBAR
===================================================== -->

<nav class="navbar">

    <div class="logo-section">

        <i class="fa-solid fa-seedling"></i>

        <span>
            ระบบจัดการมันฝรั่ง - โบรกเกอร์
        </span>

    </div>


    <ul class="menu">

        <li>

            <a href="${pageContext.request.contextPath}/broker/home">

                <i class="fa-solid fa-house"></i>
                หน้าแรก

            </a>

        </li>


        <li>

            <a href="${pageContext.request.contextPath}/broker/cycles"
               class="active">

                <i class="fa-solid fa-calendar-days"></i>
                รอบเพาะปลูก

            </a>

        </li>

    </ul>


    <div class="user-section">

        <div class="user-avatar">

            <i class="fa-solid fa-user-tie"></i>

        </div>

        <div class="user-info">

            <span>
                โบรกเกอร์
            </span>

            <a href="${pageContext.request.contextPath}/logout">
                ออกจากระบบ
            </a>

        </div>

    </div>

</nav>



<!-- =====================================================
     PAGE
===================================================== -->

<main class="page">


    <!-- =================================================
         PAGE HEADER
    ================================================== -->

    <header class="page-header">

        <a href="${pageContext.request.contextPath}/broker/cycle/${cycle.cyleId}/approved-farmer/${farmer.farmerId}"
           class="back-button">

            <i class="fa-solid fa-arrow-left"></i>

        </a>


        <div class="page-icon">

            <i class="fa-solid fa-chart-line"></i>

        </div>


        <div class="header-text">

            <h1>
                สรุปผลประกอบการเกษตรกร
            </h1>

            <p>
                สรุปผลผลิต รายรับ ต้นทุน และรายได้สุทธิของเกษตรกรในรอบเพาะปลูก
            </p>

        </div>


        <span class="status-badge">

            <i class="fa-solid fa-chart-pie"></i>

            ผลประกอบการ

        </span>

    </header>



    <!-- =================================================
         FARMER + CYCLE BANNER
    ================================================== -->

    <section class="farmer-banner">


        <div class="farmer-banner-left">


            <div class="farmer-avatar">

                <c:choose>

                    <c:when test="${not empty farmer.profileImagePath}">

                        <img
                            src="${pageContext.request.contextPath}/uploads/profile/${farmer.profileImagePath}"
                            alt="รูปโปรไฟล์เกษตรกร">

                    </c:when>

                    <c:otherwise>

                        <i class="fa-solid fa-user"></i>

                    </c:otherwise>

                </c:choose>

            </div>


            <div class="farmer-main-info">

                <span class="banner-label">
                    เกษตรกร
                </span>


                <h2>

                    ${farmer.firstname}
                    ${farmer.lastname}

                </h2>


                <div class="farmer-meta">


                    <span>

                        <i class="fa-solid fa-user"></i>

                        ${farmer.userName}

                    </span>


                    <span>

                        <i class="fa-solid fa-phone"></i>

                        ${farmer.phoneNumber}

                    </span>


                    <span>

                        <i class="fa-solid fa-seedling"></i>

                        ${cycle.cycleName}

                    </span>


                    <span>

                        <i class="fa-solid fa-leaf"></i>

                        ${cycle.potatoType}

                    </span>


                </div>

            </div>

        </div>



        <div class="farmer-banner-right">


            <div class="cycle-code">

                <small>
                    รหัสรอบ
                </small>

                <b>
                    CC${cycle.cyleId}
                </b>

            </div>


            <div class="cycle-code">

                <small>
                    รหัสการลงทะเบียน
                </small>

                <b>
                    REG${register.registerId}
                </b>

            </div>

        </div>


    </section>



    <!-- =================================================
         SCHEDULE
    ================================================== -->

    <section class="schedule-strip">


        <div class="schedule-item">

            <div class="schedule-icon plant">

                <i class="fa-solid fa-seedling"></i>

            </div>

            <div>

                <span>
                    วันปลูก
                </span>

                <b>
                    ${register.scheduledPlantDate}
                </b>

            </div>

        </div>



        <div class="schedule-divider"></div>



        <div class="schedule-item">

            <div class="schedule-icon harvest">

                <i class="fa-solid fa-box"></i>

            </div>

            <div>

                <span>
                    วันเก็บเกี่ยว
                </span>

                <b>
                    ${register.scheduledHarvestDate}
                </b>

            </div>

        </div>



        <div class="schedule-divider"></div>



        <div class="schedule-item">

            <div class="schedule-icon price">

                <i class="fa-solid fa-baht-sign"></i>

            </div>

            <div>

                <span>
                    ราคารับซื้อ
                </span>

                <b>

                    ฿<fmt:formatNumber
                        value="${cycle.purchasePrice}"
                        pattern="#,##0.00"/>

                    /กก.

                </b>

            </div>

        </div>


    </section>



   

    <!-- =================================================
         PURCHASE STATEMENT
    ================================================== -->

    <section class="content-card">


        <div class="section-header">


            <div class="section-title">


                <div class="title-icon blue">

                    <i class="fa-solid fa-money-bill-transfer"></i>

                </div>


                <div>

                    <h2>
                        Statement การรับซื้อผลผลิต
                    </h2>

                    <p>
                        รายละเอียดการรับซื้อผลผลิตของเกษตรกรในรอบนี้
                    </p>

                </div>


            </div>


            <span class="record-count">

                ${history.purchases.size()}
                รายการ

            </span>


        </div>



        <c:choose>


            <c:when test="${not empty history.purchases}">


                <div class="table-wrapper">


                    <table class="statement-table">


                        <thead>

                            <tr>

                                <th>
                                    ลำดับ
                                </th>

                                <th>
                                    เลขที่รายการ
                                </th>

                                <th>
                                    วันที่รับซื้อ
                                </th>

                                <th>
                                    ผลผลิต
                                </th>

                                <th>
                                    ของเสีย / คัดทิ้ง
                                </th>

                                <th>
                                    รับซื้อสุทธิ
                                </th>

                                <th>
                                    ยอดรับซื้อ
                                </th>

                            </tr>

                        </thead>



                        <tbody>


                            <c:forEach
                                items="${history.purchases}"
                                var="purchase"
                                varStatus="st">


                                <tr>


                                    <td>

                                        <span class="row-number">

                                            ${st.count}

                                        </span>

                                    </td>


                                    <td>

                                        <span class="purchase-code">

                                            PO${purchase.purchaseId}

                                        </span>

                                    </td>


                                    <td>

                                        ${purchase.purchaseDate}

                                    </td>


                                    <!-- GROSS -->

                                    <td>

                                        <span class="gross-quantity">

                                            <fmt:formatNumber
                                                value="${purchase.quantity}"
                                                pattern="#,##0.00"/>

                                            กก.

                                        </span>

                                    </td>


                                    <!-- WASTE -->

                                    <td>

                                        <span class="waste-quantity">

                                            <i class="fa-solid fa-minus"></i>

                                            <fmt:formatNumber
                                                value="${purchase.wasteQuantity}"
                                                pattern="#,##0.00"/>

                                            กก.

                                        </span>

                                    </td>


                                    <!-- NET -->

                                    <td>

                                        <strong class="net-quantity-text">

                                            <fmt:formatNumber
                                                value="${purchase.netQuantity}"
                                                pattern="#,##0.00"/>

                                            กก.

                                        </strong>

                                    </td>


                                    <!-- TOTAL -->

                                    <td class="revenue-text">

                                        ฿<fmt:formatNumber
                                            value="${purchase.totalPrice}"
                                            pattern="#,##0.00"/>

                                    </td>


                                </tr>


                            </c:forEach>


                        </tbody>



                        <tfoot>


                            <tr>


                                <td colspan="3">

                                    รวมทั้งหมด

                                </td>


                                <td>

                                    <strong>

                                        <fmt:formatNumber
                                            value="${history.totalGrossQuantity}"
                                            pattern="#,##0.00"/>

                                        กก.

                                    </strong>

                                </td>


                                <td class="waste-total">

                                    <strong>

                                        -
                                        <fmt:formatNumber
                                            value="${history.totalWasteQuantity}"
                                            pattern="#,##0.00"/>

                                        กก.

                                    </strong>

                                </td>


                                <td class="net-total">

                                    <strong>

                                        <fmt:formatNumber
                                            value="${history.totalNetQuantity}"
                                            pattern="#,##0.00"/>

                                        กก.

                                    </strong>

                                </td>


                                <td class="revenue-text">

                                    <strong>

                                        ฿<fmt:formatNumber
                                            value="${history.totalRevenue}"
                                            pattern="#,##0.00"/>

                                    </strong>

                                </td>


                            </tr>


                        </tfoot>


                    </table>


                </div>


            </c:when>



            <c:otherwise>


                <div class="empty-box">

                    <i class="fa-solid fa-chart-line"></i>

                    <h3>
                        ยังไม่มีข้อมูลการรับซื้อผลผลิต
                    </h3>

                    <p>
                        เมื่อมีการบันทึกการรับซื้อ รายการจะแสดงในส่วนนี้
                    </p>

                </div>


            </c:otherwise>


        </c:choose>


    </section>



    <!-- =================================================
         COST
    ================================================== -->

    <section class="content-card">


        <div class="section-header">


            <div class="section-title">


                <div class="title-icon orange">

                    <i class="fa-solid fa-file-invoice-dollar"></i>

                </div>


                <div>

                    <h2>
                        ต้นทุนการเพาะปลูก
                    </h2>

                    <p>
                        ต้นทุนจากหัวพันธุ์ ปุ๋ย และใบเบิกที่ได้รับการอนุมัติ
                    </p>

                </div>


            </div>


            <strong class="cost-total">

                ต้นทุนรวม

                ฿<fmt:formatNumber
                    value="${history.totalCost}"
                    pattern="#,##0.00"/>

            </strong>


        </div>



        <c:choose>


            <c:when test="${not empty history.requisitions}">


                <c:forEach
                    items="${history.requisitions}"
                    var="requisition"
                    varStatus="reqStatus">


                    <article class="requisition-card">


                        <header class="requisition-header">


                            <div class="requisition-name">


                                <div class="requisition-icon">


                                    <c:choose>


                                        <c:when test="${reqStatus.first}">

                                            <i class="fa-solid fa-box-open"></i>

                                        </c:when>


                                        <c:otherwise>

                                            <i class="fa-solid fa-file-circle-plus"></i>

                                        </c:otherwise>


                                    </c:choose>


                                </div>


                                <div>


                                    <h3>


                                        <c:choose>


                                            <c:when test="${reqStatus.first}">

                                                หัวพันธุ์และปุ๋ย

                                            </c:when>


                                            <c:otherwise>

                                                ใบเบิกเพิ่มเติม

                                            </c:otherwise>


                                        </c:choose>


                                    </h3>


                                    <p>

                                        เลขที่ใบเบิก
                                        REQ${requisition.requisitionId}

                                    </p>


                                </div>


                            </div>



                            <div class="requisition-meta">


                                <span>

                                    <i class="fa-regular fa-calendar"></i>

                                    ${requisition.submitDate}

                                </span>


                                <span class="approved-badge">

                                    <i class="fa-solid fa-check"></i>

                                    อนุมัติแล้ว

                                </span>


                            </div>


                        </header>



                        <div class="table-wrapper">


                            <table class="cost-table">


                                <thead>

                                    <tr>

                                        <th>
                                            รายการ
                                        </th>

                                        <th>
                                            เหตุผล / รายละเอียด
                                        </th>

                                        <th>
                                            จำนวน
                                        </th>

                                        <th>
                                            ราคาต่อหน่วย
                                        </th>

                                        <th>
                                            รวม
                                        </th>

                                    </tr>

                                </thead>



                                <tbody>


                                    <c:forEach
                                        items="${requisition.details}"
                                        var="detail">


                                        <tr>


                                            <td class="item-name">

                                                <i class="fa-solid fa-box"></i>

                                                ${detail.item.itemName}

                                            </td>


                                            <td>

                                                ${detail.cause}

                                            </td>


                                            <td>

                                                ${detail.qty}

                                                <c:if test="${not empty detail.item.unit}">

                                                    ${detail.item.unit}

                                                </c:if>

                                            </td>


                                            <td>

                                                ฿<fmt:formatNumber
                                                    value="${detail.unitPrice}"
                                                    pattern="#,##0.00"/>

                                            </td>


                                            <td class="cost-text">

                                                ฿<fmt:formatNumber
                                                    value="${detail.totalPrice}"
                                                    pattern="#,##0.00"/>

                                            </td>


                                        </tr>


                                    </c:forEach>


                                </tbody>


                            </table>


                        </div>


                    </article>


                </c:forEach>


            </c:when>



            <c:otherwise>


                <div class="empty-box">

                    <i class="fa-solid fa-file-circle-xmark"></i>

                    <h3>
                        ไม่พบข้อมูลต้นทุน
                    </h3>

                    <p>
                        รอบนี้ยังไม่มีรายการต้นทุนจากใบเบิก
                    </p>

                </div>


            </c:otherwise>


        </c:choose>


    </section>



    <!-- =================================================
         FINAL PERFORMANCE
    ================================================== -->

    <section class="performance-result">


        <div class="performance-heading">

            <div class="performance-icon">

                <i class="fa-solid fa-chart-pie"></i>

            </div>

            <div>

                <span>
                    สรุปผลประกอบการ
                </span>

                <h2>
                    รายได้สุทธิของเกษตรกร
                </h2>

            </div>

        </div>



        <div class="performance-equation">


            <!-- REVENUE -->

            <div class="performance-value revenue">

                <span>
                    รายรับรวม
                </span>

                <b>

                    ฿<fmt:formatNumber
                        value="${history.totalRevenue}"
                        pattern="#,##0.00"/>

                </b>

            </div>


            <div class="equation-symbol">

                <i class="fa-solid fa-minus"></i>

            </div>


            <!-- COST -->

            <div class="performance-value cost">

                <span>
                    ต้นทุนรวม
                </span>

                <b>

                    ฿<fmt:formatNumber
                        value="${history.totalCost}"
                        pattern="#,##0.00"/>

                </b>

            </div>


            <div class="equation-symbol">

                <i class="fa-solid fa-equals"></i>

            </div>


            <!-- NET -->

            <div class="performance-value profit">

                <span>
                    รายได้สุทธิ
                </span>

                <strong>

                    ฿<fmt:formatNumber
                        value="${history.netIncome}"
                        pattern="#,##0.00"/>

                </strong>

            </div>


        </div>


    </section>


</main>


</body>

</html>