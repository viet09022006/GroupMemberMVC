<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đăng Nhập - Hệ Thống Web MVC</title>
  
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    body {
      font-family: 'Plus Jakarta Sans', sans-serif;
      min-height: 100vh;
      background: radial-gradient(circle at 10% 20%, #1e3a8a 0%, #091224 90%);
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
      color: #fff;
      position: relative;
      overflow: hidden;
    }
    .login-glass-card {
      background: rgba(255, 255, 255, 0.95);
      color: #1e293b;
      width: 100%;
      max-width: 440px;
      border-radius: 28px;
      padding: 40px 36px;
      box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5), 0 0 0 1px rgba(255, 255, 255, 0.2);
      position: relative;
      z-index: 10;
    }
    .brand-icon-lg {
      width: 60px;
      height: 60px;
      background: linear-gradient(135deg, #3b82f6, #8b5cf6);
      border-radius: 18px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 28px;
      color: #fff;
      margin: 0 auto 16px auto;
      box-shadow: 0 10px 25px rgba(59,130,246,0.5);
    }
    .form-control-custom {
      border-radius: 50px;
      padding: 12px 20px 12px 45px;
      font-size: 14px;
      border: 1px solid #e2e8f0;
      background: #f8fafc;
      transition: all 0.2s ease;
    }
    .form-control-custom:focus {
      background: #fff;
      border-color: #3b82f6;
      box-shadow: 0 0 0 4px rgba(59,130,246,0.15);
    }
    .input-icon {
      position: absolute;
      left: 18px;
      top: 50%;
      transform: translateY(-50%);
      color: #94a3b8;
      font-size: 16px;
      pointer-events: none;
    }
    .btn-login {
      background: linear-gradient(135deg, #2563eb, #3b82f6);
      color: #fff;
      font-weight: 700;
      border-radius: 50px;
      padding: 12px;
      font-size: 15px;
      box-shadow: 0 4px 15px rgba(37,99,235,0.4);
      border: none;
      transition: all 0.25s ease;
    }
    .btn-login:hover {
      background: linear-gradient(135deg, #1d4ed8, #2563eb);
      transform: translateY(-2px);
      box-shadow: 0 8px 25px rgba(37,99,235,0.5);
      color: #fff;
    }
  </style>
</head>
<body>

  <div class="login-glass-card shadow-2xl">
    <div class="text-center mb-4">
      <div class="brand-icon-lg">
        <i class="bi bi-code-slash"></i>
      </div>
      <h3 class="fw-extrabold mb-1" style="font-weight: 800;">Đăng Nhập</h3>
      <p class="text-muted small">Hệ Thống Quản Lý Thành Viên Nhóm Web MVC</p>
    </div>

    <% 
      String error = (String) request.getAttribute("errorMessage");
      String oldUsername = (String) request.getAttribute("username");
      if (error != null) { 
    %>
      <div class="alert alert-danger py-2 px-3 small rounded-3 mb-3 d-flex align-items-center gap-2">
        <i class="bi bi-exclamation-circle-fill"></i>
        <span><%= error %></span>
      </div>
    <% } %>

    <form action="LoginServlet" method="POST">
      <div class="mb-3 position-relative">
        <label class="form-label small fw-bold text-secondary mb-1">Tên đăng nhập</label>
        <div class="position-relative">
          <i class="bi bi-person input-icon"></i>
          <input type="text" name="username" class="form-control form-control-custom" placeholder="Nhập username..." required 
                 value="<%= oldUsername != null ? oldUsername : "" %>" autofocus>
        </div>
      </div>

      <div class="mb-4 position-relative">
        <label class="form-label small fw-bold text-secondary mb-1">Mật khẩu</label>
        <div class="position-relative">
          <i class="bi bi-shield-lock input-icon"></i>
          <input type="password" name="password" class="form-control form-control-custom" placeholder="Nhập mật khẩu..." required>
        </div>
      </div>

      <button type="submit" class="btn btn-login w-100 mb-3">
        <span>Đăng Nhập Ngay</span>
        <i class="bi bi-arrow-right ms-1"></i>
      </button>

      <div class="p-3 rounded-4 bg-light text-center small text-muted border">
        <i class="bi bi-shield-check text-primary me-1"></i>Hệ thống bảo mật RBAC 3 tầng. Tài khoản do Admin cấp phát.
      </div>
    </form>

    <div class="text-center mt-4">
      <a href="HomeServlet" class="text-decoration-none text-muted small fw-semibold">
        <i class="bi bi-arrow-left me-1"></i>Quay lại Trang chủ
      </a>
    </div>
  </div>

</body>
</html>
