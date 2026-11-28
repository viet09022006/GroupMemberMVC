<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.Member, model.bean.Account" %>
<%
    Member m = (Member) request.getAttribute("member");
    String success = (String) request.getAttribute("successMessage");
    String error = (String) request.getAttribute("errorMessage");
    Account currentAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member currentMember = (session != null) ? (Member) session.getAttribute("userMember") : null;

    String avt = (m != null) ? m.getAvatar() : null;
    String avtUrl = null;
    if (avt != null && !avt.trim().isEmpty() && !"default-avatar.png".equals(avt)) {
        if (avt.startsWith("http://") || avt.startsWith("https://")) {
            avtUrl = avt;
        } else {
            avtUrl = request.getContextPath() + "/" + avt;
        }
    }

    String emailPriv = (m != null) ? m.getEmailPrivacy() : "PUBLIC";
    String phonePriv = (m != null) ? m.getPhonePrivacy() : "PRIVATE";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Cập Nhật Hồ Sơ Cá Nhân - Web MVC</title>
  
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="assets/css/app-theme.css" rel="stylesheet">

  <style>
    .avatar-preview-box {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      padding: 4px;
      background: linear-gradient(135deg, #6366f1, #3b82f6, #ec4899);
      box-shadow: 0 8px 25px rgba(99,102,241,0.25);
      flex-shrink: 0;
      display: flex;
      align-items: center;
      justify-content: center;
      overflow: hidden;
    }
    .avatar-preview-box img {
      width: 100%;
      height: 100%;
      border-radius: 50%;
      object-fit: cover;
      border: 3px solid #fff;
    }
  </style>
</head>
<body>

  <%@ include file="common/sidebar.jsp" %>

  <main class="main-wrapper">
    <!-- Topbar -->
    <header class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <h3 class="fw-extrabold mb-0" style="font-weight: 800;">Hồ Sơ Cá Nhân</h3>
        <p class="text-muted small mb-0">Quản lý thông tin hồ sơ và tùy chỉnh quyền riêng tư dữ liệu của bạn</p>
      </div>

      <div class="d-flex align-items-center gap-3">
        <% if (currentAccount != null) { %>
          <div class="dropdown">
            <button class="btn btn-white bg-white rounded-pill shadow-sm border px-3 py-1.5 d-flex align-items-center gap-2 dropdown-toggle" type="button" data-bs-toggle="dropdown">
              <span class="badge <%= currentAccount.isAdmin() ? "bg-danger" : "bg-primary" %> rounded-pill px-2" style="font-size: 10px;"><%= currentAccount.getRole() %></span>
              <span class="fw-bold" style="font-size: 13.5px;"><%= currentMember != null ? currentMember.getFullName() : currentAccount.getUsername() %></span>
            </button>
            <ul class="dropdown-menu dropdown-menu-end shadow border-0 rounded-3 mt-2">
              <li><a class="dropdown-item py-2" href="ProfileServlet"><i class="bi bi-person-circle me-2 text-primary"></i>Hồ sơ cá nhân</a></li>
              <li><a class="dropdown-item py-2" href="ChangePasswordServlet"><i class="bi bi-key me-2 text-warning"></i>Đổi mật khẩu</a></li>
              <li><hr class="dropdown-divider"></li>
              <li><a class="dropdown-item py-2 text-danger" href="LogoutServlet"><i class="bi bi-box-arrow-right me-2"></i>Đăng xuất</a></li>
            </ul>
          </div>
        <% } %>
      </div>
    </header>

    <% if (success != null) { %>
      <div class="alert alert-success shadow-sm rounded-4 mb-4 d-flex align-items-center gap-2">
        <i class="bi bi-check-circle-fill fs-5"></i>
        <span><%= success %></span>
      </div>
    <% } %>

    <% if (error != null) { %>
      <div class="alert alert-danger shadow-sm rounded-4 mb-4 d-flex align-items-center gap-2">
        <i class="bi bi-exclamation-triangle-fill fs-5"></i>
        <span><%= error %></span>
      </div>
    <% } %>

    <div class="card-dashboard-3d p-4 p-md-5">
      <% if (m != null) { %>
      <form action="ProfileServlet" method="POST" enctype="multipart/form-data">
        <div class="row g-4">
          
          <!-- Khu vực Upload Ảnh Đại Diện Từ Máy Tính -->
          <div class="col-12 p-4 rounded-4 border bg-light d-flex flex-wrap align-items-center gap-4">
            <div class="avatar-preview-box shadow" id="previewContainer">
              <% if (avtUrl != null) { %>
                <img src="<%= avtUrl %>" class="w-100 h-100" style="object-fit: cover;">
              <% } else { %>
                <div class="w-100 h-100 rounded-circle bg-white d-flex align-items-center justify-content-center text-primary fs-2 fw-bold">
                  <%= m.getFullName().substring(0, 1) %>
                </div>
              <% } %>
            </div>
            <div class="flex-grow-1">
              <h6 class="fw-bold text-dark mb-1"><i class="bi bi-image text-primary me-1"></i>Ảnh Đại Diện Cá Nhân</h6>
              <p class="text-muted small mb-2">Tải ảnh đại diện từ máy tính (.jpg, .png, .jpeg). Để trống nếu muốn giữ ảnh hiện tại.</p>
              <input type="file" name="avatarFile" class="form-control rounded-pill" accept="image/*" onchange="previewAvatar(this)">
            </div>
          </div>

          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Họ và tên <span class="text-danger">*</span></label>
            <input type="text" name="fullName" class="form-control rounded-pill px-3 py-2" value="<%= m.getFullName() != null ? m.getFullName() : "" %>" required>
          </div>

          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Chức vụ trong nhóm</label>
            <div class="input-group">
              <input type="text" class="form-control rounded-pill px-3 py-2 bg-light text-muted" value="<%= m.getPosition() %>" readonly disabled>
            </div>
            <small class="text-muted" style="font-size: 11px;"><i class="bi bi-shield-lock me-1"></i>Chức vụ do Admin phân công quản lý.</small>
          </div>

          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Công việc phụ trách</label>
            <input type="text" name="jobRole" class="form-control rounded-pill px-3 py-2" value="<%= m.getJobRole() != null ? m.getJobRole() : "" %>" placeholder="Ví dụ: Backend Java, Frontend JSP...">
          </div>

          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Địa chỉ liên lạc</label>
            <input type="text" name="address" class="form-control rounded-pill px-3 py-2" value="<%= m.getAddress() != null ? m.getAddress() : "" %>" placeholder="Ví dụ: Đà Nẵng, Quảng Nam...">
          </div>

          <div class="col-12">
            <label class="form-label fw-bold small text-secondary">Giới thiệu bản thân & Định hướng kỹ thuật (Bio)</label>
            <textarea name="bio" class="form-control rounded-4 p-3" rows="3" placeholder="Chia sẻ đôi nét về kỹ năng, sở trường..."><%= m.getBio() != null ? m.getBio() : "" %></textarea>
          </div>

          <!-- 3 Mức hiển thị cho Email -->
          <div class="col-md-6 p-3 rounded-4 bg-light border">
            <label class="form-label fw-bold small text-primary"><i class="bi bi-envelope-fill me-1"></i>Địa chỉ Email</label>
            <input type="email" name="email" class="form-control rounded-pill px-3 py-2 mb-2" value="<%= m.getEmail() != null ? m.getEmail() : "" %>" placeholder="name@example.com">
            
            <label class="form-label small text-secondary fw-semibold mb-1">Chế độ hiển thị Email:</label>
            <select name="emailPrivacy" class="form-select rounded-pill px-3 py-1.5" style="font-size: 13px;">
              <option value="PUBLIC" <%= "PUBLIC".equalsIgnoreCase(emailPriv) ? "selected" : "" %>>🌐 Công khai (Ai cũng xem được)</option>
              <option value="MEMBERS" <%= "MEMBERS".equalsIgnoreCase(emailPriv) ? "selected" : "" %>>👥 Thành viên nhóm (Phải đăng nhập)</option>
              <option value="PRIVATE" <%= "PRIVATE".equalsIgnoreCase(emailPriv) ? "selected" : "" %>>🔒 Riêng tư (Chỉ mình tôi & Admin)</option>
            </select>
          </div>

          <!-- 3 Mức hiển thị cho SĐT -->
          <div class="col-md-6 p-3 rounded-4 bg-light border">
            <label class="form-label fw-bold small text-primary"><i class="bi bi-telephone-fill me-1"></i>Số điện thoại</label>
            <input type="text" name="phone" class="form-control rounded-pill px-3 py-2 mb-2" value="<%= m.getPhone() != null ? m.getPhone() : "" %>" placeholder="0905...">
            
            <label class="form-label small text-secondary fw-semibold mb-1">Chế độ hiển thị Số điện thoại:</label>
            <select name="phonePrivacy" class="form-select rounded-pill px-3 py-1.5" style="font-size: 13px;">
              <option value="PUBLIC" <%= "PUBLIC".equalsIgnoreCase(phonePriv) ? "selected" : "" %>>🌐 Công khai (Ai cũng xem được)</option>
              <option value="MEMBERS" <%= "MEMBERS".equalsIgnoreCase(phonePriv) ? "selected" : "" %>>👥 Thành viên nhóm (Phải đăng nhập)</option>
              <option value="PRIVATE" <%= "PRIVATE".equalsIgnoreCase(phonePriv) ? "selected" : "" %>>🔒 Riêng tư (Chỉ mình tôi & Admin)</option>
            </select>
          </div>

          <div class="col-12 pt-3 border-top d-flex justify-content-between align-items-center">
            <a href="MemberDetailServlet?id=<%= m.getMemberId() %>" class="btn btn-outline-secondary rounded-pill px-4">
              <i class="bi bi-eye me-1"></i>Xem trước hồ sơ
            </a>
            <button type="submit" class="btn btn-primary rounded-pill px-5 py-2 fw-bold shadow">
              <i class="bi bi-save me-1"></i>Lưu Thay Đổi
            </button>
          </div>

        </div>
      </form>
      <% } %>
    </div>
  </main>

  <script>
    function previewAvatar(input) {
      if (input.files && input.files[0]) {
        var reader = new FileReader();
        reader.onload = function(e) {
          var container = document.getElementById('previewContainer');
          container.innerHTML = '<img src="' + e.target.result + '" class="w-100 h-100" style="object-fit: cover; border-radius: 50%; border: 3px solid #fff;">';
        };
        reader.readAsDataURL(input.files[0]);
      }
    }
  </script>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
