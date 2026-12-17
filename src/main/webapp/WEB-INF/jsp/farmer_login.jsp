<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>เข้าสู่ระบบเกษตรกร - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_login.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

<div class="login-wrapper">
    <div class="background-overlay"></div>

    <a href="${pageContext.request.contextPath}/" class="back-home-btn">
        <i class="fa-solid fa-arrow-left"></i> กลับหน้าหลัก
    </a>

    <div class="login-glass-card">
        <div class="brand-header">
            <div class="icon-circle">
                <i class="fa-solid fa-seedling"></i>
            </div>
            <span class="brand-badge">POTATO SMART FARM</span>
            <h1>เข้าสู่ระบบเกษตรกร</h1>
            <p>ระบบจัดการและติดตามรอบเพาะปลูกมันฝรั่ง</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert-custom-error">
                <i class="fa-solid fa-triangle-exclamation"></i>
                <span>${error}</span>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/doLogin" method="post" class="login-form">
            <div class="form-group mb-3">
                <label class="form-label">ชื่อผู้ใช้ (Username)</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-user field-icon"></i>
                    <input type="text"
                           name="userName"
                           maxlength="50"
                           class="form-control custom-input"
                           placeholder="เช่น somchai_farm"
                           required>
                </div>
            </div>

            <div class="form-group mb-4">
                <label class="form-label">รหัสผ่าน (Password)</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-lock field-icon"></i>
                    <input type="password"
                           id="password"
                           name="password"
                           class="form-control custom-input"
                           placeholder="กรอกรหัสผ่านของคุณ"
                           required>
                    <button class="toggle-password-btn" type="button" onclick="togglePassword()">
                        <i class="fa-regular fa-eye" id="toggleIcon"></i>
                    </button>
                </div>
            </div>

            <button type="submit" class="btn-login-submit">
                <span>เข้าสู่ระบบ</span>
                <i class="fa-solid fa-arrow-right-to-bracket"></i>
            </button>
        </form>

        <div class="register-prompt">
            <span>ยังไม่มีบัญชีเกษตรกร?</span>
            <a href="${pageContext.request.contextPath}/register">
                ลงทะเบียนใหม่ที่นี่ <i class="fa-solid fa-chevron-right"></i>
            </a>
        </div>

        <div class="divider-line">
            <span>หรือ</span>
        </div>

        <div class="broker-switch-card">
            <div class="broker-switch-info">
                <i class="fa-solid fa-briefcase"></i>
                <span>สำหรับโบรกเกอร์</span>
            </div>
            <a href="${pageContext.request.contextPath}/broker/login" class="broker-switch-btn">
                เข้าสู่ระบบ
            </a>
        </div>
    </div>
</div>

<script>
function togglePassword() {
    const passwordInput = document.getElementById("password");
    const toggleIcon = document.getElementById("toggleIcon");

    if (passwordInput.type === "password") {
        passwordInput.type = "text";
        toggleIcon.classList.remove("fa-eye");
        toggleIcon.classList.add("fa-eye-slash");
    } else {
        passwordInput.type = "password";
        toggleIcon.classList.remove("fa-eye-slash");
        toggleIcon.classList.add("fa-eye");
    }
}
</script>
</body>
</html>