
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<nav class="broker-navbar">

    <!-- LOGO -->
    <a href="${pageContext.request.contextPath}/broker/home"
       class="broker-nav-brand">

        <div class="broker-nav-logo">
            <i class="fa-solid fa-seedling"></i>
        </div>

        <div class="broker-nav-brand-text">
            <strong>POTATO BROKER</strong>
            <span>ระบบจัดการมันฝรั่ง</span>
        </div>
    </a>

    <!-- MOBILE MENU BUTTON -->
    <button type="button"
            class="broker-nav-toggle"
            id="brokerNavToggle"
            aria-label="เปิดเมนู"
            aria-controls="brokerNavMenu"
            aria-expanded="false">

        <i class="fa-solid fa-bars"></i>
    </button>

    <!-- MENU -->
    <ul class="broker-nav-menu" id="brokerNavMenu">

        <li>
            <a href="${pageContext.request.contextPath}/broker/home"
               class="${param.activePage eq 'home' ? 'active' : ''}">

                <i class="fa-solid fa-house"></i>
                <span>หน้าแรก</span>
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/broker/cycles"
               class="${param.activePage eq 'cycle' ? 'active' : ''}">

                <i class="fa-solid fa-calendar-days"></i>
                <span>รอบเพาะปลูก</span>
            </a>
        </li>
        
      

        
    </ul>

    <!-- USER -->
    <div class="broker-nav-right">

        <div class="broker-user-pill">

            <div class="broker-user-avatar">
                <i class="fa-solid fa-user-tie"></i>
            </div>

            <div class="broker-user-info">

                <span class="broker-user-name">
                    <c:out value="${firstname}"/>
                    <c:out value="${lastname}"/>
                </span>

                <a href="${pageContext.request.contextPath}/logout"
                   class="broker-logout">

                    <i class="fa-solid fa-right-from-bracket"></i>
                    <span>ออกจากระบบ</span>
                </a>

            </div>

        </div>

    </div>

</nav>