<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.Account, model.bean.Member" %>
<%
    String success = (String) request.getAttribute("successMessage");
    String error = (String) request.getAttribute("errorMessage");
    Account currentAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member currentMember = (session != null) ? (Member) session.getAttribute("userMember") : null;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đổi Mật Khẩu - Web MVC</title>
  <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/assets/images/favicon.svg">
  
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="<%= request.getContextPath() %>/assets/css/app-theme.css?v=20261201-21" rel="stylesheet">
</head>
<body class="account-page password-page">
  <%@ include file="common/navbar.jsp" %>

  <main class="main-wrapper">
    <header class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <div class="page-eyebrow">ACCOUNT / SECURITY</div>
        <h3 class="fw-extrabold mb-0" style="font-weight: 800;">Đổi Mật Khẩu Đăng Nhập</h3>
        <p class="text-muted small mb-0">Bảo vệ tài khoản của bạn với mật khẩu an toàn</p>
      </div>
    </header>

    <div class="row">
      <div class="col-lg-5 security-intro">
        <div class="security-illustration"><i class="bi bi-shield-lock-fill"></i></div>
        <span class="page-eyebrow">BẢO MẬT TÀI KHOẢN</span>
        <h2>Giữ tài khoản của bạn an toàn</h2>
        <p>Đổi mật khẩu định kỳ và chọn mật khẩu khó đoán để bảo vệ thông tin cá nhân trong WEB MVC TEAM.</p>
      </div>
      <div class="col-lg-7">
        <div class="card-dashboard-3d p-4 p-md-5">
          <% if (success != null) { %>
            <div class="alert alert-success shadow-sm rounded-4 mb-3 d-flex align-items-center gap-2">
              <i class="bi bi-check-circle-fill fs-5"></i>
              <span><%= success %></span>
            </div>
          <% } %>

          <% if (error != null) { %>
            <div class="alert alert-danger shadow-sm rounded-4 mb-3 d-flex align-items-center gap-2">
              <i class="bi bi-exclamation-triangle-fill fs-5"></i>
              <span><%= error %></span>
            </div>
          <% } %>

          <form action="ChangePasswordServlet" method="POST">
            <div class="mb-3 position-relative">
              <label class="form-label fw-bold small text-secondary">Mật khẩu hiện tại</label>
              <input type="password" id="oldPassword" name="oldPassword" class="form-control rounded-pill px-3 py-2 password-control" required placeholder="Nhập mật khẩu hiện tại...">
              <button type="button" class="password-toggle" data-password-toggle="oldPassword" aria-label="Hiện mật khẩu"><i class="bi bi-eye"></i></button>
            </div>

            <div class="mb-3 position-relative">
              <label class="form-label fw-bold small text-secondary">Mật khẩu mới</label>
              <input type="password" id="newPassword" name="newPassword" class="form-control rounded-pill px-3 py-2 password-control" required minlength="6" placeholder="Tối thiểu 6 ký tự...">
              <button type="button" class="password-toggle" data-password-toggle="newPassword" aria-label="Hiện mật khẩu"><i class="bi bi-eye"></i></button>
            </div>

            <div class="mb-4 position-relative">
              <label class="form-label fw-bold small text-secondary">Xác nhận mật khẩu mới</label>
              <input type="password" id="confirmPassword" name="confirmPassword" class="form-control rounded-pill px-3 py-2 password-control" required minlength="6" placeholder="Nhập lại mật khẩu mới...">
              <button type="button" class="password-toggle" data-password-toggle="confirmPassword" aria-label="Hiện mật khẩu"><i class="bi bi-eye"></i></button>
            </div>

            <button type="submit" class="btn btn-primary rounded-pill w-100 py-2.5 fw-bold shadow">
              <i class="bi bi-check-circle me-1"></i>Cập Nhật Mật Khẩu
            </button>
          </form>
        </div>
      </div>
    </div>
  </main>

  <footer class="account-footer"><strong>WEB MVC TEAM</strong><span class="ms-3">Trường Đại học Bách khoa – Đại học Đà Nẵng · Khoa Công nghệ Thông tin</span><span class="float-end">© 2026</span></footer>
  <script>
    document.querySelectorAll('[data-password-toggle]').forEach(function (button) {
      button.addEventListener('click', function () {
        const input = document.getElementById(button.dataset.passwordToggle);
        const icon = button.querySelector('i');
        input.type = input.type === 'password' ? 'text' : 'password';
        icon.className = input.type === 'password' ? 'bi bi-eye' : 'bi bi-eye-slash';
      });
    });
  </script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
