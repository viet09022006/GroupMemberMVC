<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.GroupInfo, model.bean.Account, model.bean.Member" %>
<%
    Integer totalMembers = (Integer) request.getAttribute("totalMembers");
    Integer totalAccounts = (Integer) request.getAttribute("totalAccounts");
    Integer lockedAccounts = (Integer) request.getAttribute("lockedAccounts");
    GroupInfo gInfo = (GroupInfo) request.getAttribute("groupInfo");
    String msg = request.getParameter("msg");
    Account currentAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member currentMember = (session != null) ? (Member) session.getAttribute("userMember") : null;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Bảng Điều Khiển Quản Trị - Web MVC</title>
  <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/assets/images/favicon.svg">
  
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="<%= request.getContextPath() %>/assets/css/app-theme.css?v=20261201-21" rel="stylesheet">
</head>
<body>

  <%@ include file="common/sidebar.jsp" %>

  <main class="main-wrapper">
    <%@ include file="common/admin-topbar.jsp" %>
    <header class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <div class="page-eyebrow">ADMIN / TỔNG QUAN</div>
        <h3 class="fw-extrabold mb-0" style="font-weight: 800;">Dashboard Quản Trị Hệ Thống</h3>
        <p class="text-muted small mb-0">Thống kê dữ liệu, cấu hình giới thiệu nhóm và quản lý phân quyền RBAC</p>
      </div>

      <div class="d-flex gap-2">
        <a href="AdminMemberServlet?action=add" class="btn btn-primary rounded-pill px-4 fw-semibold shadow-sm" style="font-size: 13.5px;">
          <i class="bi bi-person-plus-fill me-1"></i>Thêm Thành Viên Mới
        </a>
        <a href="AdminAccountServlet" class="btn btn-outline-dark rounded-pill px-4 fw-semibold" style="font-size: 13.5px;">
          <i class="bi bi-shield-lock-fill me-1"></i>QL Tài Khoản
        </a>
      </div>
    </header>

    <% if ("info_updated".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Đã cập nhật thông tin giới thiệu nhóm thành công!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } %>

    <!-- Thẻ thống kê sử dụng số liệu từ Controller -->
    <div class="row g-3 mb-4">
      <div class="col-sm-6 col-xl-3">
        <div class="card-dashboard-3d admin-stat-card p-4 bg-primary text-white position-relative overflow-hidden">
          <div class="d-flex justify-content-between align-items-center">
            <div>
              <span class="text-uppercase small fw-bold opacity-75">Tổng Thành Viên</span>
              <h2 class="fw-extrabold mb-0 mt-1" style="font-size: 38px; font-weight: 800;"><%= totalMembers != null ? totalMembers : 0 %></h2>
            </div>
            <i class="bi bi-people-fill display-4 opacity-50"></i>
          </div>
          <div class="mt-3 pt-3 border-top border-white-50">
            <a href="AdminMemberServlet" class="text-white text-decoration-none small fw-semibold">
              Quản lý danh sách thành viên <i class="bi bi-arrow-right ms-1"></i>
            </a>
          </div>
        </div>
      </div>

      <div class="col-sm-6 col-xl-3">
        <div class="card-dashboard-3d admin-stat-card p-4 bg-success text-white position-relative overflow-hidden">
          <div class="d-flex justify-content-between align-items-center">
            <div>
              <span class="text-uppercase small fw-bold opacity-75">Tài Khoản Đăng Nhập</span>
              <h2 class="fw-extrabold mb-0 mt-1" style="font-size: 38px; font-weight: 800;"><%= totalAccounts != null ? totalAccounts : 0 %></h2>
            </div>
            <i class="bi bi-person-check-fill display-4 opacity-50"></i>
          </div>
          <div class="mt-3 pt-3 border-top border-white-50">
            <a href="AdminAccountServlet" class="text-white text-decoration-none small fw-semibold">
              Quản lý tài khoản hệ thống <i class="bi bi-arrow-right ms-1"></i>
            </a>
          </div>
        </div>
      </div>

      <div class="col-sm-6 col-xl-3">
        <div class="card-dashboard-3d admin-stat-card p-4 bg-warning text-white position-relative overflow-hidden">
          <div class="d-flex justify-content-between align-items-center">
            <div>
              <span class="text-uppercase small fw-bold opacity-75">Tài Khoản Bị Khóa</span>
              <h2 class="fw-extrabold mb-0 mt-1" style="font-size: 38px; font-weight: 800;"><%= lockedAccounts != null ? lockedAccounts : 0 %></h2>
            </div>
            <i class="bi bi-lock-fill display-4 opacity-50"></i>
          </div>
          <div class="mt-3 pt-3 border-top border-white-50">
            <span class="opacity-75 small">Chặn truy cập do vi phạm / đã xóa</span>
          </div>
        </div>
      </div>
      <div class="col-sm-6 col-xl-3">
        <div class="card-dashboard-3d admin-stat-card p-4 bg-light position-relative overflow-hidden">
          <div class="d-flex justify-content-between align-items-center">
            <div>
              <span class="text-uppercase small fw-bold text-secondary">Tài Khoản Hoạt Động</span>
              <h2 class="fw-extrabold mb-0 mt-1 text-success" style="font-size: 38px; font-weight: 800;"><%= totalAccounts != null && lockedAccounts != null ? Math.max(0, totalAccounts - lockedAccounts) : 0 %></h2>
            </div>
            <i class="bi bi-check-circle display-4 text-success opacity-50"></i>
          </div>
          <div class="mt-3 pt-3 border-top"><span class="text-secondary small">Tổng tài khoản trừ tài khoản bị khóa</span></div>
        </div>
      </div>
    </div>

    <!-- Cập nhật thông tin giới thiệu chung của nhóm -->
    <div class="card-dashboard-3d p-4 p-md-5">
      <h5 class="fw-bold text-primary mb-3">
        <i class="bi bi-pencil-square me-2"></i>Cập Nhật Thông Tin Giới Thiệu Nhóm
      </h5>
      <p class="text-muted small mb-4">Nội dung này được hiển thị nổi bật ở Banner Trang chủ cho giảng viên và khách truy cập tra cứu.</p>

      <% if (gInfo != null) { %>
      <form action="AdminMemberServlet" method="POST">
        <input type="hidden" name="action" value="update_group_info">
        <div class="row g-3">
          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Tên nhóm / Dự án</label>
            <input type="text" name="groupName" class="form-control rounded-pill px-3 py-2" value="<%= gInfo.getGroupName() %>" required>
          </div>
          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Lĩnh vực hoạt động</label>
            <input type="text" name="field" class="form-control rounded-pill px-3 py-2" value="<%= gInfo.getField() %>" required>
          </div>
          <div class="col-12">
            <label class="form-label fw-bold small text-secondary">Mục tiêu phát triển</label>
            <textarea name="goal" class="form-control rounded-4 p-3" rows="2" required><%= gInfo.getGoal() %></textarea>
          </div>
          <div class="col-12">
            <label class="form-label fw-bold small text-secondary">Nội dung / Mô tả chi tiết dự án</label>
            <textarea name="projectDescription" class="form-control rounded-4 p-3" rows="3" required><%= gInfo.getProjectDescription() %></textarea>
          </div>
          <div class="col-12 text-end pt-2">
            <button type="submit" class="btn btn-primary rounded-pill px-5 py-2.5 fw-bold shadow">
              <i class="bi bi-save me-1"></i>Lưu Thông Tin Nhóm
            </button>
          </div>
        </div>
      </form>
      <% } %>
    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
