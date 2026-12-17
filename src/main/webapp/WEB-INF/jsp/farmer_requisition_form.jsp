<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${editMode ? 'แก้ไขใบเบิกยาและสารเคมี' : 'แบบฟอร์มขอเบิกยาและสารเคมี'}</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@300;400;500;600;700;800;900&amp;display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_navbar.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_requisition_form.css?v=7">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/farmer_footer.css?v=1">
    <script defer src="${pageContext.request.contextPath}/js/farmer_navbar.js?v=2"></script>
</head>
<body class="official-requisition-page">
<jsp:include page="/WEB-INF/jsp/fragments/farmer_navbar.jsp">
    <jsp:param name="activePage" value="registered-cycle" />
</jsp:include>

<c:choose>
    <c:when test="${not empty returnCycleId}">
        <c:url var="backUrl" value="/farmer/registered-cycle/detail/${returnCycleId}">
            <c:param name="tab" value="requisition" />
        </c:url>
    </c:when>
    <c:otherwise>
        <c:url var="backUrl" value="/farmer/registered-cycles" />
    </c:otherwise>
</c:choose>
<c:choose>
    <c:when test="${editMode}">
        <c:set var="formAction" value="${pageContext.request.contextPath}/farmer/requisition/update-draft" />
    </c:when>
    <c:otherwise>
        <c:set var="formAction" value="${pageContext.request.contextPath}/farmer/requisition/save-draft" />
    </c:otherwise>
</c:choose>
<c:forEach items="${approvedCycles}" var="reg">
    <c:if test="${requisitionForm.registerId eq reg.registerId}">
        <c:set var="selectedRegister" value="${reg}" />
    </c:if>
</c:forEach>

<main class="official-page">
    <header class="official-header">
        <div class="official-header-left">
            <a class="official-back" href="${backUrl}" title="ย้อนกลับ"><i class="fa-solid fa-arrow-left"></i></a>
            <div class="official-title">
                <div class="official-title-mark"><i class="fa-solid fa-file-signature"></i></div>
                <div>
                    <span class="document-type">FARM INPUT REQUISITION SYSTEM</span>
                    <h1><c:choose><c:when test="${editMode}">แก้ไขแบบร่างใบเบิกยาและสารเคมี</c:when><c:otherwise>แบบฟอร์มขอเบิกยาและสารเคมี</c:otherwise></c:choose></h1>
                    <p>ระบบจัดการคำขอเบิกปัจจัยการผลิตสำหรับเกษตรกรผู้ปลูกมันฝรั่ง</p>
                </div>
            </div>
        </div>
        <div class="document-meta-box"><div class="document-status">
            <span>สถานะเอกสาร</span><strong><c:out value="${editMode ? 'แก้ไขแบบร่าง' : 'สร้างแบบร่างใหม่'}" /></strong>
        </div></div>
    </header>

    <c:if test="${not empty error}">
        <div class="official-alert error">
            <i class="fa-solid fa-circle-exclamation"></i>
            <div><strong>ไม่สามารถบันทึกข้อมูลได้</strong><p><c:out value="${error}" /></p></div>
        </div>
    </c:if>

    <form id="requisitionForm" method="post" action="${formAction}" enctype="multipart/form-data">
        <c:if test="${editMode}"><input type="hidden" name="requisitionId" value="${requisitionForm.requisitionId}"></c:if>

        <!-- SECTION 1: CYCLE -->
        <section class="official-card">
            <div class="official-section-heading">
                <div><h2>ข้อมูลรอบเพาะปลูก</h2><p>ข้อมูลรอบเพาะปลูกที่ใบเบิกฉบับนี้อ้างอิงถึง</p></div>
                <span class="readonly-label"><i class="fa-solid fa-lock"></i> ข้อมูลจากระบบ</span>
            </div>
            <c:choose>
                <c:when test="${not empty selectedRegister}">
                    <input type="hidden" name="registerId" value="${selectedRegister.registerId}">
                    <div class="official-data-grid cycle-data-grid">
                        <div class="official-data-item emphasis"><span>ชื่อรอบเพาะปลูก</span><strong><c:out value="${selectedRegister.cycle.cycleName}" /></strong></div>
                        <div class="official-data-item">
                            <span>สถานะรอบ</span>
                            <strong class="status-progress">
                                <c:choose>
                                    <c:when test="${selectedRegister.cycle.status eq 'PROGRESS'}">กำลังดำเนินการ</c:when>
                                    <c:when test="${selectedRegister.cycle.status eq 'CLOSE'}">สิ้นสุดแล้ว</c:when>
                                    <c:when test="${not empty selectedRegister.cycle.status}"><c:out value="${selectedRegister.cycle.status}" /></c:when>
                                    <c:otherwise>ไม่ระบุสถานะ</c:otherwise>
                                </c:choose>
                            </strong>
                        </div>
                        <div class="official-data-item"><span><i class="fa-regular fa-calendar-days"></i> วันที่จัดทำใบเบิก</span><strong class="requisition-date-display"></strong></div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="official-form-field">
                        <label for="registerId">รอบเพาะปลูก <span class="required">*</span></label>
                        <select id="registerId" name="registerId" required <c:if test="${empty approvedCycles}">disabled</c:if>>
                            <option value="">-- เลือกรอบเพาะปลูก --</option>
                            <c:forEach items="${approvedCycles}" var="reg">
                                <option value="${reg.registerId}" <c:if test="${requisitionForm.registerId eq reg.registerId}">selected</c:if>><c:out value="${reg.cycle.cycleName}" /> - <c:out value="${reg.cycle.potatoType}" /></option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="official-data-item requisition-date-inline"><span><i class="fa-regular fa-calendar-days"></i> วันที่จัดทำใบเบิก</span><strong class="requisition-date-display"></strong></div>
                </c:otherwise>
            </c:choose>
            <c:if test="${empty approvedCycles}">
                <div class="official-inline-warning"><i class="fa-solid fa-triangle-exclamation"></i> ขณะนี้ไม่มีรอบที่ได้รับอนุมัติและกำลังดำเนินการ จึงยังไม่สามารถสร้างใบเบิกได้</div>
            </c:if>
        </section>

        <!-- SECTION 2: FARMER -->
        <section class="official-card">
            <div class="official-section-heading"><div><h2>ข้อมูลเกษตรกรผู้ขอเบิก</h2><p>ข้อมูลผู้ยื่นคำขอที่บันทึกอยู่ในระบบปัจจุบัน</p></div>
                <span class="readonly-label"><i class="fa-solid fa-user-check"></i> ผู้ใช้งานปัจจุบัน</span>
            </div>
            <div class="farmer-formal-layout">
                <div class="farmer-identity">
                    <div class="farmer-official-avatar">
                        <c:choose><c:when test="${not empty farmer.profileImagePath}"><img src="${pageContext.request.contextPath}/uploads/profile/${farmer.profileImagePath}" alt="รูปโปรไฟล์เกษตรกร"></c:when>
                            <c:otherwise><i class="fa-solid fa-user"></i></c:otherwise></c:choose>
                    </div>
                    <div><span>ชื่อ - นามสกุล</span><strong>
                        <c:choose><c:when test="${not empty farmer}"><c:out value="${farmer.firstname}" /> <c:out value="${farmer.lastname}" /></c:when><c:otherwise><c:out value="${firstname}" /> <c:out value="${lastname}" /></c:otherwise></c:choose>
                    </strong><small><c:if test="${not empty farmer.userName}">@<c:out value="${farmer.userName}" /></c:if></small></div>
                </div>
                <div class="farmer-contact-data">
                    <div class="official-data-item"><span>เบอร์โทรศัพท์</span><strong><c:choose><c:when test="${not empty farmer.phoneNumber}"><c:out value="${farmer.phoneNumber}" /></c:when><c:otherwise>-</c:otherwise></c:choose></strong></div>
                    <div class="official-data-item address"><span>ที่อยู่</span><strong><c:choose><c:when test="${not empty farmer.address}"><c:out value="${farmer.address}" /></c:when><c:otherwise>-</c:otherwise></c:choose></strong></div>
                </div>
            </div>
        </section>

        <!-- SECTION 3: ITEMS -->
        <section class="official-card">
            <div class="official-section-heading heading-with-action">
                <div><h2>รายการยาและสารเคมีที่ขอเบิก</h2><p>ระบุรายการและจำนวนที่ต้องการขอเบิก</p></div>
                <button type="button" id="addRequisitionItemButton" class="official-add-button" data-cycle-available="${not empty approvedCycles}" onclick="addDetailRow()" <c:if test="${empty approvedCycles}">disabled</c:if>><i class="fa-solid fa-plus"></i> เพิ่มรายการ</button>
            </div>
            <div class="requisition-table-wrap">
                <table class="requisition-entry-table">
                    <thead><tr><th>ลำดับ</th><th>รายการยา / สารเคมี</th><th>จำนวน</th><th>หน่วย</th><th>ราคาต่อหน่วย</th><th>รวม</th><th>จัดการ</th></tr></thead>
                    <tbody id="detailContainer">
                        <c:choose>
                            <c:when test="${not empty requisitionForm.details}">
                                <c:forEach items="${requisitionForm.details}" var="row" varStatus="st">
                                    <tr class="detail-row">
                                        <td class="item-sequence">${st.count}</td>
                                        <td><select class="item-select" name="details[${st.index}].itemId" required>
                                            <option value="">-- เลือกรายการ --</option>
                                            <c:forEach items="${chemicalItems}" var="item"><option value="${item.itemId}" data-unit="${item.unit}" data-price="${item.unitPrice}" <c:if test="${row.itemId eq item.itemId}">selected</c:if>><c:out value="${item.itemName}" /></option></c:forEach>
                                        </select></td>
                                        <td><input class="qty-input" type="number" name="details[${st.index}].qty" value="${row.qty}" min="1" step="1" required></td>
                                        <td class="item-unit">-</td><td class="item-price">฿0.00</td><td class="item-total-price">฿0.00</td>
                                        <td><button type="button" class="table-remove-button" onclick="removeDetailRow(this)" title="ลบรายการ"><i class="fa-solid fa-trash-can"></i></button></td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr class="detail-row">
                                    <td class="item-sequence">1</td>
                                    <td><select class="item-select" name="details[0].itemId" required>
                                        <option value="">-- เลือกรายการ --</option>
                                        <c:forEach items="${chemicalItems}" var="item"><option value="${item.itemId}" data-unit="${item.unit}" data-price="${item.unitPrice}"><c:out value="${item.itemName}" /></option></c:forEach>
                                    </select></td>
                                    <td><input class="qty-input" type="number" name="details[0].qty" min="1" step="1" required></td>
                                    <td class="item-unit">-</td><td class="item-price">฿0.00</td><td class="item-total-price">฿0.00</td>
                                    <td><button type="button" class="table-remove-button" onclick="removeDetailRow(this)" title="ลบรายการ"><i class="fa-solid fa-trash-can"></i></button></td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                    <tfoot><tr><td colspan="5" class="table-total-label">รวมทั้งหมด <span id="requisitionItemCount">0</span> รายการ</td><td class="table-grand-total" id="requisitionGrandTotal">฿0.00</td><td></td></tr></tfoot>
                </table>
            </div>

            <!-- Keep exactly one option source, outside form data binding -->
            <select id="itemOptionSource" class="hidden-option-source" tabindex="-1" aria-hidden="true" disabled>
                <option value="">-- เลือกรายการ --</option>
                <c:forEach items="${chemicalItems}" var="item"><option value="${item.itemId}" data-unit="${item.unit}" data-price="${item.unitPrice}"><c:out value="${item.itemName}" /></option></c:forEach>
            </select>
            <div class="official-form-field" style="margin-top:16px;padding-top:14px;border-top:1px solid var(--official-line)">
                <label for="requisitionCause">เหตุผลและความจำเป็นในการเบิก <span class="required">*</span></label>
                <textarea id="requisitionCause" name="cause" rows="3" maxlength="255" placeholder="ระบุปัญหาในแปลงหรือวัตถุประสงค์ภาพรวมที่ต้องใช้รายการทั้งหมดนี้" required><c:out value="${requisitionForm.cause}" /></textarea>
            </div>
        </section>

        <!-- SECTION 4: FIELD IMAGES -->
        <section class="official-card">
            <div class="official-section-heading"><div><h2>ภาพประกอบสภาพแปลง</h2><p>แนบภาพถ่ายเพื่อประกอบเหตุผลการขอเบิก (สูงสุด 5 รูป)</p></div>
                <span class="image-count-badge"><strong id="selectedImageCount">0</strong> / 5 รูป</span>
            </div>
            <div class="field-image-upload">
                <label class="image-drop-area" for="plotImages">
                    <div class="upload-icon"><i class="fa-solid fa-cloud-arrow-up"></i></div>
                    <strong>เลือกรูปภาพสภาพแปลง</strong><span>รองรับ JPG, JPEG, PNG และ WEBP</span><small>เลือกได้ไม่เกิน 5 รูป</small>
                    <input type="file" id="plotImages" name="plotImages" accept="image/jpeg,image/png,image/webp" multiple>
                </label>
                <div id="imagePreviewGrid" class="image-preview-grid">
                    <div id="imageEmptyState" class="image-empty-state"><i class="fa-regular fa-images"></i><span>ยังไม่ได้แนบรูปภาพ</span></div>
                </div>
            </div>
            <div class="image-upload-note"><i class="fa-solid fa-circle-info"></i><span>ควรใช้ภาพที่เห็นสภาพต้นมันฝรั่ง อาการของโรค แมลง หรือสภาพพื้นที่ที่เกี่ยวข้องกับรายการที่ขอเบิกอย่างชัดเจน</span></div>
        </section>

        <section class="official-actions">
            <a href="${backUrl}" class="official-cancel-button">ยกเลิก</a>
            <button type="submit" class="official-save-button" <c:if test="${empty approvedCycles}">disabled</c:if>><i class="fa-solid fa-floppy-disk"></i> <c:choose><c:when test="${editMode}">บันทึกการแก้ไข</c:when><c:otherwise>บันทึกแบบร่าง</c:otherwise></c:choose></button>
        </section>
    </form>
</main>

<script>
/* =========================================================
   REQUISITION TABLE / UNIQUE ITEM SELECTION
   - Selected items disappear from other dropdowns.
   - Old items return automatically when changed or removed.
   - Edit mode keeps each row's originally selected item.
========================================================= */
const moneyFormat = new Intl.NumberFormat('th-TH', {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
});

function formatBaht(value) {
    return '฿' + moneyFormat.format(value);
}

function getDetailRows() {
    return Array.from(document.querySelectorAll('#detailContainer tr.detail-row'));
}

function getItemCatalog() {
    const source = document.getElementById('itemOptionSource');
    return source ? Array.from(source.options).filter(function(option) {
        return option.value !== '';
    }) : [];
}

function renumberRows() {
    getDetailRows().forEach(function(row, index) {
        const seq = row.querySelector('.item-sequence');
        const item = row.querySelector('.item-select');
        const qty = row.querySelector('.qty-input');
        if (seq) seq.textContent = index + 1;
        if (item) item.name = 'details[' + index + '].itemId';
        if (qty) qty.name = 'details[' + index + '].qty';
    });
}

function syncItemDropdowns() {
    const selects = getDetailRows()
        .map(function(row) { return row.querySelector('.item-select'); })
        .filter(Boolean);
    const catalog = getItemCatalog();

    // Read every selected value BEFORE rebuilding any select element.
    const chosenValues = new Set(selects.map(function(select) {
        return select.value;
    }).filter(Boolean));

    selects.forEach(function(select) {
        const ownValue = select.value;
        const options = [];
        const placeholder = document.createElement('option');
        placeholder.value = '';
        placeholder.textContent = '-- เลือกรายการ --';
        options.push(placeholder);

        catalog.forEach(function(option) {
            // A row must still display its own current selection.
            if (option.value === ownValue || !chosenValues.has(option.value)) {
                options.push(option.cloneNode(true));
            }
        });

        // Preserve the current value on editing, including any preloaded rows.
        select.replaceChildren(...options);
        select.value = ownValue;
    });

    const addButton = document.getElementById('addRequisitionItemButton');
    if (addButton) {
        const hasCycle = addButton.dataset.cycleAvailable === 'true';
        const isFull = getDetailRows().length >= catalog.length;
        addButton.disabled = !hasCycle || isFull;
        addButton.title = isFull
            ? 'เพิ่มครบจำนวนรายการยาและสารเคมีที่มีให้เลือกแล้ว'
            : 'เพิ่มรายการยาและสารเคมี';
    }
}

function updateRequisitionTotal() {
    let grandTotal = 0;
    const rows = getDetailRows();

    rows.forEach(function(row) {
        const select = row.querySelector('.item-select');
        const qtyInput = row.querySelector('.qty-input');
        if (!select || !qtyInput) return;

        const option = select.selectedOptions[0];
        const priceValue = option && option.value ? Number(option.dataset.price || 0) : 0;
        const qtyValue = Number(qtyInput.value || 0);
        const price = Number.isFinite(priceValue) ? Math.max(0, priceValue) : 0;
        const qty = Number.isFinite(qtyValue) ? Math.max(0, qtyValue) : 0;
        const unit = option && option.value ? (option.dataset.unit || '-') : '-';
        const total = price * qty;

        row.querySelector('.item-unit').textContent = unit;
        row.querySelector('.item-price').textContent = formatBaht(price);
        row.querySelector('.item-total-price').textContent = formatBaht(total);
        grandTotal += total;
    });

    document.getElementById('requisitionItemCount').textContent = rows.length;
    document.getElementById('requisitionGrandTotal').textContent = formatBaht(grandTotal);
}

function updateItemDisplay() {
    syncItemDropdowns();
    updateRequisitionTotal();
}

function addDetailRow() {
    const container = document.getElementById('detailContainer');
    const source = document.getElementById('itemOptionSource');
    const addButton = document.getElementById('addRequisitionItemButton');
    if (!container || !source || (addButton && addButton.disabled)) return;

    // Do not create more rows than the number of distinct available items.
    if (getDetailRows().length >= getItemCatalog().length) return;

    const row = document.createElement('tr');
    row.className = 'detail-row';

    const sequenceCell = document.createElement('td');
    sequenceCell.className = 'item-sequence';

    const selectCell = document.createElement('td');
    const select = document.createElement('select');
    select.className = 'item-select';
    select.required = true;
    select.innerHTML = source.innerHTML;
    select.value = '';
    selectCell.appendChild(select);

    const qtyCell = document.createElement('td');
    const qty = document.createElement('input');
    qty.type = 'number';
    qty.className = 'qty-input';
    qty.min = '1';
    qty.step = '1';
    qty.required = true;
    qtyCell.appendChild(qty);

    const unitCell = document.createElement('td');
    unitCell.className = 'item-unit';
    unitCell.textContent = '-';

    const priceCell = document.createElement('td');
    priceCell.className = 'item-price';
    priceCell.textContent = '฿0.00';

    const totalCell = document.createElement('td');
    totalCell.className = 'item-total-price';
    totalCell.textContent = '฿0.00';

    const removeCell = document.createElement('td');
    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.className = 'table-remove-button';
    removeButton.title = 'ลบรายการ';
    removeButton.innerHTML = '<i class="fa-solid fa-trash-can"></i>';
    removeButton.addEventListener('click', function() {
        removeDetailRow(removeButton);
    });
    removeCell.appendChild(removeButton);

    row.append(sequenceCell, selectCell, qtyCell, unitCell, priceCell, totalCell, removeCell);
    container.appendChild(row);

    renumberRows();
    updateItemDisplay();
    select.focus();
}

function removeDetailRow(button) {
    const rows = getDetailRows();
    if (rows.length <= 1) {
        alert('ใบเบิกต้องมีอย่างน้อย 1 รายการ');
        return;
    }

    const row = button.closest('tr.detail-row');
    if (row) row.remove();

    renumberRows();
    updateItemDisplay();
}

/* =========================================================
   IMAGE UPLOAD / PREVIEW
========================================================= */
const MAX_IMAGES = 5;
const imageInput = document.getElementById('plotImages');
const previewGrid = document.getElementById('imagePreviewGrid');
const emptyState = document.getElementById('imageEmptyState');
const imageCount = document.getElementById('selectedImageCount');
let selectedFiles = [];
function syncFileInput() {
    if (!imageInput) return;
    try {
        const transfer = new DataTransfer();
        selectedFiles.forEach(function(file) { transfer.items.add(file); });
        imageInput.files = transfer.files;
    } catch (error) { console.error('ไม่สามารถ sync file input ได้', error); }
}
function renderImagePreviews() {
    if (!previewGrid || !emptyState || !imageCount) return;
    previewGrid.querySelectorAll('.image-preview-card').forEach(function(card) { card.remove(); });
    emptyState.style.display = selectedFiles.length ? 'none' : 'flex';
    selectedFiles.forEach(function(file, index) {
        const card = document.createElement('div'); card.className = 'image-preview-card';
        const image = document.createElement('img'); image.alt = 'ภาพสภาพแปลง ' + (index + 1);
        const reader = new FileReader();
        reader.onload = function(event) { image.src = event.target.result; };
        reader.onerror = function() { console.error('อ่านรูปไม่สำเร็จ', file.name); };
        reader.readAsDataURL(file);
        const footer = document.createElement('div'); footer.className = 'image-preview-footer';
        const fileName = document.createElement('span'); fileName.textContent = file.name;
        const removeButton = document.createElement('button'); removeButton.type = 'button'; removeButton.title = 'นำรูปออก';
        removeButton.innerHTML = '<i class="fa-solid fa-xmark"></i>';
        removeButton.addEventListener('click', function(event) {
            event.preventDefault(); event.stopPropagation();
            selectedFiles.splice(index, 1);
            syncFileInput(); renderImagePreviews();
        });
        footer.append(fileName, removeButton); card.append(image, footer); previewGrid.appendChild(card);
    });
    imageCount.textContent = selectedFiles.length;
}
if (imageInput) {
    imageInput.addEventListener('change', function(event) {
        const files = Array.from(event.target.files || []);
        if (files.length === 0) return;
        const valid = files.filter(function(file) {
            return ['image/jpeg', 'image/png', 'image/webp'].includes(file.type);
        });
        if (valid.length !== files.length) alert('รองรับเฉพาะรูปภาพ JPG, PNG และ WEBP');
        const remaining = MAX_IMAGES - selectedFiles.length;
        if (remaining <= 0) { alert('สามารถแนบรูปได้สูงสุด 5 รูป'); syncFileInput(); return; }
        if (valid.length > remaining) alert('สามารถแนบรูปได้สูงสุด 5 รูป');
        valid.slice(0, remaining).forEach(function(file) {
            const duplicate = selectedFiles.some(function(existing) {
                return existing.name === file.name && existing.size === file.size && existing.lastModified === file.lastModified;
            });
            if (!duplicate) selectedFiles.push(file);
        });
        syncFileInput(); renderImagePreviews();
    });
}

/* =========================================================
   INITIALIZE / SUBMIT VALIDATION
========================================================= */
function validateRequisitionForm(event) {
    const form = document.getElementById('requisitionForm');
    if (!form) return;
    renumberRows();
    const fields = Array.from(form.querySelectorAll('[name]'));
    const bad = fields.filter(function(el) { return /^details\[\]/.test(el.name); });
    if (bad.length) {
        event.preventDefault();
        console.error('Invalid binding names:', bad);
        alert('ชื่อฟิลด์ใบเบิกไม่ถูกต้อง กรุณาลองใหม่');
        return;
    }
    const values = Array.from(form.querySelectorAll('#detailContainer .item-select'))
        .map(function(select) { return select.value; }).filter(Boolean);
    if (new Set(values).size !== values.length) {
        event.preventDefault();
        alert('พบรายการยา/สารเคมีซ้ำ กรุณารวมจำนวนไว้ในรายการเดียว');
        return;
    }
    if (!form.checkValidity()) { event.preventDefault(); form.reportValidity(); }
}
document.addEventListener('DOMContentLoaded', function() {
    const container = document.getElementById('detailContainer');
    if (container) {
        container.addEventListener('input', function(event) {
            if (event.target.matches('.qty-input')) updateRequisitionTotal();
        });
        container.addEventListener('change', function(event) {
            if (event.target.matches('.item-select')) {
                updateItemDisplay();
            } else if (event.target.matches('.qty-input')) {
                updateRequisitionTotal();
            }
        });
    }
    renumberRows(); updateItemDisplay(); renderImagePreviews();
    const now = new Date();
    const formatted = new Intl.DateTimeFormat('th-TH', {day:'numeric',month:'short',year:'numeric'}).format(now);
    document.querySelectorAll('.requisition-date-display').forEach(function(el) { el.textContent = formatted; });
    const form = document.getElementById('requisitionForm');
    if (form) form.addEventListener('submit', validateRequisitionForm);
});
</script>
</body>
</html>
