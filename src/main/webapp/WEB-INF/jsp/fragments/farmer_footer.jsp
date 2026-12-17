<%@ page contentType="text/html;charset=UTF-8" %>

<footer class="farmer-footer">

    <div class="farmer-footer-content">

        <!-- BRAND -->
        <div class="farmer-footer-brand">

            <h3>
                <i class="fa-solid fa-seedling"></i>
                Potato Smart Farm
            </h3>

            <p>
                ระบบบริหารจัดการและพัฒนาห่วงโซ่การผลิตมันฝรั่ง
                สำหรับเกษตรกรไทย
            </p>

        </div>


        <!-- LINKS -->
        <nav class="farmer-footer-links"
             aria-label="เมนูส่วนท้าย">

            <a href="${pageContext.request.contextPath}/farmer/home">

                <i class="fa-solid fa-house"></i>
                หน้าแรก

            </a>


            <a href="${pageContext.request.contextPath}/farmer/home#cycles">

                <i class="fa-solid fa-seedling"></i>
                รอบเพาะปลูก

            </a>


            <a href="${pageContext.request.contextPath}/farmer/registered-cycles">

                <i class="fa-solid fa-clipboard-check"></i>
                รอบที่ลงทะเบียน

            </a>


            <a href="${pageContext.request.contextPath}/farmer/requisitions">

                <i class="fa-solid fa-file-invoice"></i>
                รายการเบิก

            </a>

        </nav>

    </div>


    <div class="farmer-footer-bottom">

        <span>
            © 2026 Potato Smart Farm Management System.
            All rights reserved.
        </span>

    </div>

</footer>