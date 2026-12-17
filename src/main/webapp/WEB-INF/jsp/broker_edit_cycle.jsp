<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>แก้ไขรอบการเพาะปลูก - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_edit_cycle.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/broker_navbar.css?v=1">
	<script defer src="${pageContext.request.contextPath}/js/broker_navbar.js?v=1"></script>
</head>

<body>

<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="cycle"/>
</jsp:include>

<!-- Page Container -->
<div class="page-container">

    <!-- Header Section -->
    <div class="page-header">
        <div class="header-left">
            <a href="${pageContext.request.contextPath}/broker/cycle/detail/${cycle.cyleId}" class="back-btn" title="กลับไปหน้ารายละเอียด">
                <i class="fa-solid fa-arrow-left"></i>
            </a>
            <div class="header-icon-box">
                <i class="fa-solid fa-pen-to-square"></i>
            </div>
            <div>
                <div class="d-flex align-items-center gap-2">
                    <span class="sub-badge">EDIT CROP CYCLE</span>
                    <span class="cycle-id-pill"><i class="fa-solid fa-hashtag"></i> CC${cycle.cyleId}</span>
                </div>
                <h2>แก้ไขรอบการเพาะปลูก</h2>
                <p>ปรับปรุงสถานะ ข้อมูลโควตา และกำหนดการเพาะปลูกของรอบนี้</p>
            </div>
        </div>
    </div>

    <!-- Form Section -->
    <form:form action="${pageContext.request.contextPath}/broker/cycle/update"
               method="post"
               modelAttribute="cycle">

        <form:hidden path="cyleId"/>

        <!-- 1. สถานะรอบการเพาะปลูก -->
        <div class="content-card mb-4">
            <div class="card-header-bar">
                <div class="card-header-icon blue">
                    <i class="fa-solid fa-sliders"></i>
                </div>
                <div>
                    <h4>สถานะรอบการเพาะปลูก</h4>
                    <small class="text-muted">กำหนดสถานะการทำงานปัจจุบันของโครงการ</small>
                </div>
            </div>

            <div class="status-options-grid">
                <!-- OPEN -->
                <label class="status-select-card open">
                    <form:radiobutton path="status" value="OPEN"/>
                    <div class="status-card-body">
                        <div class="status-radio-indicator"></div>
                        <div class="status-icon"><i class="fa-solid fa-door-open"></i></div>
                        <strong>เปิดรับลงทะเบียน</strong>
                        <span>เกษตรกรสามารถยื่นคำขอเข้าร่วมรอบนี้ได้</span>
                    </div>
                </label>

                <!-- PROGRESS -->
                <label class="status-select-card progress-mode">
                    <form:radiobutton path="status" value="PROGRESS"/>
                    <div class="status-card-body">
                        <div class="status-radio-indicator"></div>
                        <div class="status-icon"><i class="fa-solid fa-spinner fa-spin"></i></div>
                        <strong>กำลังดำเนินการ</strong>
                        <span>แปลงปลูกเริ่มลงเพาะปลูกและติดตามผล</span>
                    </div>
                </label>

                <!-- CLOSE -->
                <label class="status-select-card close-mode">
                    <form:radiobutton path="status" value="CLOSE"/>
                    <div class="status-card-body">
                        <div class="status-radio-indicator"></div>
                        <div class="status-icon"><i class="fa-solid fa-circle-check"></i></div>
                        <strong>เสร็จสิ้น</strong>
                        <span>เก็บเกี่ยวผลผลิตและปิดรอบโครงการแล้ว</span>
                    </div>
                </label>

                <!-- CANCEL -->
                <label class="status-select-card cancel-mode">
                    <form:radiobutton path="status" value="CANCEL"/>
                    <div class="status-card-body">
                        <div class="status-radio-indicator"></div>
                        <div class="status-icon"><i class="fa-solid fa-ban"></i></div>
                        <strong>ยกเลิก</strong>
                        <span>ยกเลิกรอบเพาะปลูกนี้</span>
                    </div>
                </label>
            </div>
        </div>

        <!-- 2. ข้อมูลพื้นฐาน -->
        <div class="content-card mb-4">
            <div class="card-header-bar">
                <div class="card-header-icon green">
                    <i class="fa-solid fa-seedling"></i>
                </div>
                <div>
                    <h4>ข้อมูลพื้นฐานและโควตา</h4>
                    <small class="text-muted">ข้อมูลหลักเกี่ยวกับพันธุ์มันฝรั่งและราคารับซื้อ</small>
                </div>
            </div>

            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label">รหัสรอบ</label>
                    <input type="text" class="custom-input readonly-input" value="CC${cycle.cyleId}" readonly>
                </div>

                <div class="form-group">
                    <label class="form-label" for="cycleName">ชื่อรอบการเพาะปลูก <span class="text-danger">*</span></label>
                    <form:input path="cycleName" id="cycleName" cssClass="custom-input" placeholder="เช่น รอบฤดูแล้ง 1/2569" required="true"/>
                </div>

                <div class="form-group">
                    <label class="form-label" for="potatoType">ชนิดพันธุ์มันฝรั่ง <span class="text-danger">*</span></label>
                    <form:select path="potatoType" id="potatoType" cssClass="custom-select" required="true">
                        <form:option value="แอตแลนติก">แอตแลนติก (Atlantic)</form:option>
                        <form:option value="สปันต้า">สปันต้า (Spunta)</form:option>
                        <form:option value="แกรนโอลา">แกรนโอลา (Granola)</form:option>
                    </form:select>
                </div>

                <div class="form-group">
                    <label class="form-label" for="maxpeople">จำนวนเกษตรกรที่รับ (ท่าน) <span class="text-danger">*</span></label>
                    <form:input path="maxpeople" id="maxpeople" type="number" min="1" cssClass="custom-input" placeholder="เช่น 50" required="true"/>
                </div>

                <div class="form-group">
                    <label class="form-label" for="purchasePrice">ราคารับซื้อประกัน (บาท/กก.) <span class="text-danger">*</span></label>
                    <form:input path="purchasePrice" id="purchasePrice" type="number" step="0.01" min="0" cssClass="custom-input" placeholder="เช่น 14.50" required="true"/>
                </div>
            </div>
        </div>

        <!-- 3. กำหนดการและช่วงเวลาสำคัญ -->
        <div class="content-card mb-4">
            <div class="card-header-bar">
                <div class="card-header-icon gold">
                    <i class="fa-regular fa-calendar-days"></i>
                </div>
                <div>
                    <h4>กำหนดเวลาและช่วงสำคัญ</h4>
                    <small class="text-muted">ระบุกรอบเวลาตั้งแต่รับลงทะเบียนจนถึงเก็บเกี่ยวผลผลิต</small>
                </div>
            </div>

            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label">วันเปิดรับลงทะเบียน <span class="text-danger">*</span></label>
                    <input type="date" name="openRegDate" value="${cycle.openRegDate}" class="custom-input" required>
                </div>

                <div class="form-group">
                    <label class="form-label">วันปิดรับลงทะเบียน <span class="text-danger">*</span></label>
                    <input type="date" name="endRegDate" value="${cycle.endRegDate}" class="custom-input" required>
                </div>

                <div class="form-group">
                    <label class="form-label">วันเริ่มลงแปลงปลูก <span class="text-danger">*</span></label>
                    <input type="date" name="plantDate" value="${cycle.plantDate}" class="custom-input" required>
                </div>

                <div class="form-group">
                    <label class="form-label">วันเริ่มเก็บเกี่ยวผลผลิต <span class="text-danger">*</span></label>
                    <input type="date" name="harvestDate" value="${cycle.harvestDate}" class="custom-input" required>
                </div>

              
            </div>
        </div>

        <!-- Form Actions Bar -->
        <div class="form-actions-bar">
            <a href="${pageContext.request.contextPath}/broker/cycle/detail/${cycle.cyleId}" class="btn-action-cancel">
                <i class="fa-solid fa-xmark"></i> ยกเลิก
            </a>
            <button type="submit" class="btn-action-save">
                <i class="fa-solid fa-floppy-disk"></i> บันทึกการแก้ไข
            </button>
        </div>

    </form:form>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>