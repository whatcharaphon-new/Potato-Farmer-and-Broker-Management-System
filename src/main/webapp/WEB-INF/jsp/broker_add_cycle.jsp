<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<jsp:useBean id="pageNow" class="java.util.Date" scope="page"/>

<fmt:timeZone value="Asia/Bangkok">
    <fmt:formatDate
        value="${pageNow}"
        pattern="yyyy-MM-dd"
        var="todayDate"
        scope="page"/>
</fmt:timeZone>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>เพิ่มรอบการเพาะปลูก - Potato Smart Farm</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/broker_navbar.css?v=2">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/broker_add_cycle.css?v=8">

    <script defer
            src="${pageContext.request.contextPath}/js/broker_navbar.js?v=2"></script>
</head>

<body class="broker-add-cycle-page">

<jsp:include page="/WEB-INF/jsp/fragments/broker_navbar.jsp">
    <jsp:param name="activePage" value="cycle"/>
</jsp:include>

<main class="page-container">

    <!-- PAGE HEADER -->
    <div class="page-header">
        <div class="header-left">

            <a href="${pageContext.request.contextPath}/broker/cycles"
               class="back-btn"
               title="กลับไปหน้ารอบเพาะปลูก">
                <i class="fa-solid fa-arrow-left"></i>
            </a>

            <div class="header-icon-box">
                <i class="fa-solid fa-calendar-plus"></i>
            </div>

            <div>
                <span class="sub-badge">CREATE NEW CYCLE</span>
                <h1>เพิ่มรอบการเพาะปลูกใหม่</h1>
                <p>
                    กำหนดรายละเอียดโครงการ ชนิดพันธุ์มันฝรั่ง
                    โควตา และกำหนดการเพาะปลูก
                </p>
            </div>

        </div>
    </div>

    <!-- FORM -->
    <div class="form-container">

        <form:form
            action="${pageContext.request.contextPath}/broker/cycle/save"
            method="post"
            modelAttribute="cycle">

            <!-- ERROR MESSAGE -->
            <c:if test="${not empty error}">

                <div class="custom-alert-error">

                    <i class="fa-solid fa-circle-exclamation"></i>

                    <div>
                        <strong>เกิดข้อผิดพลาด</strong>
                        <span>
                            <c:out value="${error}"/>
                        </span>
                    </div>

                </div>

            </c:if>
            
                        <!-- ===================================
                 CARD 3 - AUTO NAMING / MANUAL OVERRIDE
            =================================== -->
            <div class="form-card cycle-naming-card">
                <div class="card-header-bar">
                    <div class="card-header-icon green">
                        <i class="fa-solid fa-tag"></i>
                    </div>
                    <div>
                        <h3>ตั้งชื่อรอบการเพาะปลูก</h3>
                        <small>ระบบตั้งชื่อจากพันธุ์และวันเริ่มปลูกให้ แต่สามารถแก้ไขชื่อเองได้</small>
                    </div>
                </div>

                <div class="form-body">
                    <div class="form-group">
                        <label class="form-label" for="cycleName">
                            ชื่อรอบการเพาะปลูก <span class="required">*</span>
                        </label>
                        <div class="input-icon-wrap">
                            <i class="fa-solid fa-tag input-icon"></i>
                            <form:input path="cycleName"
                                        id="cycleName"
                                        cssClass="form-control custom-input"
                                        placeholder="ระบบจะตั้งชื่อให้เมื่อเลือกวันเริ่มปลูก"
                                        maxlength="120"
                                        autocomplete="off"
                                        required="true"/>
                        </div>

                        <div class="cycle-auto-name-tools">
                            <span class="cycle-auto-name-status waiting"
                                  id="cycleNameMode" role="status" aria-live="polite">
                                <i class="fa-regular fa-clock"></i>
                                <span id="cycleNameModeText">รอเลือกวันเริ่มปลูก</span>
                            </span>
                            <button type="button" id="regenerateCycleName"
                                    class="cycle-regenerate-button" hidden>
                                <i class="fa-solid fa-arrows-rotate"></i>
                                ใช้ชื่อจากกำหนดการ
                            </button>
                        </div>
                        <small class="cycle-auto-name-hint" id="cycleNameHelp">
                            หลังเลือกวันเริ่มปลูก ระบบจะเติมชื่อให้โดยอัตโนมัติ
                        </small>

                        <div class="cycle-auto-name-proposal" id="cycleNameProposal" hidden>
                            <div class="cycle-auto-name-proposal-text">
                                <span>ชื่อใหม่ที่ระบบแนะนำจากกำหนดการ</span>
                                <strong id="cycleNameProposedText"></strong>
                            </div>
                            <button type="button" id="applyCycleNameProposal"
                                    class="cycle-apply-proposal-button">
                                ใช้ชื่อนี้
                            </button>
                        </div>
                    </div>
                </div>
            </div>
            

            <!-- ===================================
                 CARD 1 - BASIC INFORMATION
            =================================== -->

            <div class="form-card">

                <div class="card-header-bar">

                    <div class="card-header-icon green">
                        <i class="fa-solid fa-seedling"></i>
                    </div>

                    <div>
                        <h3>ข้อมูลพื้นฐานและโควตา</h3>
                        <small>
                            ระบุสายพันธุ์ ราคารับซื้อประกัน และจำนวนเกษตรกร
                        </small>
                    </div>

                </div>

                <div class="form-body">

                    <!-- POTATO TYPE & QUOTA -->
                    <div class="form-grid-2">

                        <div class="form-group">

                            <label class="form-label" for="potatoType">
                                ชนิดพันธุ์มันฝรั่ง
                                <span class="required">*</span>
                            </label>

                            <div class="input-icon-wrap">

                                <i class="fa-solid fa-leaf input-icon text-success"></i>

                                <form:select
                                    path="potatoType"
                                    cssClass="form-select custom-input">

                                    <form:option value="แอตแลนติก">
                                        แอตแลนติก (Atlantic)
                                    </form:option>

                                    <form:option value="สปันต้า">
                                        สปันต้า (Spunta)
                                    </form:option>

                                    <form:option value="แกรนโอลา">
                                        แกรนโอลา (Granola)
                                    </form:option>

                                </form:select>

                            </div>

                        </div>

                        <div class="form-group">

                            <label class="form-label" for="maxpeople">
                                จำนวนโควตาเกษตรกรที่เปิดรับ
                                <span class="required">*</span>
                            </label>

                            <div class="input-unit-wrap">

                                <i class="fa-solid fa-users input-icon"></i>

                                <form:input
                                    path="maxpeople"
                                    type="number"
                                    min="1"
                                    cssClass="form-control custom-input"
                                    placeholder="ระบุจำนวนคน"
                                    required="true"/>

                                <span class="input-unit">ราย</span>

                            </div>

                        </div>

                    </div>

                    <!-- PURCHASE PRICE -->
                    <div class="form-group mt-3">

                        <label class="form-label" for="purchasePrice">
                            ราคารับซื้อผลผลิตประกัน
                            <span class="required">*</span>
                        </label>

                        <div class="input-unit-wrap price-wrap">

                            <i class="fa-solid fa-baht-sign input-icon text-orange"></i>

                            <form:input
                                path="purchasePrice"
                                type="number"
                                step="0.01"
                                min="0.01"
                                cssClass="form-control custom-input"
                                placeholder="0.00"
                                required="true"/>

                            <span class="input-unit">
                                บาท / กิโลกรัม
                            </span>

                        </div>

                        <small class="form-hint">
                            <i class="fa-solid fa-circle-info me-1"></i>
                            ราคารับซื้อประกันสัญญาตามมาตรฐานรอบเพาะปลูก
                        </small>

                    </div>

                </div>
            </div>

            <!-- ===================================
                 CARD 2 - DATES
            =================================== -->

            <div class="form-card">

                <div class="card-header-bar">

                    <div class="card-header-icon blue">
                        <i class="fa-solid fa-calendar-days"></i>
                    </div>

                    <div>
                        <h3>กำหนดการและช่วงเวลาสำคัญ</h3>
                        <small>
                            ระบบจะคำนวณวันปิดรับสมัคร (+15 วัน)
                            และวันเก็บเกี่ยว (+100 วัน) ให้อัตโนมัติ
                        </small>
                    </div>

                </div>

                <div class="form-body">

                    <!-- REGISTRATION DATES -->
                    <div class="form-grid-2 mb-4">

                        <div class="form-group">

                            <label class="form-label" for="openRegDate">
                                วันเปิดรับลงทะเบียน
                                <span class="required">*</span>
                            </label>

                            <input
                                type="date"
                                id="openRegDate"
                                name="openRegDate"
                                class="form-control custom-input"
                                value="${cycle.openRegDate}"
                                min="${todayDate}"
                                required>

                        </div>

                        <div class="form-group">

                            <label class="form-label" for="endRegDate">
                                วันปิดรับลงทะเบียน
                                <span class="required">*</span>
                            </label>

                            <input
                                type="date"
                                id="endRegDate"
                                name="endRegDate"
                                class="form-control custom-input"
                                value="${cycle.endRegDate}"
                                min="${todayDate}"
                                required>

                        </div>

                    </div>

                    <!-- PLANTING AND HARVESTING -->
                    <div class="form-grid-2">

                        <div class="form-group">

                            <label class="form-label" for="plantDate">
                                วันเริ่มลงแปลงปลูก
                                <span class="required">*</span>
                            </label>

                            <input
                                type="date"
                                id="plantDate"
                                name="plantDate"
                                class="form-control custom-input"
                                value="${cycle.plantDate}"
                                min="${todayDate}"
                                required>

                        </div>

                        <div class="form-group">

                            <label class="form-label" for="harvestDate">
                                วันเริ่มเก็บเกี่ยวผลผลิต
                                <span class="required">*</span>
                            </label>

                            <input
                                type="date"
                                id="harvestDate"
                                name="harvestDate"
                                class="form-control custom-input"
                                value="${cycle.harvestDate}"
                                min="${todayDate}"
                                required>

                        </div>

                    </div>

                </div>

            </div>


            <!-- ACTION BUTTONS -->
            <div class="form-actions-wrap">

                <a href="${pageContext.request.contextPath}/broker/cycles"
                   class="btn-cancel">
                    ยกเลิก
                </a>

                <button type="submit" class="btn-submit">
                    <i class="fa-solid fa-floppy-disk me-2"></i>
                    บันทึกรอบการเพาะปลูก
                </button>

            </div>

        </form:form>

    </div>

</main>

<!-- =========================================
     CUSTOM CALENDAR + NAME SUGGESTIONS
========================================= -->

<script>
(function () {
    "use strict";

    const form = document.querySelector(".form-container form");

    const dateInputs = {
        openRegDate: document.getElementById("openRegDate"),
        endRegDate: document.getElementById("endRegDate"),
        plantDate: document.getElementById("plantDate"),
        harvestDate: document.getElementById("harvestDate")
    };

    if (!form || Object.values(dateInputs).some(function (input) {
        return !input;
    })) {
        return;
    }

    const pickerConfigs = [
        {
            id: "openRegDate",
            label: "วันเปิดรับลงทะเบียน"
        },
        {
            id: "endRegDate",
            label: "วันปิดรับลงทะเบียน"
        },
        {
            id: "plantDate",
            label: "วันเริ่มลงแปลงปลูก"
        },
        {
            id: "harvestDate",
            label: "วันเริ่มเก็บเกี่ยวผลผลิต"
        }
    ];

    const pickers = {};

    const shortWeekdays = [
        "อา", "จ", "อ", "พ", "พฤ", "ศ", "ส"
    ];

    let currentOpen = null;

    /* =====================================
       DATE UTILITIES
    ===================================== */

    function todayBangkok() {

        const parts = new Intl.DateTimeFormat("en-US", {
            timeZone: "Asia/Bangkok",
            year: "numeric",
            month: "2-digit",
            day: "2-digit"
        }).formatToParts(new Date());

        function part(type) {
            return parts.find(function (value) {
                return value.type === type;
            }).value;
        }

        return part("year") + "-"
            + part("month") + "-"
            + part("day");
    }

    function isoFromParts(year, month, day) {

        return String(year).padStart(4, "0")
            + "-"
            + String(month).padStart(2, "0")
            + "-"
            + String(day).padStart(2, "0");
    }

    function utcDate(iso) {

        const parts = iso.split("-").map(Number);

        return new Date(
            Date.UTC(
                parts[0],
                parts[1] - 1,
                parts[2]
            )
        );
    }

    function addDays(iso, count) {

        const day = utcDate(iso);

        day.setUTCDate(
            day.getUTCDate() + count
        );

        return isoFromParts(
            day.getUTCFullYear(),
            day.getUTCMonth() + 1,
            day.getUTCDate()
        );
    }

    function maxDate(a, b) {
        return a > b ? a : b;
    }

    /* =====================================
       MINIMUM ALLOWED DATES
    ===================================== */

    function minFor(id) {

        const today = todayBangkok();

        if (
            id === "endRegDate"
            && dateInputs.openRegDate.value
        ) {

            return maxDate(
                today,
                addDays(
                    dateInputs.openRegDate.value,
                    15
                )
            );
        }

        if (id === "plantDate" && dateInputs.endRegDate.value) {
            return maxDate(today, dateInputs.endRegDate.value);
        }

        if (
            id === "harvestDate"
            && dateInputs.plantDate.value
        ) {

            return maxDate(
                today,
                addDays(
                    dateInputs.plantDate.value,
                    100
                )
            );
        }

        return today;
    }

    /* =====================================
       FORMAT DATE
    ===================================== */

    function formattedDate(iso) {

        if (!iso) {
            return "เลือกวันที่";
        }

        const day = utcDate(iso);

        return new Intl.DateTimeFormat("th-TH", {
            day: "numeric",
            month: "short",
            year: "numeric",
            timeZone: "UTC"
        }).format(day);
    }

    function monthTitle(year, month) {

        const date = new Date(
            Date.UTC(year, month - 1, 1)
        );

        return new Intl.DateTimeFormat("th-TH", {
            month: "long",
            year: "numeric",
            timeZone: "UTC"
        }).format(date);
    }

    /* =====================================
       DATE FIELD DISPLAY
    ===================================== */

    function setDate(id, value) {

        dateInputs[id].value = value;

        updateButton(id);
    }

    function updateButton(id) {

        const picker = pickers[id];

        const value = dateInputs[id].value;

        picker.valueText.textContent =
            formattedDate(value);

        picker.valueText.classList.toggle(
            "is-empty",
            !value
        );

        picker.trigger.setAttribute(
            "aria-label",
            picker.label + (
                value
                    ? ": " + formattedDate(value)
                    : ": ยังไม่เลือกวันที่"
            )
        );
    }

    /* =====================================
       CALENDAR NAVIGATION
    ===================================== */

    function changeMonth(id, offset) {

        const picker = pickers[id];

        const newDate = new Date(
            Date.UTC(
                picker.year,
                picker.month - 1 + offset,
                1
            )
        );

        picker.year = newDate.getUTCFullYear();
        picker.month = newDate.getUTCMonth() + 1;

        render(id);
    }

    /* =====================================
       RENDER CALENDAR
    ===================================== */

    function render(id) {

        const picker = pickers[id];
        const min = minFor(id);
        const today = todayBangkok();

        const firstDay = new Date(
            Date.UTC(
                picker.year,
                picker.month - 1,
                1
            )
        );

        const startWeekday = firstDay.getUTCDay();

        const daysInMonth = new Date(
            Date.UTC(
                picker.year,
                picker.month,
                0
            )
        ).getUTCDate();

        picker.monthLabel.textContent =
            monthTitle(picker.year, picker.month);

        picker.prev.disabled =
            isoFromParts(
                picker.year,
                picker.month,
                1
            ).slice(0, 7) <= min.slice(0, 7);

        picker.days.replaceChildren();

        shortWeekdays.forEach(function (title) {

            const header = document.createElement("span");

            header.className = "psf-weekday";
            header.textContent = title;

            picker.days.appendChild(header);
        });

        for (let i = 0; i < startWeekday; i++) {

            const spacer = document.createElement("span");

            spacer.className = "psf-calendar-blank";
            spacer.setAttribute("aria-hidden", "true");

            picker.days.appendChild(spacer);
        }

        for (let n = 1; n <= daysInMonth; n++) {

            const iso = isoFromParts(
                picker.year,
                picker.month,
                n
            );

            const button = document.createElement("button");

            button.type = "button";
            button.className = "psf-calendar-day";
            button.textContent = String(n);
            button.dataset.date = iso;

            button.disabled = iso < min;

            if (iso === today) {
                button.classList.add("is-today");
            }

            if (iso === dateInputs[id].value) {

                button.classList.add("is-selected");
                button.setAttribute("aria-pressed", "true");
            }

            if (button.disabled) {

                button.setAttribute(
                    "aria-label",
                    "วันที่ " + n + " ไม่สามารถเลือกได้"
                );

            } else {

                button.setAttribute(
                    "aria-label",
                    "เลือกวันที่ " + formattedDate(iso)
                );
            }

            button.addEventListener("click", function () {
                selectDay(id, iso);
            });

            picker.days.appendChild(button);
        }

        picker.footer.textContent =
            "เลือกได้ตั้งแต่ " + formattedDate(min) + " เป็นต้นไป";
    }

    /* =====================================
       OPEN / CLOSE CALENDAR
    ===================================== */

    function closePicker(id) {

        const picker = pickers[id];

        if (!picker) return;

        picker.popover.hidden = true;

        picker.trigger.setAttribute(
            "aria-expanded",
            "false"
        );

        if (currentOpen === id) {
            currentOpen = null;
        }
    }

    function openPicker(id) {

        if (currentOpen === id) {
            closePicker(id);
            return;
        }

        if (currentOpen) {
            closePicker(currentOpen);
        }

        const picker = pickers[id];

        const selectedDate =
            dateInputs[id].value
            && dateInputs[id].value >= minFor(id)
                ? dateInputs[id].value
                : minFor(id);

        const date = utcDate(selectedDate);

        picker.year = date.getUTCFullYear();
        picker.month = date.getUTCMonth() + 1;

        render(id);

        picker.popover.hidden = false;

        picker.trigger.setAttribute(
            "aria-expanded",
            "true"
        );

        currentOpen = id;

        const firstAvailable =
            picker.days.querySelector(
                ".psf-calendar-day:not(:disabled)"
            );

        if (firstAvailable) {
            firstAvailable.focus({
                preventScroll: true
            });
        }
    }

    function refreshOpenPicker() {

        if (!currentOpen) return;

        const picker = pickers[currentOpen];

        const firstOfMonth = isoFromParts(
            picker.year,
            picker.month,
            1
        );

        if (
            firstOfMonth.slice(0, 7)
            < minFor(currentOpen).slice(0, 7)
        ) {

            const min = utcDate(
                minFor(currentOpen)
            );

            picker.year = min.getUTCFullYear();
            picker.month = min.getUTCMonth() + 1;
        }

        render(currentOpen);
    }

    /* =====================================
       SELECT DATE
    ===================================== */

    function selectDay(id, iso) {

        if (iso < minFor(id)) return;

        setDate(id, iso);

        if (id === "openRegDate") {

            setDate(
                "endRegDate",
                addDays(iso, 15)
            );
        }

        if (id === "plantDate") {

            setDate(
                "harvestDate",
                addDays(iso, 100)
            );
        }

        updateMinimums();

        updateAutoCycleName();

        closePicker(id);
    }

    function updateMinimums() {

        pickerConfigs.forEach(function (config) {

            const input = dateInputs[config.id];

            input.min = minFor(config.id);
        });

        refreshOpenPicker();
    }

    /* =====================================
       AUTO NAMING + MANUAL OVERRIDE
       Example: รอบปลูกแอตแลนติก พฤศจิกายน 2569
       Changes to schedule won't overwrite a manual name.
    ===================================== */

    const cycleNameInput = document.getElementById("cycleName");
    const potatoTypeInput = document.getElementById("potatoType");
    const nameMode = document.getElementById("cycleNameMode");
    const nameModeText = document.getElementById("cycleNameModeText");
    const nameHelp = document.getElementById("cycleNameHelp");
    const regenerateNameBtn = document.getElementById("regenerateCycleName");
    const nameProposal = document.getElementById("cycleNameProposal");
    const proposedNameText = document.getElementById("cycleNameProposedText");
    const applyNameBtn = document.getElementById("applyCycleNameProposal");

    const thaiMonths = [
        "มกราคม", "กุมภาพันธ์", "มีนาคม", "เมษายน",
        "พฤษภาคม", "มิถุนายน", "กรกฎาคม", "สิงหาคม",
        "กันยายน", "ตุลาคม", "พฤศจิกายน", "ธันวาคม"
    ];

    function generatedName() {
        // Only the actual planting date determines the name.
        // Do not mislabel the cycle using registration month.
        const planting = dateInputs.plantDate.value;
        if (!/^\d{4}-\d{2}-\d{2}$/.test(planting || "")) return "";
        const year = Number(planting.slice(0, 4));
        const month = Number(planting.slice(5, 7));
        if (month < 1 || month > 12 || year < 2000) return "";
        const variety = potatoTypeInput && potatoTypeInput.value.trim()
            ? potatoTypeInput.value.trim() : "มันฝรั่ง";
        return "รอบปลูก" + variety + " " + thaiMonths[month - 1] + " " + (year + 543);
    }

    // On server-side validation error the form has its previous cycle name.
    // Preserve it unless it's an exact system-generated name.
    let manualName = Boolean(
        cycleNameInput && cycleNameInput.value.trim()
        && cycleNameInput.value.trim() !== generatedName()
    );

    function updateAutoCycleName() {
        if (!cycleNameInput || !nameMode || !nameModeText) return;
        const suggested = generatedName();
        nameMode.classList.remove("auto", "manual", "waiting");
        nameProposal.hidden = true;
        regenerateNameBtn.hidden = !manualName;

        if (manualName) {
            nameMode.classList.add("manual");
            nameModeText.textContent = "กำหนดชื่อเอง";
            nameHelp.textContent = "ระบบจะไม่เขียนทับชื่อที่พิมพ์เอง คุณเปลี่ยนกลับไปใช้ชื่ออัตโนมัติได้";
            if (suggested && cycleNameInput.value.trim() !== suggested) {
                proposedNameText.textContent = suggested;
                nameProposal.hidden = false;
            }
            return;
        }

        if (suggested) {
            cycleNameInput.value = suggested;
            nameMode.classList.add("auto");
            nameModeText.textContent = "ตั้งชื่ออัตโนมัติแล้ว";
            nameHelp.textContent = "สร้างจากพันธุ์มันฝรั่งและเดือน/ปีของวันเริ่มปลูก สามารถพิมพ์แก้ได้";
        } else {
            // No planting date yet; avoid guessing a false planting month.
            cycleNameInput.value = "";
            nameMode.classList.add("waiting");
            nameModeText.textContent = "รอเลือกวันเริ่มปลูก";
            nameHelp.textContent = "เลือกวันเริ่มปลูกด้านบน ระบบจะกรอกชื่อให้อัตโนมัติ";
        }
    }

    if (cycleNameInput) {
        cycleNameInput.addEventListener("input", function () {
            manualName = true; // even if the user clears the value
            updateAutoCycleName();
        });
    }

    if (potatoTypeInput) {
        potatoTypeInput.addEventListener("change", updateAutoCycleName);
    }

    function restoreAutoNaming() {
        manualName = false;
        updateAutoCycleName();
        if (cycleNameInput) cycleNameInput.focus();
    }

    if (regenerateNameBtn) {
        regenerateNameBtn.addEventListener("click", restoreAutoNaming);
    }
    if (applyNameBtn) {
        applyNameBtn.addEventListener("click", restoreAutoNaming);
    }

    /* =====================================
       CREATE CUSTOM CALENDAR
    ===================================== */

    function makeCalendar(config) {

        const id = config.id;
        const input = dateInputs[id];

        const wrapper = document.createElement("div");
        wrapper.className = "psf-datepicker";

        const trigger = document.createElement("button");

        trigger.type = "button";
        trigger.className =
            "form-control custom-input psf-datepicker-trigger";

        trigger.setAttribute(
            "aria-haspopup",
            "dialog"
        );

        trigger.setAttribute(
            "aria-expanded",
            "false"
        );

        const popover = document.createElement("div");

        popover.className = "psf-calendar-popover";
        popover.id = "psf-calendar-" + id;

        popover.setAttribute("role", "dialog");

        popover.setAttribute(
            "aria-label",
            "ปฏิทิน: " + config.label
        );

        popover.hidden = true;

        trigger.setAttribute(
            "aria-controls",
            popover.id
        );

        const valueText = document.createElement("span");

        valueText.className =
            "psf-selected-date is-empty";

        const calendarIcon = document.createElement("i");

        calendarIcon.className =
            "fa-regular fa-calendar-days";

        calendarIcon.setAttribute(
            "aria-hidden",
            "true"
        );

        trigger.append(
            valueText,
            calendarIcon
        );

        const header = document.createElement("div");

        header.className = "psf-calendar-header";

        const prev = document.createElement("button");

        prev.type = "button";
        prev.className = "psf-calendar-nav";
        prev.innerHTML = "&#x2039;";

        prev.setAttribute(
            "aria-label",
            "เดือนก่อนหน้า"
        );

        const monthLabel = document.createElement("strong");

        monthLabel.className = "psf-month-label";

        const next = document.createElement("button");

        next.type = "button";
        next.className = "psf-calendar-nav";
        next.innerHTML = "&#x203A;";

        next.setAttribute(
            "aria-label",
            "เดือนถัดไป"
        );

        header.append(
            prev,
            monthLabel,
            next
        );

        const days = document.createElement("div");

        days.className = "psf-calendar-grid";

        const footer = document.createElement("p");

        footer.className = "psf-calendar-footnote";

        popover.append(
            header,
            days,
            footer
        );

        // เก็บ input เดิมไว้สำหรับส่งค่าไป Controller
        input.insertAdjacentElement(
            "afterend",
            wrapper
        );

        wrapper.append(
            input,
            trigger,
            popover
        );

        // เปลี่ยน input เดิมเป็น hidden
        // แต่ยังเก็บ name/id/value เดิมไว้
        input.type = "hidden";
        input.required = false;

        const minDate = utcDate(
            todayBangkok()
        );

        pickers[id] = {
            label: config.label,
            trigger: trigger,
            popover: popover,
            valueText: valueText,

            year: minDate.getUTCFullYear(),
            month: minDate.getUTCMonth() + 1,

            prev: prev,
            next: next,
            monthLabel: monthLabel,
            days: days,
            footer: footer
        };

        // แสดงวันที่เดิมเมื่อ Save Error
        updateButton(id);

        trigger.addEventListener("click", function () {
            openPicker(id);
        });

        prev.addEventListener("click", function () {

            if (!prev.disabled) {
                changeMonth(id, -1);
            }
        });

        next.addEventListener("click", function () {
            changeMonth(id, 1);
        });
    }

    /* =====================================
       INITIALIZE
    ===================================== */

    pickerConfigs.forEach(makeCalendar);

    updateMinimums();

    // แสดงชื่อแนะนำจากวันที่เดิมที่คืนค่ามาจาก Controller
    updateAutoCycleName();

    /* =====================================
       CLOSE WHEN CLICK OUTSIDE
    ===================================== */

    document.addEventListener(
        "pointerdown",
        function (event) {

            if (!currentOpen) return;

            const picker = pickers[currentOpen];

            if (
                !picker.popover.contains(event.target)
                && !picker.trigger.contains(event.target)
            ) {
                closePicker(currentOpen);
            }
        }
    );

    /* =====================================
       ESC KEY
    ===================================== */

    document.addEventListener(
        "keydown",
        function (event) {

            if (
                event.key === "Escape"
                && currentOpen
            ) {

                const id = currentOpen;

                closePicker(id);

                pickers[id].trigger.focus();
            }
        }
    );

    /* =====================================
       REFRESH DATE LIMITS
    ===================================== */

    document.addEventListener(
        "visibilitychange",
        function () {

            if (!document.hidden) {
                updateMinimums();
            }
        }
    );

    /* =====================================
       FORM VALIDATION
    ===================================== */

    form.addEventListener(
        "submit",
        function (event) {

            updateMinimums();

            for (
                let i = 0;
                i < pickerConfigs.length;
                i++
            ) {

                const id = pickerConfigs[i].id;
                const input = dateInputs[id];

                if (
                    !input.value
                    || input.value < minFor(id)
                ) {

                    event.preventDefault();

                    alert(
                        !input.value
                            ? "กรุณาเลือก"
                                + pickerConfigs[i].label

                            : pickerConfigs[i].label
                                + "ต้องไม่เป็นวันที่ในอดีตหรือก่อนวันที่กำหนด"
                    );

                    openPicker(id);

                    return;
                }
            }
        }
    );

})();
</script>

</body>
</html>