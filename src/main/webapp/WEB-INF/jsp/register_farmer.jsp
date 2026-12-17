<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ลงทะเบียนเกษตรกร - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register_farmer.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>
<div class="register-wrapper">
    <div class="background-overlay"></div>

    <a href="${pageContext.request.contextPath}/" class="back-home-btn">
        <i class="fa-solid fa-arrow-left"></i> กลับหน้าหลัก
    </a>

    <div class="register-glass-card">
        <div class="brand-header">
            <div class="icon-circle"><i class="fa-solid fa-seedling"></i></div>
            <span class="brand-badge">POTATO SMART FARM</span>
            <h1>สมัครสมาชิกเกษตรกร</h1>
            <p>กรอกข้อมูลเพื่อลงทะเบียนรับโควตาและบริหารจัดการแปลงเพาะปลูก</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert-custom-error" role="alert">
                <i class="fa-solid fa-triangle-exclamation"></i>
                <span><c:out value="${error}"/></span>
            </div>
        </c:if>

        <form id="farmerRegisterForm"
              action="${pageContext.request.contextPath}/doRegister"
              method="post"
              enctype="multipart/form-data"
              class="register-form">

            <div class="profile-upload-section">
                <div class="avatar-wrapper">
                    <img id="profilePreview" src="${pageContext.request.contextPath}/images/default-profile.png" alt="Profile Preview">
                    <label for="profileImage" class="upload-btn-floating" title="เลือกรูปถ่าย">
                        <i class="fa-solid fa-camera"></i>
                    </label>
                    <input type="file" name="profileImage" id="profileImage"
                           accept="image/jpeg,image/png,image/webp"
                           onchange="previewProfileImage(this)">
                </div>
                <div class="upload-meta">
                    <strong>รูปโปรไฟล์เกษตรกร</strong>
                    <small>รองรับไฟล์ภาพ JPG, PNG และ WEBP</small>
                </div>
            </div>

            <div class="form-group mb-3">
                <label class="form-label" for="userName">ชื่อผู้ใช้ (Username) <span class="required">*</span></label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-user field-icon"></i>
                    <input type="text" id="userName" name="userName"
                           class="form-control custom-input"
                           placeholder="เช่น somchai_farm"
                           value="${fn:escapeXml(farmer.userName)}"
                           pattern="[A-Za-z0-9_]+"
                           title="ใช้ได้เฉพาะตัวอักษรภาษาอังกฤษ ตัวเลข และ _"
                           autocomplete="username" required>
                </div>
            </div>

            <div class="row g-2 mb-3">
                <div class="col-md-6 form-group">
                    <label class="form-label" for="password">รหัสผ่าน <span class="required">*</span></label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-lock field-icon"></i>
                        <input type="password" id="password" name="password"
                               class="form-control custom-input"
                               placeholder="อย่างน้อย 6 ตัวอักษร"
                               minlength="6" autocomplete="new-password" required>
                        <button class="toggle-password-btn" type="button" onclick="togglePassword('password', this)">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                    </div>
                </div>
                <div class="col-md-6 form-group">
                    <label class="form-label" for="confirmPassword">ยืนยันรหัสผ่าน <span class="required">*</span></label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-shield-halved field-icon"></i>
                        <input type="password" id="confirmPassword" name="confirmPassword"
                               class="form-control custom-input"
                               placeholder="กรอกรหัสผ่านซ้ำ"
                               minlength="6" autocomplete="new-password" required>
                        <button class="toggle-password-btn" type="button" onclick="togglePassword('confirmPassword', this)">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                    </div>
                    <small class="text-danger d-none mt-1" id="passwordMismatchMessage">
                        รหัสผ่านและยืนยันรหัสผ่านไม่ตรงกัน
                    </small>
                </div>
            </div>

            <div class="row g-2 mb-3">
                <div class="col-md-6 form-group">
                    <label class="form-label" for="firstname">ชื่อจริง <span class="required">*</span></label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-address-card field-icon"></i>
                        <input type="text" id="firstname" name="firstname"
                               class="form-control custom-input"
                               placeholder="เช่น สมชาย"
                               value="${fn:escapeXml(farmer.firstname)}" required>
                    </div>
                </div>
                <div class="col-md-6 form-group">
                    <label class="form-label" for="lastname">นามสกุล <span class="required">*</span></label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-address-card field-icon"></i>
                        <input type="text" id="lastname" name="lastname"
                               class="form-control custom-input"
                               placeholder="เช่น ใจดี"
                               value="${fn:escapeXml(farmer.lastname)}" required>
                    </div>
                </div>
            </div>

            <div class="form-group mb-3">
                <label class="form-label" for="phoneNumber">เบอร์โทรศัพท์ <span class="required">*</span></label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-phone field-icon"></i>
                    <input type="tel" id="phoneNumber" name="phoneNumber"
                           class="form-control custom-input"
                           placeholder="เช่น 0812345678"
                           value="${fn:escapeXml(farmer.phoneNumber)}"
                           maxlength="10" pattern="[0-9]{10}" inputmode="numeric"
                           title="กรุณากรอกเบอร์โทรศัพท์ 10 หลัก" required>
                </div>
            </div>

            <div class="form-group mb-4">
                <label class="form-label" for="address">ที่อยู่ตามทะเบียนบ้าน <span class="required">*</span></label>
                <div class="input-wrapper align-items-start">
                    <i class="fa-solid fa-location-dot field-icon textarea-icon"></i>
                    <textarea id="address" name="address"
                              class="form-control custom-input address-box" rows="2"
                              placeholder="บ้านเลขที่ หมู่ ตำบล อำเภอ จังหวัด"
                              required><c:out value="${farmer.address}"/></textarea>
                </div>
            </div>

            <button type="submit" class="btn-register-submit">
                <span>ยืนยันการสมัครสมาชิก</span>
                <i class="fa-solid fa-arrow-right-long"></i>
            </button>
        </form>

        <div class="login-prompt">
            <span>มีบัญชีเกษตรกรอยู่แล้ว?</span>
            <a href="${pageContext.request.contextPath}/farmer/login">
                เข้าสู่ระบบที่นี่ <i class="fa-solid fa-chevron-right"></i>
            </a>
        </div>
    </div>
</div>

<script>
function togglePassword(id, btn) {
    const input = document.getElementById(id);
    const icon = btn.querySelector('i');
    if (input.type === 'password') {
        input.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        input.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
}

function previewProfileImage(input) {
    const file = input.files && input.files[0];
    if (file) {
        const preview = document.getElementById('profilePreview');
        if (preview.dataset.previewUrl) URL.revokeObjectURL(preview.dataset.previewUrl);
        const url = URL.createObjectURL(file);
        preview.dataset.previewUrl = url;
        preview.src = url;
    }
}

const form = document.getElementById('farmerRegisterForm');
const passwordInput = document.getElementById('password');
const confirmInput = document.getElementById('confirmPassword');
const mismatchMessage = document.getElementById('passwordMismatchMessage');

function checkPasswords() {
    const mismatch = confirmInput.value.length > 0 &&
                     passwordInput.value !== confirmInput.value;
    confirmInput.setCustomValidity(mismatch ? 'รหัสผ่านและยืนยันรหัสผ่านไม่ตรงกัน' : '');
    mismatchMessage.classList.toggle('d-none', !mismatch);
    return !mismatch;
}

passwordInput.addEventListener('input', checkPasswords);
confirmInput.addEventListener('input', checkPasswords);
form.addEventListener('submit', function (event) {
    checkPasswords();
    if (!form.checkValidity()) {
        event.preventDefault();
        form.reportValidity();
    }
});
</script>
</body>
</html>
