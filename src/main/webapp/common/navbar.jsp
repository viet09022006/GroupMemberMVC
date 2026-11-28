<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.Account, model.bean.Member" %>
<%
    Account currentAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member currentMember = (session != null) ? (Member) session.getAttribute("userMember") : null;
%>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top shadow-sm">
  <div class="container">
    <a class="navbar-brand fw-bold" href="HomeServlet">
      <i class="bi bi-people-fill text-primary me-2"></i>Nhóm Web MVC
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="mainNavbar">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link" href="HomeServlet"><i class="bi bi-house-door me-1"></i>Trang chủ</a>
        </li>
        <% if (currentAccount != null && currentAccount.isAdmin()) { %>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle text-warning" href="#" role="button" data-bs-toggle="dropdown">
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

      <form class="d-flex me-3" action="HomeServlet" method="GET">
        <div class="input-group">
          <input class="form-control form-control-sm" type="search" name="keyword" placeholder="Tìm thành viên..." value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
          <button class="btn btn-sm btn-outline-light" type="submit"><i class="bi bi-search"></i></button>
        </div>
      </form>

      <ul class="navbar-nav mb-2 mb-lg-0">
        <% if (currentAccount == null) { %>
          <li class="nav-item">
            <a class="btn btn-sm btn-primary px-3" href="LoginServlet">
              <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập
            </a>
          </li>
        <% } else { %>
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle active d-flex align-items-center" href="#" role="button" data-bs-toggle="dropdown">
              <span class="badge <%= currentAccount.isAdmin() ? "bg-danger" : "bg-success" %> me-2"><%= currentAccount.getRole() %></span>
              <strong><%= currentMember != null ? currentMember.getFullName() : currentAccount.getUsername() %></strong>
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
