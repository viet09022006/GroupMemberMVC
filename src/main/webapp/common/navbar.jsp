<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.Account, model.bean.Member" %>
<%
    Account navAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member navMember = (session != null) ? (Member) session.getAttribute("userMember") : null;
%>
<script>
  (function () {
    try {
      document.body.classList.toggle('theme-dark', localStorage.getItem('webMvcTheme') === 'dark');
    } catch (error) {}
    if (window.self !== window.top) document.body.classList.add('home-embedded-view');
  }());
</script>
<nav class="navbar navbar-expand-md navbar-dark site-navbar sticky-top shadow-sm">
  <div class="container">
    <a class="navbar-brand fw-bold d-flex align-items-center gap-2" href="HomeServlet">
      <img class="public-brand-logo theme-logo-light" src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-light.png?v=20261201-5" alt="WEB MVC TEAM · DUT">
      <img class="public-brand-logo theme-logo-dark" src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-dark.png?v=20261201-5" alt="" aria-hidden="true">
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="mainNavbar">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link" href="HomeServlet"><i class="bi bi-house-door me-1"></i>Trang chủ</a>
        </li>
        <li class="nav-item"><a class="nav-link" href="HomeServlet#member-section">Thành viên</a></li>
        <li class="nav-item"><a class="nav-link" href="HomeServlet#about-section">Dự án</a></li>
        <li class="nav-item"><a class="nav-link" href="HomeServlet#site-footer">Tài liệu</a></li>
        <% if (navAccount != null && navAccount.isAdmin()) { %>
        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle text-info" href="#" role="button" data-bs-toggle="dropdown">
            <i class="bi bi-shield-lock-fill me-1"></i>Quản trị hệ thống
          </a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="AdminDashboardServlet"><i class="bi bi-speedometer2 me-2"></i>Dashboard</a></li>
            <li><a class="dropdown-item" href="AdminMemberServlet"><i class="bi bi-person-lines-fill me-2"></i>Quản lý Thành viên</a></li>
            <li><a class="dropdown-item" href="AdminAccountServlet"><i class="bi bi-person-badge me-2"></i>Quản lý Tài khoản</a></li>
          </ul>
        </li>
        <% } %>
      </ul>

      <ul class="navbar-nav mb-2 mb-lg-0">
        <li class="nav-item me-lg-2"><button class="theme-toggle" type="button" aria-label="Đổi giao diện sáng/tối" title="Đổi giao diện"><i class="bi bi-moon"></i></button></li>
        <% if (navAccount == null) { %>
          <li class="nav-item">
            <a class="btn btn-sm btn-primary px-3" href="LoginServlet">
              <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập
            </a>
          </li>
        <% } else { %>
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle active d-flex align-items-center" href="#" role="button" data-bs-toggle="dropdown">
              <span class="badge <%= navAccount.isAdmin() ? "bg-danger" : "bg-success" %> me-2"><%= navAccount.getRole() %></span>
              <strong><%= navMember != null ? navMember.getFullName() : navAccount.getUsername() %></strong>
            </a>
            <ul class="dropdown-menu dropdown-menu-end shadow">
              <li><a class="dropdown-item" href="ProfileServlet"><i class="bi bi-person-circle me-2"></i>Hồ sơ cá nhân</a></li>
              <li><a class="dropdown-item" href="ChangePasswordServlet"><i class="bi bi-key me-2"></i>Đổi mật khẩu</a></li>
              <li><hr class="dropdown-divider"></li>
              <li><a class="dropdown-item text-danger" href="LogoutServlet"><i class="bi bi-box-arrow-right me-2"></i>Đăng xuất</a></li>
            </ul>
          </li>
        <% } %>
      </ul>
    </div>
  </div>
</nav>
<script>
  (function () {
    if (window.self !== window.top) {
      const embeddedNavbar = document.querySelector('.site-navbar');
      if (embeddedNavbar) embeddedNavbar.remove();
    }
    const toggle = document.querySelector('.theme-toggle');
    if (!toggle) return;
    const syncToggle = function () {
      const dark = document.body.classList.contains('theme-dark');
      toggle.innerHTML = dark ? '<i class="bi bi-sun"></i>' : '<i class="bi bi-moon"></i>';
      toggle.setAttribute('aria-pressed', dark ? 'true' : 'false');
    };
    syncToggle();
    toggle.addEventListener('click', function () {
      const dark = document.body.classList.toggle('theme-dark');
      try { localStorage.setItem('webMvcTheme', dark ? 'dark' : 'light'); } catch (error) {}
      syncToggle();
    });
  }());
</script>
