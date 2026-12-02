<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.Member, model.bean.Account" %>
<%
    Member m = (Member) request.getAttribute("member");
    boolean isEdit = (m != null && m.getMemberId() > 0);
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
  <title><%= isEdit ? "Chỉnh Sửa Thành Viên" : "Thêm Thành Viên Mới" %> - Web MVC</title>
  <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/assets/images/favicon.svg">
  
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="<%= request.getContextPath() %>/assets/css/app-theme.css?v=20261201-21" rel="stylesheet">

  <style>
    .avatar-preview-box {
      width: 90px;
      height: 90px;
      border-radius: 50%;
      padding: 3px;
      background: linear-gradient(135deg, #65B9EB, #168ACB, #075A91);
      box-shadow: 0 8px 20px rgba(7,90,145,0.16);
      flex-shrink: 0;
      display: flex;
      align-items: center;
      justify-content: center;
      overflow: hidden;
    }
  </style>
</head>
<body class="admin-form-page">

  <%@ include file="common/sidebar.jsp" %>

  <main class="main-wrapper">
    <%@ include file="common/admin-topbar.jsp" %>
    <header class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <div class="page-eyebrow">ADMIN / HỒ SƠ THÀNH VIÊN</div>
        <h3 class="fw-extrabold mb-0" style="font-weight: 800;">
          <%= isEdit ? "Chỉnh Sửa Hồ Sơ Thành Viên (Admin)" : "Thêm Hồ Sơ Thành Viên Mới" %>
        </h3>
        <p class="text-muted small mb-0">Quản trị viên có toàn quyền thiết lập thông tin và chức vụ trong nhóm</p>
      </div>

      <a href="AdminMemberServlet" class="btn btn-outline-secondary rounded-pill px-4" style="font-size: 13.5px;">
        <i class="bi bi-arrow-left me-1"></i>Danh sách thành viên
      </a>
    </header>

    <% if (error != null) { %>
      <div class="alert alert-danger shadow-sm rounded-4 mb-4 d-flex align-items-center gap-2">
        <i class="bi bi-exclamation-triangle-fill fs-5"></i>
        <span><%= error %></span>
      </div>
    <% } %>

    <div class="card-dashboard-3d p-4 p-md-5">
      <form action="AdminMemberServlet" method="POST" enctype="multipart/form-data">
        <input type="hidden" name="action" value="<%= isEdit ? "update" : "insert" %>">
        <% if (isEdit) { %>
          <input type="hidden" name="memberId" value="<%= m.getMemberId() %>">
        <% } %>

        <div class="row g-4">
          <div class="col-12"><div class="settings-section-title"><i class="bi bi-person-vcard"></i>Thông tin cá nhân và chuyên môn</div></div>
          <!-- Upload ảnh đại diện -->
          <div class="col-12 p-4 rounded-4 border bg-light d-flex flex-wrap align-items-center gap-4">
            <div class="avatar-preview-box shadow" id="previewContainer">
              <% if (avtUrl != null) { %>
                <img src="<%= avtUrl %>" class="w-100 h-100 rounded-circle" style="object-fit: cover;">
              <% } else { %>
                <div class="w-100 h-100 rounded-circle bg-white d-flex align-items-center justify-content-center text-primary fs-2 fw-bold">
                  <%= isEdit ? m.getFullName().substring(0, 1) : "?" %>
                </div>
              <% } %>
            </div>
            <div class="flex-grow-1">
              <h6 class="fw-bold text-dark mb-1"><i class="bi bi-image text-primary me-1"></i>Ảnh Đại Diện Thành Viên</h6>
              <p class="text-muted small mb-2">Tải ảnh từ máy tính (.jpg, .png, .jpeg). <%= isEdit ? "Để trống nếu muốn giữ ảnh hiện tại." : "Để trống nếu dùng ảnh mặc định." %></p>
              <input type="file" name="avatarFile" class="form-control rounded-pill" accept="image/*" onchange="previewAvatar(this)">
            </div>
          </div>

          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Họ và tên <span class="text-danger">*</span></label>
            <input type="text" name="fullName" class="form-control rounded-pill px-3 py-2" value="<%= (m != null && m.getFullName() != null) ? m.getFullName() : "" %>" required>
          </div>

          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Chức vụ trong nhóm (Position) <span class="text-danger">*</span></label>
            <input type="text" name="position" class="form-control rounded-pill px-3 py-2" value="<%= (m != null && m.getPosition() != null) ? m.getPosition() : "Thành viên" %>" required placeholder="Ví dụ: Trưởng nhóm, Phó nhóm, Thành viên...">
          </div>

          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Công việc phụ trách (Job Role) <span class="text-danger">*</span></label>
            <input type="text" name="jobRole" class="form-control rounded-pill px-3 py-2" value="<%= (m != null && m.getJobRole() != null) ? m.getJobRole() : "" %>" required placeholder="Ví dụ: Kiến trúc Backend, Thiết kế CSDL...">
          </div>

          <div class="col-md-6">
            <label class="form-label fw-bold small text-secondary">Địa chỉ liên lạc</label>
            <input type="text" name="address" class="form-control rounded-pill px-3 py-2" value="<%= (m != null && m.getAddress() != null) ? m.getAddress() : "" %>" placeholder="Ví dụ: Đà Nẵng, Quảng Nam...">
          </div>

          <div class="col-12">
            <label class="form-label fw-bold small text-secondary">Giới thiệu & Kỹ năng (Bio)</label>
            <textarea name="bio" class="form-control rounded-4 p-3" rows="3"><%= (m != null && m.getBio() != null) ? m.getBio() : "" %></textarea>
          </div>

          <div class="col-12"><div class="settings-section-title mb-0"><i class="bi bi-shield-lock"></i>Thông tin liên hệ và quyền riêng tư</div></div>
          <!-- 3 Mức hiển thị cho Email -->
          <div class="col-md-6 p-3 rounded-4 bg-light border">
            <label class="form-label fw-bold small text-primary"><i class="bi bi-envelope-fill me-1"></i>Địa chỉ Email</label>
            <input type="email" name="email" class="form-control rounded-pill px-3 py-2 mb-2" value="<%= (m != null && m.getEmail() != null) ? m.getEmail() : "" %>">
            
            <label class="form-label small text-secondary fw-semibold mb-1">Chế độ hiển thị Email:</label>
            <select name="emailPrivacy" class="form-select rounded-pill px-3 py-1.5" style="font-size: 13px;">
              <option value="PUBLIC" <%= "PUBLIC".equalsIgnoreCase(emailPriv) ? "selected" : "" %>>Công khai (Ai cũng xem được)</option>
              <option value="MEMBERS" <%= "MEMBERS".equalsIgnoreCase(emailPriv) ? "selected" : "" %>>Thành viên nhóm (Phải đăng nhập)</option>
              <option value="PRIVATE" <%= "PRIVATE".equalsIgnoreCase(emailPriv) ? "selected" : "" %>>Riêng tư (Chỉ mình tôi & Admin)</option>
            </select>
          </div>

          <!-- 3 Mức hiển thị cho SĐT -->
          <div class="col-md-6 p-3 rounded-4 bg-light border">
            <label class="form-label fw-bold small text-primary"><i class="bi bi-telephone-fill me-1"></i>Số điện thoại</label>
            <input type="text" name="phone" class="form-control rounded-pill px-3 py-2 mb-2" value="<%= (m != null && m.getPhone() != null) ? m.getPhone() : "" %>">
            
            <label class="form-label small text-secondary fw-semibold mb-1">Chế độ hiển thị Số điện thoại:</label>
            <select name="phonePrivacy" class="form-select rounded-pill px-3 py-1.5" style="font-size: 13px;">
              <option value="PUBLIC" <%= "PUBLIC".equalsIgnoreCase(phonePriv) ? "selected" : "" %>>Công khai (Ai cũng xem được)</option>
              <option value="MEMBERS" <%= "MEMBERS".equalsIgnoreCase(phonePriv) ? "selected" : "" %>>Thành viên nhóm (Phải đăng nhập)</option>
              <option value="PRIVATE" <%= "PRIVATE".equalsIgnoreCase(phonePriv) ? "selected" : "" %>>Riêng tư (Chỉ mình tôi & Admin)</option>
            </select>
          </div>

          <div class="col-12 pt-3 border-top d-flex justify-content-between align-items-center">
            <a href="AdminMemberServlet" class="btn btn-outline-secondary rounded-pill px-4">Hủy bỏ</a>
            <button type="submit" class="btn btn-primary rounded-pill px-5 py-2.5 fw-bold shadow">
              <i class="bi bi-save me-1"></i><%= isEdit ? "Lưu Cập Nhật" : "Tạo Thành Viên Mới" %>
            </button>
          </div>

        </div>
      </form>
    </div>
  </main>

  <script>
    function previewAvatar(input) {
      if (input.files && input.files[0]) {
        var reader = new FileReader();
        reader.onload = function(e) {
          var container = document.getElementById('previewContainer');
          container.innerHTML = '<img src="' + e.target.result + '" class="w-100 h-100 rounded-circle" style="object-fit: cover;">';
        };
        reader.readAsDataURL(input.files[0]);
      }
    }
  </script>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
