<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="th">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>หน้าแรกโบรกเกอร์ - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_navbar.css?v=3">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_home.css?v=3">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_footer.css?v=1">
    <script defer src="${pageContext.request.contextPath}/js/broker_navbar.js"></script>
</head>

<body class="broker-home-page">

    <!-- Shared Navbar -->
    <jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>

    <!-- HERO SECTION -->
    <section class="broker-hero">
        <div class="broker-hero-inner">
            <div class="broker-hero-content">
                <span class="broker-welcome-badge">
                    <i class="fa-solid fa-shield-halved"></i> ระบบสำหรับโบรกเกอร์
                </span>

                <h1>
                    ยินดีต้อนรับสู่ระบบ,<br>
                    <span>คุณ <c:out value="${firstname}"/> <c:out value="${lastname}"/></span>
                </h1>

                <p>
                    บริหารจัดการรอบเพาะปลูก อนุมัติการลงทะเบียนเกษตรกร
                    จัดสรรปัจจัยการผลิต และติดตามผลผลิตมันฝรั่งได้อย่างเป็นระบบและมีประสิทธิภาพ
                </p>

                <div class="broker-hero-actions">
                    <a href="${pageContext.request.contextPath}/broker/cycle/add" class="broker-primary-btn">
                        <i class="fa-solid fa-circle-plus"></i> เพิ่มรอบเพาะปลูกใหม่
                    </a>
                    <a href="${pageContext.request.contextPath}/broker/cycles" class="broker-secondary-btn">
                        <i class="fa-solid fa-calendar-check"></i> รอบเพาะปลูกทั้งหมด
                    </a>
                </div>
            </div>

            <!-- QUICK GUIDE (3 ขั้นตอนการจัดการ) -->
            <div class="broker-hero-guide">
                <div class="broker-guide-header">
                    <div class="broker-guide-icon">
                        <i class="fa-solid fa-list-check"></i>
                    </div>
                    <div>
                        <h2>3 ขั้นตอนการจัดการ</h2>
                        <p>ภาพรวมการทำงานของโบรกเกอร์</p>
                    </div>
                </div>

                <div class="broker-guide-step">
                    <div class="broker-step-number step-1">1</div>
                    <div class="broker-step-body">
                        <strong>สร้างและเปิดรับสมัคร</strong>
                        <span>กำหนดพันธุ์มันฝรั่ง ราคารับซื้อประกัน และโควตาเกษตรกร</span>
                    </div>
                </div>

                <div class="broker-guide-step">
                    <div class="broker-step-number step-2">2</div>
                    <div class="broker-step-body">
                        <strong>ตรวจสอบและอนุมัติ</strong>
                        <span>พิจารณาคำขอลงทะเบียน ตรวจสอบโฉนดแปลง และจัดสรรปัจจัยการผลิต</span>
                    </div>
                </div>

                <div class="broker-guide-step">
                    <div class="broker-step-number step-3">3</div>
                    <div class="broker-step-body">
                        <strong>ติดตามและรับซื้อผลผลิต</strong>
                        <span>ตรวจประวัติการติดตามแปลง อนุมัติใบเบิก และบันทึกการรับซื้อผลผลิต</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- MAIN CONTENT CONTAINER -->
    <main class="broker-home-container">

        <!-- SECTION HEADING -->
        <section class="broker-section-heading">
            <div class="broker-section-title">
                <div class="broker-section-icon">
                    <i class="fa-solid fa-shapes"></i>
                </div>
                <div>
                    <h2>เมนูการทำงานหลัก</h2>
                    <p>เลือกเมนูการจัดการที่ต้องการเพื่อเริ่มต้นทำงานในระบบ</p>
                </div>
            </div>

            <span class="broker-section-label">
                <i class="fa-solid fa-seedling"></i> POTATO SMART FARM
            </span>
        </section>

        <!-- MENU CARDS GRID -->
        <section class="broker-menu-grid">

            <!-- CARD 1: CYCLES -->
            <article class="broker-menu-card">
                <div class="broker-card-top">
                    <div class="broker-card-icon green">
                        <i class="fa-solid fa-calendar-days"></i>
                    </div>
                    <span class="broker-card-tag green-tag">การจัดการโครงการ</span>
                </div>

                <div class="broker-card-content">
                    <h3>รอบการเพาะปลูก</h3>
                    <p>
                        ตรวจสอบรายชื่อรอบโครงการ ตรวจดูคำขอลงทะเบียน อนุมัติเกษตรกร
                        และเข้าถึงกระดานสรุปผลประกอบการของแต่ละรอบ
                    </p>
                </div>

                <a href="${pageContext.request.contextPath}/broker/cycles" class="broker-card-link green-link">
                    <span>เข้าสู่รอบเพาะปลูก</span>
                    <i class="fa-solid fa-arrow-right"></i>
                </a>
            </article>

            <!-- CARD 2: ADD CYCLE -->
            <article class="broker-menu-card">
                <div class="broker-card-top">
                    <div class="broker-card-icon orange">
                        <i class="fa-solid fa-calendar-plus"></i>
                    </div>
                    <span class="broker-card-tag orange-tag">สร้างรอบใหม่</span>
                </div>

                <div class="broker-card-content">
                    <h3>เปิดรอบเพาะปลูก</h3>
                    <p>
                        สร้างรอบเพาะปลูกใหม่ กำหนดช่วงวันลงทะเบียน วันเริ่มลงแปลงปลูก
                        วันเริ่มเก็บเกี่ยว ชนิดหัวพันธุ์ และกำหนดราคารับซื้อประกัน
                    </p>
                </div>

                <a href="${pageContext.request.contextPath}/broker/cycle/add" class="broker-card-link orange-link">
                    <span>สร้างรอบเพาะปลูก</span>
                    <i class="fa-solid fa-arrow-right"></i>
                </a>
            </article>

            <!-- CARD 3: REQUISITIONS -->
            <article class="broker-menu-card">
                <div class="broker-card-top">
                    <div class="broker-card-icon blue">
                        <i class="fa-solid fa-file-invoice"></i>
                    </div>
                    <span class="broker-card-tag blue-tag">ปัจจัยการผลิต</span>
                </div>

                <div class="broker-card-content">
                    <h3>รายการใบเบิกยาและปุ๋ย</h3>
                    <p>
                        พิจารณาคำขอเบิกปัจจัยการผลิตเพิ่มเติม ปุ๋ย และสารเคมีทางการเกษตร
                        ของเกษตรกรในแต่ละรอบ พร้อมบันทึกผลการอนุมัติ
                    </p>
                </div>

                <a href="${pageContext.request.contextPath}/broker/requisitions" class="broker-card-link blue-link">
                    <span>ตรวจสอบใบเบิก</span>
                    <i class="fa-solid fa-arrow-right"></i>
                </a>
            </article>

        </section>

        <!-- FOOTER INFO BANNER -->
        <section class="broker-info-banner">
            <div class="broker-info-icon">
                <i class="fa-solid fa-lightbulb"></i>
            </div>
            <div class="broker-info-text">
                <strong>คำแนะนำการบริหารจัดการรอบเพาะปลูก</strong>
                <p>
                    เมื่อถึงกำหนดวันเก็บเกี่ยวของเกษตรกร โบรกเกอร์สามารถเข้าไปที่หน้ารายละเอียดของเกษตรกรที่อนุมัติแล้ว
                    เพื่อทำการบันทึกปริมาณผลผลิตและของเสียที่รับซื้อจริงได้ทันที
                </p>
            </div>
            <a href="${pageContext.request.contextPath}/broker/cycles" class="broker-info-btn">
                <span>จัดการรอบเพาะปลูก</span>
                <i class="fa-solid fa-arrow-right"></i>
            </a>
        </section>

    </main>
<jsp:include page="/WEB-INF/jsp/fragments/broker_footer.jsp"/>

</body>
</html>