<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.Account, model.bean.Member" %>
<%
    Account sideAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member sideMember = (session != null) ? (Member) session.getAttribute("userMember") : null;
    String currentUri = request.getRequestURI();
%>
<script>
  (function () {
    document.body.classList.add('admin-ui');
    if (window.self !== window.top) document.body.classList.add('home-embedded-view');
    try { document.body.classList.toggle('theme-dark', localStorage.getItem('webMvcTheme') === 'dark'); } catch (error) {}
  }());
</script>
<aside class="app-sidebar">
  <div>
    <a href="HomeServlet" class="brand-logo">
      <img src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-light.png?v=20261201-5" alt="WEB MVC TEAM · DUT" class="brand-logo-image theme-logo-light">
      <img src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-dark.png?v=20261201-5" alt="" aria-hidden="true" class="brand-logo-image theme-logo-dark">
    </a>

    <button type="button" class="sidebar-toggle d-lg-none" aria-expanded="false" aria-controls="adminSidebarMenu">
      <i class="bi bi-list me-2"></i>Menu quản trị
    </button>

    <!-- Menu Navigation -->
    <div class="sidebar-caption">KHÔNG GIAN LÀM VIỆC</div>
    <div class="mt-3 sidebar-menu" id="adminSidebarMenu">
      <a href="HomeServlet" class="nav-pill-btn <%= (currentUri.contains("HomeServlet") || currentUri.endsWith("/") || currentUri.contains("home.jsp")) ? "active" : "" %>">
        <i class="bi bi-house-door-fill fs-5"></i>
        <span>Trang chủ</span>
      </a>
      <% if (sideAccount != null) { %>
      <div class="mt-3 pt-2 border-top border-white-50">
        <small class="text-uppercase text-white-50 fw-bold px-3 sidebar-group-title">Cá Nhân</small>
        <a href="ProfileServlet" class="nav-pill-btn mt-1 <%= currentUri.contains("ProfileServlet") || currentUri.contains("profile.jsp") ? "active" : "" %>">
          <i class="bi bi-person-circle fs-5"></i>
          <span>Hồ sơ của tôi</span>
        </a>
        <a href="ChangePasswordServlet" class="nav-pill-btn <%= currentUri.contains("ChangePasswordServlet") || currentUri.contains("change-password.jsp") ? "active" : "" %>">
          <i class="bi bi-key-fill fs-5"></i>
          <span>Đổi mật khẩu</span>
        </a>
      </div>
      <% } %>
      
      <% if (sideAccount != null && sideAccount.isAdmin()) { %>
      <div class="mt-3 pt-2 border-top border-white-50">
        <small class="text-uppercase text-warning fw-bold px-3 sidebar-group-title">Quản Trị Hệ Thống</small>
        <a href="AdminDashboardServlet" class="nav-pill-btn mt-1 <%= currentUri.contains("AdminDashboardServlet") || currentUri.contains("admin-dashboard.jsp") ? "active" : "" %>">
          <i class="bi bi-speedometer2 fs-5 text-warning"></i>
        <span>Tổng quan</span>
        </a>
        <a href="AdminMemberServlet" class="nav-pill-btn <%= (currentUri.contains("AdminMemberServlet") || currentUri.contains("admin-members.jsp") || currentUri.contains("admin-member-form.jsp")) ? "active" : "" %>">
          <i class="bi bi-person-gear fs-5 text-warning"></i>
          <span>Quản lý thành viên</span>
        </a>
        <a href="AdminAccountServlet" class="nav-pill-btn <%= currentUri.contains("AdminAccountServlet") || currentUri.contains("admin-accounts.jsp") ? "active" : "" %>">
          <i class="bi bi-shield-lock-fill fs-5 text-warning"></i>
          <span>Quản lý tài khoản</span>
        </a>
      </div>
      <% } %>
    </div>
  </div>

  <!-- Thông điệp ngắn của khu vực quản trị -->
  <div>
    <div class="rocket-box">
      <p class="text-white fw-bold mb-1">Cùng xây dựng sản phẩm Web MVC.</p>
      <small class="text-white-50">Academic · Practical · Connected</small>
    </div>

    <div class="text-center text-white-50 mt-2" style="font-size: 10.5px;">
      &copy; 2026 Web MVC Team
    </div>
  </div>
</aside>
<script>
  if (window.self !== window.top) {
    var embeddedSidebar = document.querySelector('.app-sidebar');
    if (embeddedSidebar) embeddedSidebar.remove();
  }
  document.querySelectorAll('.sidebar-toggle').forEach(function (toggle) {
    toggle.addEventListener('click', function () {
      const sidebar = toggle.closest('.app-sidebar');
      const expanded = sidebar.classList.toggle('is-open');
      toggle.setAttribute('aria-expanded', expanded ? 'true' : 'false');
    });
  });
</script>
