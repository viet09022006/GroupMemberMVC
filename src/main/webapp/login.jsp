<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  String error = (String) request.getAttribute("errorMessage");
  String oldUsername = (String) request.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đăng nhập · WEB MVC TEAM</title>
  <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/assets/images/favicon.svg">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="<%= request.getContextPath() %>/assets/css/app-theme.css?v=20261201-21" rel="stylesheet">
  <style>
    body.login-page { min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 32px; background: radial-gradient(ellipse at 12% 10%, #E2F2FB 0%, transparent 38%), linear-gradient(145deg, #F7FAFD, #EAF2F7); }
    .login-shell { width: min(1120px, 100%); min-height: 650px; display: grid; grid-template-columns: 1.04fr .96fr; overflow: hidden; margin: auto; background: var(--surface); border: 1px solid rgba(255,255,255,.85); border-radius: 20px; box-shadow: 0 28px 80px rgba(7,59,92,.18); }
    .login-visual { position: relative; display: flex; align-items: flex-end; min-height: 650px; padding: 52px; color: #fff; background: linear-gradient(135deg, #063B70 0%, #075A91 54%, #168ACB 100%); }
    .login-visual::after { content: ''; position: absolute; inset: 0; background: linear-gradient(180deg, rgba(7,59,92,.02) 10%, rgba(5,39,65,.76) 100%); pointer-events: none; }
    .login-visual-content { position: relative; z-index: 1; max-width: 470px; }
    .login-brand { display: flex; align-items: center; margin-bottom: 36px; }
    .login-brand img { display: block; width: 176px; height: 176px; max-width: 90%; background: transparent; border-radius: 7px; box-shadow: 0 8px 26px rgba(2,28,49,.16); object-fit: contain; }
    .login-visual h1 { font-size: clamp(34px, 4vw, 54px); line-height: 1.08; letter-spacing: -.045em; }
    .login-visual p { color: rgba(255,255,255,.84); max-width: 400px; }
    .login-panel { display: flex; align-items: center; padding: 56px clamp(30px, 5vw, 72px); background: linear-gradient(160deg, #fff, #FBFDFF); }
    .login-form-wrap { width: 100%; max-width: 390px; margin: 0 auto; }
    .login-form-wrap h2 { color: var(--navy); letter-spacing: -.045em; font-size: 34px; }
    .login-form-wrap .form-control { min-height: 48px; padding-left: 43px; border-color: #D7E2EB; border-radius: 9px; background-color: #FBFDFF; }
    .login-form-wrap .form-control:focus { border-color: #168ACB; background-color: #fff; box-shadow: 0 0 0 4px rgba(22,138,203,.13); }
    .login-input-icon { position: absolute; top: 50%; left: 15px; z-index: 2; color: var(--muted); transform: translateY(-50%); }
    .password-toggle { position: absolute; top: 50%; right: 11px; z-index: 2; padding: 5px 8px; color: var(--muted); background: transparent; border: 0; transform: translateY(-50%); }
    .login-form-wrap .password-control { padding-right: 44px; }
    .login-submit { min-height: 48px; color: #fff; background: linear-gradient(110deg, #0879B7, #075A91); border: 0; border-radius: 9px; box-shadow: 0 8px 18px rgba(7,90,145,.2); font-weight: 700; }
    .login-submit:hover { color: #fff; background: linear-gradient(110deg, #075A91, #073B5C); transform: translateY(-1px); }
    @media (max-width: 800px) { body.login-page { display: block; padding: 0; } .login-shell { min-height: 100vh; grid-template-columns: 1fr; border: 0; border-radius: 0; } .login-visual { min-height: 360px; padding: 34px 28px; } .login-visual h1 { font-size: 36px; } .login-brand { margin-bottom: 36px; } .login-brand img { width: 154px; height: 154px; max-width: 88%; } .login-panel { padding: 42px 24px; } }
  </style>
</head>
<body class="login-page">
  <script>
    (function () {
      try { document.body.classList.toggle('theme-dark', localStorage.getItem('webMvcTheme') === 'dark'); } catch (error) {}
    }());
  </script>
  <main class="login-shell">
    <section class="login-visual" aria-label="Giới thiệu WEB MVC TEAM">
      <button class="login-theme-toggle" type="button" aria-label="Đổi giao diện sáng tối" title="Đổi giao diện"><i class="bi bi-moon"></i></button>
      <div class="login-visual-content">
        <div class="login-brand">
          <img class="theme-logo-dark" src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-dark.png?v=20261201-5" alt="WEB MVC TEAM · DUT">
        </div>
        <div class="page-eyebrow text-white">TEAM PROFILE</div>
        <h1 class="fw-bold mb-3">Chào mừng trở lại.</h1>
        <p class="mb-0">Đăng nhập để quản lý hồ sơ thành viên và tiếp tục xây dựng hệ thống Web MVC cùng đội ngũ.</p>
      </div>
    </section>

    <section class="login-panel">
      <div class="login-form-wrap">
        <div class="mb-4">
          <div class="page-eyebrow">SECURE ACCESS</div>
          <h2 class="fw-bold mb-2">Đăng nhập</h2>
          <p class="text-secondary mb-0">Sử dụng tài khoản được Admin cấp để truy cập hệ thống.</p>
        </div>

        <% if (error != null) { %>
          <div class="alert alert-danger py-2 px-3 small d-flex align-items-center gap-2 mb-4" role="alert">
            <i class="bi bi-exclamation-circle-fill"></i><span><%= error %></span>
          </div>
        <% } %>

        <form action="LoginServlet" method="POST">
          <div class="mb-3">
            <label class="form-label fw-semibold" for="username">Tên đăng nhập</label>
            <div class="position-relative">
              <i class="bi bi-person login-input-icon"></i>
              <input id="username" type="text" name="username" class="form-control" placeholder="Nhập username" required autofocus value="<%= oldUsername != null ? oldUsername : "" %>">
            </div>
          </div>
          <div class="mb-4">
            <label class="form-label fw-semibold" for="password">Mật khẩu</label>
            <div class="position-relative">
              <i class="bi bi-lock login-input-icon"></i>
              <input id="password" type="password" name="password" class="form-control password-control" placeholder="Nhập mật khẩu" required>
              <button class="password-toggle" type="button" aria-label="Hiện mật khẩu" data-password-toggle="password"><i class="bi bi-eye"></i></button>
            </div>
          </div>
          <button type="submit" class="btn login-submit w-100">Đăng nhập <i class="bi bi-arrow-right ms-1"></i></button>
        </form>

        <div class="d-flex align-items-center gap-2 mt-4 p-3 bg-light border rounded-2 small text-secondary">
          <i class="bi bi-shield-check text-primary"></i><span>Quyền truy cập được kiểm soát theo vai trò.</span>
        </div>
        <div class="text-center mt-4"><a href="HomeServlet" class="text-secondary text-decoration-none small"><i class="bi bi-arrow-left me-1"></i>Quay lại trang chủ</a></div>
      </div>
    </section>
  </main>
  <script>
    (function () {
      const toggle = document.querySelector('.login-theme-toggle');
      const sync = function () {
        const dark = document.body.classList.contains('theme-dark');
        toggle.innerHTML = dark ? '<i class="bi bi-sun"></i>' : '<i class="bi bi-moon"></i>';
        toggle.setAttribute('aria-pressed', dark ? 'true' : 'false');
      };
      sync();
      toggle.addEventListener('click', function () {
        const dark = document.body.classList.toggle('theme-dark');
        try { localStorage.setItem('webMvcTheme', dark ? 'dark' : 'light'); } catch (error) {}
        sync();
      });
    }());
    document.querySelectorAll('[data-password-toggle]').forEach(function (button) {
      button.addEventListener('click', function () {
        const input = document.getElementById(button.dataset.passwordToggle);
        const icon = button.querySelector('i');
        input.type = input.type === 'password' ? 'text' : 'password';
        icon.className = input.type === 'password' ? 'bi bi-eye' : 'bi bi-eye-slash';
        button.setAttribute('aria-label', input.type === 'password' ? 'Hiện mật khẩu' : 'Ẩn mật khẩu');
      });
    });
  </script>
</body>
</html>
