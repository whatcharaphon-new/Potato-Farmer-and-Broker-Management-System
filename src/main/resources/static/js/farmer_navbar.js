
function initializeFarmerNavbar() {

    const button = document.getElementById(
        "farmerNotificationButton"
    );

    const dropdown = document.getElementById(
        "farmerNotificationDropdown"
    );

    if (!button || !dropdown) {
        console.warn("ไม่พบ Notification Button หรือ Dropdown");
        return;
    }

    // ป้องกันการผูก Event ซ้ำ
    if (button.dataset.initialized === "true") {
        return;
    }

    button.dataset.initialized = "true";

    function setDropdown(open) {

        dropdown.classList.toggle("show", open);

        button.setAttribute(
            "aria-expanded",
            String(open)
        );
    }

    // กดกระดิ่งเพื่อเปิดหรือปิด
    button.addEventListener("click", function(event) {

        event.preventDefault();
        event.stopPropagation();

        const isOpen = dropdown.classList.contains("show");

        setDropdown(!isOpen);
    });

    // คลิกภายนอกเพื่อปิด
    document.addEventListener("click", function(event) {

        if (!button.contains(event.target)
                && !dropdown.contains(event.target)) {

            setDropdown(false);
        }
    });

    // กด Escape เพื่อปิด
    document.addEventListener("keydown", function(event) {

        if (event.key === "Escape") {
            setDropdown(false);
        }
    });

    console.log("Farmer Notification initialized");
}

// รองรับทั้งการโหลดแบบ defer และการโหลดหลัง DOM พร้อมแล้ว
if (document.readyState === "loading") {

    document.addEventListener(
        "DOMContentLoaded",
        initializeFarmerNavbar
    );

} else {

    initializeFarmerNavbar();
}