<%@ page contentType="text/html;charset=UTF-8" %>

<footer class="broker-footer">

    <div class="broker-footer-content">

        <!-- BRAND -->
        <div class="broker-footer-brand">

            <h3>
                <i class="fa-solid fa-seedling"></i>
                Potato Smart Farm
            </h3>

            <p>
                ระบบบริหารจัดการรอบเพาะปลูก การอนุมัติเกษตรกร
                และการจัดการผลผลิตมันฝรั่งสำหรับโบรกเกอร์
            </p>

        </div>


        <!-- LINKS -->
        <nav class="broker-footer-links"
             aria-label="เมนูส่วนท้าย">

            <a href="${pageContext.request.contextPath}/broker/home">

                <i class="fa-solid fa-house"></i>
                หน้าแรก

            </a>


            <a href="${pageContext.request.contextPath}/broker/cycles">

                <i class="fa-solid fa-calendar-days"></i>
                รอบเพาะปลูก

            </a>


            <a href="${pageContext.request.contextPath}/broker/cycle/add">

                <i class="fa-solid fa-calendar-plus"></i>
                เพิ่มรอบใหม่

            </a>


            <a href="${pageContext.request.contextPath}/broker/requisitions">

                <i class="fa-solid fa-file-lines"></i>
                ใบเบิก

            </a>

        </nav>

    </div>


    <div class="broker-footer-bottom">

        <span>
            © 2026 Potato Smart Farm Management System.
            All rights reserved.
        </span>

    </div>

</footer>