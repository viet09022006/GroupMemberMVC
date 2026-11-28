<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.Account, model.bean.Member" %>
<%
    Account sideAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member sideMember = (session != null) ? (Member) session.getAttribute("userMember") : null;
    String currentUri = request.getRequestURI();
%>
<aside class="app-sidebar">
  <div>
    <a href="HomeServlet" class="brand-logo">
      <div class="brand-icon">
        <i class="bi bi-code-slash text-white"></i>
      </div>
      <div>
        <h5 class="fw-bold mb-0 text-white tracking-wide">Web MVC</h5>
        <small class="text-white-50" style="font-size: 11px;">Development Team</small>
      </div>
    </a>

    <!-- Menu Navigation -->
    <div class="mt-4">
      <a href="HomeServlet" class="nav-pill-btn <%= (currentUri.contains("HomeServlet") || currentUri.endsWith("/") || currentUri.contains("home.jsp")) ? "active" : "" %>">
        <i class="bi bi-house-door-fill fs-5"></i>
        <span>Trang chủ</span>
      </a>
      <a href="HomeServlet#member-section" class="nav-pill-btn">
        <i class="bi bi-people-fill fs-5"></i>
        <span>Thành viên</span>
      </a>

      <% if (sideAccount != null) { %>
      <div class="mt-3 pt-2 border-top border-white-50">
        <small class="text-uppercase text-white-50 fw-bold px-3" style="font-size: 10px; letter-spacing: 1px;">Cá Nhân</small>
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
        <small class="text-uppercase text-warning fw-bold px-3" style="font-size: 10px; letter-spacing: 1px;">Quản Trị Viên</small>
        <a href="AdminDashboardServlet" class="nav-pill-btn mt-1 <%= currentUri.contains("AdminDashboardServlet") || currentUri.contains("admin-dashboard.jsp") ? "active" : "" %>">
          <i class="bi bi-speedometer2 fs-5 text-warning"></i>
          <span>Dashboard</span>
        </a>
        <a href="AdminMemberServlet" class="nav-pill-btn <%= (currentUri.contains("AdminMemberServlet") || currentUri.contains("admin-members.jsp") || currentUri.contains("admin-member-form.jsp")) ? "active" : "" %>">
          <i class="bi bi-person-gear fs-5 text-warning"></i>
          <span>QL Thành Viên</span>
        </a>
        <a href="AdminAccountServlet" class="nav-pill-btn <%= currentUri.contains("AdminAccountServlet") || currentUri.contains("admin-accounts.jsp") ? "active" : "" %>">
          <i class="bi bi-shield-lock-fill fs-5 text-warning"></i>
          <span>QL Tài Khoản</span>
        </a>
      </div>
      <% } %>
    </div>
  </div>

  <!-- Banner Tên Lửa 3D Sống Động -->
  <div>
    <div class="rocket-box">
      <div class="rocket-img">🚀</div>
      <p class="text-white fw-bold mb-1" style="font-size: 13px;">"Cùng nhau xây dựng những sản phẩm tuyệt vời!"</p>
      <small class="text-white-50" style="font-size: 11px;">Mô hình MVC chuẩn mực</small>
    </div>

    <!-- Social Footer -->
    <div class="d-flex justify-content-center gap-3 mt-3 text-white-50 fs-6">
      <a href="#" class="text-white-50 text-decoration-none"><i class="bi bi-github"></i></a>
      <a href="#" class="text-white-50 text-decoration-none"><i class="bi bi-facebook"></i></a>
      <a href="#" class="text-white-50 text-decoration-none"><i class="bi bi-youtube"></i></a>
    </div>
    <div class="text-center text-white-50 mt-2" style="font-size: 10.5px;">
      &copy; 2026 Web MVC Team
    </div>
  </div>
</aside>
