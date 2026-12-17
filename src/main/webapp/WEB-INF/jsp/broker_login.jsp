<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>เข้าสู่ระบบโบรกเกอร์ - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_login.css">
</head>
<body>

    <!-- Back Button -->
    <a href="${pageContext.request.contextPath}/" class="btn-back-home">
        <i class="fa-solid fa-arrow-left"></i>
        <span>กลับหน้าหลัก</span>
    </a>

    <!-- Center Login Card -->
    <div class="login-wrapper">
        <div class="login-card">

            <!-- Logo & Title -->
            <div class="card-header-section text-center">
                <div class="logo-icon-box">
                    <i class="fa-solid fa-user-tie"></i>
                </div>
                <span class="system-badge">POTATO SMART BROKER</span>
                <h1 class="login-title">เข้าสู่ระบบโบรกเกอร์</h1>
                <p class="login-subtitle">ระบบจัดการและเปิดรอบโควตาเพาะปลูกมันฝรั่ง</p>
            </div>

            <!-- Error Alert -->
            <c:if test="${not empty error}">
                <div class="alert-error-box">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <span>${error}</span>
                </div>
            </c:if>

            <!-- Login Form -->
            <form action="${pageContext.request.contextPath}/broker/doLogin" method="post" class="login-form">
                
                <!-- Username -->
                <div class="form-group mb-3">
                    <label class="form-label" for="userName">ชื่อผู้ใช้ (Username)</label>
                    <div class="input-wrap">
                        <span class="input-icon"><i class="fa-regular fa-user"></i></span>
                        <input type="text"
                               id="userName"
                               name="userName"
                               class="form-control custom-input"
                               placeholder="กรอกชื่อผู้ใช้"
                               required
                               autocomplete="username">
                    </div>
                </div>

                <!-- Password -->
                <div class="form-group mb-4">
                    <label class="form-label" for="password">รหัสผ่าน (Password)</label>
                    <div class="input-wrap">
                        <span class="input-icon"><i class="fa-solid fa-lock"></i></span>
                        <input type="password"
                               id="password"
                               name="password"
                               class="form-control custom-input has-toggle"
                               placeholder="กรอกรหัสผ่าน"
                               required
                               autocomplete="current-password">
                        <button class="btn-toggle-eye"
                                type="button"
                                onclick="togglePassword()"
                                aria-label="แสดงหรือซ่อนรหัสผ่าน">
                            <i class="fa-regular fa-eye" id="toggleIcon"></i>
                        </button>
                    </div>
                </div>

                <!-- Submit Button -->
                <button type="submit" class="btn-submit">
                    <span>เข้าสู่ระบบ</span>
                    <i class="fa-solid fa-arrow-right-to-bracket"></i>
                </button>
            </form>

            <div class="divider-text">
                <span>หรือ</span>
            </div>

            <!-- Switch to Farmer Portal -->
            <div class="switch-role-box">
                <div class="switch-role-info">
                    <i class="fa-solid fa-tractor"></i>
                    <span>สำหรับเกษตรกร</span>
                </div>
                <a href="${pageContext.request.contextPath}/farmer/login" class="btn-switch-role">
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