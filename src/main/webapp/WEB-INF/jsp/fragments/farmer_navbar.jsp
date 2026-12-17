<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<nav class="farmer-navbar">
    <a href="${pageContext.request.contextPath}/farmer/home" class="farmer-nav-brand">
        <div class="farmer-nav-logo">
            <i class="fa-solid fa-seedling"></i>
        </div>
        <div class="farmer-nav-brand-text">
            <strong>POTATO FARMER</strong>
            <span>ระบบสำหรับเกษตรกร</span>
        </div>
    </a>

    <ul class="farmer-nav-menu">
        <li>
            <a href="${pageContext.request.contextPath}/farmer/home" class="${param.activePage eq 'home' ? 'active' : ''}">
                <i class="fa-solid fa-house"></i>
                <span>หน้าแรก</span>
            </a>
        </li>
        <li>
           <a href="${pageContext.request.contextPath}/farmer/registered-cycles" class="${param.activePage eq 'registered-cycle' ? 'active' : ''}">
                <i class="fa-solid fa-clipboard-check"></i>
                <span>รอบที่ลงทะเบียน</span>
            </a>
        </li>
        
          <li>
        	<a href="${pageContext.request.contextPath}/farmer/farmlands"
			   class="nav-link ${param.activePage eq 'farmlands' ? 'active' : ''}">
			
			    <i class="fa-solid fa-map-location-dot"></i>
			    พื้นที่เพาะปลูกของฉัน
			
			</a>
			        	
        </li>
       
    </ul>

    <div class="farmer-nav-right">
        <!-- Notification Section -->
        <div class="farmer-notification-wrapper">
            <button type="button" 
                    class="farmer-notification-button" 
                    id="farmerNotificationButton" 
                    aria-label="การแจ้งเตือน" 
                    aria-expanded="false">
                <i class="fa-solid fa-bell"></i>
                <c:if test="${unreadNotificationCount gt 0}">
                    <span class="farmer-notification-count">
                        <c:choose>
                            <c:when test="${unreadNotificationCount gt 99}">99+</c:when>
                            <c:otherwise>${unreadNotificationCount}</c:otherwise>
                        </c:choose>
                    </span>
                </c:if>
            </button>

            <div class="farmer-notification-dropdown" id="farmerNotificationDropdown">
                <div class="farmer-notification-header">
                    <div>
                        <h3>การแจ้งเตือน</h3>
                        <p>
                            <c:out value="${unreadNotificationCount}" default="0" /> รายการที่ยังไม่ได้อ่าน
                        </p>
                    </div>
                    <div class="farmer-notification-header-icon">
                        <i class="fa-regular fa-bell"></i>
                    </div>
                </div>

                <div class="farmer-notification-list">
                    <c:choose>
                        <c:when test="${not empty farmerNotifications}">
                            <c:forEach items="${farmerNotifications}" var="notification">
                                <a href="${pageContext.request.contextPath}/farmer/notification/${notification.notificationId}"
                                   class="farmer-notification-item ${not notification.readStatus ? 'unread' : ''}">
                                    
                                    <div class="farmer-notification-item-icon">
                                        <c:choose>
                                            <c:when test="${notification.notificationType eq 'REGISTRATION_APPROVED'}">
                                                <i class="fa-solid fa-circle-check notification-green"></i>
                                            </c:when>
                                            <c:when test="${notification.notificationType eq 'REGISTRATION_REJECTED'}">
                                                <i class="fa-solid fa-circle-xmark notification-red"></i>
                                            </c:when>
                                            <c:when test="${notification.notificationType eq 'REQUISITION_APPROVED'}">
                                                <i class="fa-solid fa-file-circle-check notification-blue"></i>
                                            </c:when>
                                            <c:when test="${notification.notificationType eq 'REQUISITION_REJECTED'}">
                                                <i class="fa-solid fa-file-circle-xmark notification-red"></i>
                                            </c:when>
                                            <c:otherwise>
                                                <i class="fa-solid fa-bell notification-orange"></i>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div class="farmer-notification-content">
                                        <strong><c:out value="${notification.title}" /></strong>
                                        <p><c:out value="${notification.message}" /></p>
                                        <small class="farmer-notification-time" data-time="${notification.createdAt}">
                                            <c:out value="${notification.createdAt}" />
                                        </small>
                                    </div>

                                    <c:if test="${not notification.readStatus}">
                                        <span class="farmer-unread-dot"></span>
                                    </c:if>
                                </a>
                            </c:forEach>
                        </c:when>

                        <c:otherwise>
                            <div class="farmer-notification-empty">
                                <div class="farmer-notification-empty-icon">
                                    <i class="fa-regular fa-bell-slash"></i>
                                </div>
                                <strong>ยังไม่มีการแจ้งเตือน</strong>
                                <span>เมื่อมีความเคลื่อนไหวจะแสดงที่นี่</span>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- User Profile Pill -->
        <div class="farmer-user-pill">
            <a href="${pageContext.request.contextPath}/farmer/profile" class="farmer-user-avatar" title="ข้อมูลส่วนตัว">
                <i class="fa-solid fa-user"></i>
            </a>
            <div class="farmer-user-info">
                <span class="farmer-user-name">
                    <c:out value="${firstname}" /> <c:out value="${lastname}" />
                </span>
                <a href="${pageContext.request.contextPath}/logout" class="farmer-logout">
                    <i class="fa-solid fa-right-from-bracket"></i> ออกจากระบบ
                </a>
            </div>
        </div>
    </div>
</nav>