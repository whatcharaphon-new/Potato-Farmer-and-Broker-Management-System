<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Potato Smart Farm - ระบบบริหารจัดการการเพาะปลูกมันฝรั่ง</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/homepage.css">
</head>

<body>

<!-- Header Navigation -->
<nav class="navbar">
    <div class="logo">
        <div class="logo-icon"><i class="fa-solid fa-seedling"></i></div>
        <div class="logo-text">
            <span>POTATO SMART FARM</span>
            <small>ระบบบริหารการเพาะปลูกมันฝรั่ง</small>
        </div>
    </div>

    <div class="nav-links">
        <a href="#quick-menu" class="nav-item">เมนูด่วน</a>
        <a href="#features" class="nav-item">ฟีเจอร์หลัก</a>
        <a href="#roles" class="nav-item">เข้าสู่ระบบ</a>
        <a href="${pageContext.request.contextPath}/farmer/login" class="nav-btn-farmer">
            <i class="fa-solid fa-tractor"></i> เกษตรกร
        </a>
        <a href="${pageContext.request.contextPath}/broker/login" class="nav-btn-broker">
            <i class="fa-solid fa-user-tie"></i> โบรกเกอร์
        </a>
    </div>
</nav>

<!-- Hero Banner -->
<section class="hero">
    <div class="hero-overlay"></div>
    <div class="hero-content">
        <span class="hero-badge">
            <i class="fa-solid fa-shield-halved"></i> เชื่อมโยงผลผลิต วางแผนแม่นยำ ปลอดภัย
        </span>
        <h1>
            ระบบบริหารจัดการ<br>
            <span>การเพาะปลูกมันฝรั่ง</span>
        </h1>
        <p>
            ยกระดับผลผลิตมันฝรั่งไทย เชื่อมต่อเกษตรกรและโบรกเกอร์อย่างโปร่งใส 
            บริหารจัดการโควตา ติดตามแปลงปลูก และจัดสรรปัจจัยการผลิตครบวงจร
        </p>

        <div class="hero-actions">
            <a href="${pageContext.request.contextPath}/farmer/login" class="hero-btn primary-btn">
                <i class="fa-solid fa-tractor"></i> เข้าสู่ระบบเกษตรกร
            </a>
            <a href="${pageContext.request.contextPath}/broker/login" class="hero-btn secondary-btn">
                <i class="fa-solid fa-user-tie"></i> เข้าสู่ระบบโบรกเกอร์
            </a>
        </div>
    </div>
</section>

<!-- Quick Action Shortcuts -->
<div id="quick-menu" class="quick-nav-container">
    <div class="quick-grid">
        <a href="${pageContext.request.contextPath}/farmer/login" class="quick-card card-orange">
            <div class="quick-icon"><i class="fa-solid fa-file-signature"></i></div>
            <div class="quick-info">
                <h4>สมัครรอบปลูก</h4>
                <p>ลงทะเบียนเข้าร่วมโครงการ</p>
            </div>
            <div class="arrow-indicator"><i class="fa-solid fa-arrow-right"></i></div>
        </a>
        
        <a href="${pageContext.request.contextPath}/farmer/login" class="quick-card card-gold">
            <div class="quick-icon"><i class="fa-solid fa-magnifying-glass-location"></i></div>
            <div class="quick-info">
                <h4>ค้นหารอบเพาะปลูก</h4>
                <p>เช็กโควตาและพันธุ์ที่เปิดรับ</p>
            </div>
            <div class="arrow-indicator"><i class="fa-solid fa-arrow-right"></i></div>
        </a>

        <a href="${pageContext.request.contextPath}/farmer/login" class="quick-card card-green">
            <div class="quick-icon"><i class="fa-solid fa-map-location-dot"></i></div>
            <div class="quick-info">
                <h4>จัดการแปลงปลูก</h4>
                <p>รายงานความคืบหน้ารายสัปดาห์</p>
            </div>
            <div class="arrow-indicator"><i class="fa-solid fa-arrow-right"></i></div>
        </a>

        <a href="#features" class="quick-card card-blue">
            <div class="quick-icon"><i class="fa-solid fa-chart-pie"></i></div>
            <div class="quick-info">
                <h4>ภาพรวมระบบ</h4>
                <p>คู่มือและฟีเจอร์สำคัญ</p>
            </div>
            <div class="arrow-indicator"><i class="fa-solid fa-arrow-right"></i></div>
        </a>
    </div>
</div>

<!-- Stats Section -->
<section class="stats-section">
    <div class="stats-container">
        <div class="stat-card green-tint">
            <div class="stat-icon-wrap"><i class="fa-solid fa-users"></i></div>
            <div class="stat-text">
                <h3>1,500+</h3>
                <p>เกษตรกรในเครือข่าย</p>
            </div>
        </div>

        <div class="stat-card gold-tint">
            <div class="stat-icon-wrap"><i class="fa-solid fa-calendar-check"></i></div>
            <div class="stat-text">
                <h3>150+</h3>
                <p>รอบโครงการสำเร็จ</p>
            </div>
        </div>

        <div class="stat-card blue-tint">
            <div class="stat-icon-wrap"><i class="fa-solid fa-boxes-stacked"></i></div>
            <div class="stat-text">
                <h3>12,000+</h3>
                <p>ตัน ผลผลิตส่งมอบรวม</p>
            </div>
        </div>
    </div>
</section>

<!-- Features Section -->
<section id="features" class="features-section">
    <div class="section-title">
        <span class="sub-badge">SYSTEM FEATURES</span>
        <h2>ฟีเจอร์หลักเพื่อเกษตรกรรมแม่นยำ</h2>
        <p>เครื่องมือที่ออกแบบให้สอดคล้องกับวิถีชีวิตเกษตรกรและโบรกเกอร์ยุคใหม่</p>
    </div>

    <div class="feature-grid">
        <div class="feature-card f-card-green">
            <div class="feature-icon"><i class="fa-solid fa-calendar-days"></i></div>
            <h3>จัดการรอบเพาะปลูก</h3>
            <p>กำหนดช่วงเวลาเปิดรับสมัคร วันแจกจ่ายหัวพันธุ์ และรอบเก็บเกี่ยวประกันราคาชัดเจน</p>
        </div>

        <div class="feature-card f-card-gold">
            <div class="feature-icon"><i class="fa-solid fa-map-location-dot"></i></div>
            <h3>ลงทะเบียนแปลงที่ดิน</h3>
            <p>บันทึกพิกัด ขนาดไร่-งาน และแนบภาพโฉนดเพื่อความโปร่งใสและตรวจสอบสิทธิ์ได้ง่าย</p>
        </div>

        <div class="feature-card f-card-blue">
            <div class="feature-icon"><i class="fa-solid fa-chart-line"></i></div>
            <h3>ติดตามผลการเพาะปลูก</h3>
            <p>เกษตรกรส่งภาพถ่ายแปลงและบันทึกโรคพืช/แมลง เพื่อให้โบรกเกอร์ประเมินความเสี่ยงทันท่วงที</p>
        </div>

        <div class="feature-card f-card-orange">
            <div class="feature-icon"><i class="fa-solid fa-boxes-packing"></i></div>
            <h3>จัดสรรปัจจัยการผลิต</h3>
            <p>ระบบคำนวณและจัดสรรหัวพันธุ์ ปุ๋ย และเวชภัณฑ์ทางการเกษตรอัตโนมัติตามขนาดพื้นที่</p>
        </div>
    </div>
</section>

<!-- Dual Roles Portals Section -->
<section id="roles" class="roles-section">
    <div class="roles-container">
        <!-- Farmer Role Card -->
        <div class="role-portal-card farmer-portal">
            <div class="role-content">
                <span class="role-badge"><i class="fa-solid fa-seedling me-1"></i> Farmer Portal</span>
                <h2>สำหรับเกษตรกรผู้เพาะปลูก</h2>
                <p>สมัครเข้าร่วมรอบโควตา บันทึกภาพแปลงปลูก เบิกปัจจัยการผลิต และตรวจสอบผลการรับซื้อ</p>
                <a href="${pageContext.request.contextPath}/farmer/login" class="btn-role btn-role-farmer">
                    เข้าสู่ระบบเกษตรกร <i class="fa-solid fa-arrow-right"></i>
                </a>
            </div>
            <div class="role-deco-icon"><i class="fa-solid fa-tractor"></i></div>
        </div>

        <!-- Broker Role Card -->
        <div class="role-portal-card broker-portal">
            <div class="role-content">
                <span class="role-badge"><i class="fa-solid fa-briefcase me-1"></i> Broker Portal</span>
                <h2>สำหรับโบรกเกอร์ผู้เปิดโควตา</h2>
                <p>สร้างรอบโครงการ ตรวจสอบสิทธิ์แปลงที่ดิน อนุมัติใบเบิก และบริหารจัดการสต็อกผลผลิตรวม</p>
                <a href="${pageContext.request.contextPath}/broker/login" class="btn-role btn-role-broker">
                    เข้าสู่ระบบโบรกเกอร์ <i class="fa-solid fa-arrow-right"></i>
                </a>
            </div>
            <div class="role-deco-icon"><i class="fa-solid fa-handshake"></i></div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="footer">
    <div class="footer-container">
        <div class="footer-brand">
            <div class="d-flex align-items-center gap-2 mb-2">
                <div class="footer-logo-box"><i class="fa-solid fa-seedling"></i></div>
                <h3>POTATO SMART FARM</h3>
            </div>
            <p>ระบบบริหารจัดการการเพาะปลูกมันฝรั่งครบวงจรเพื่อความยั่งยืนของภาคการเกษตร</p>
        </div>
        <div class="footer-copy">
            <span>&copy; 2026 Potato Smart Farm Management System. All rights reserved.</span>
        </div>
    </div>
</footer>

</body>
</html>