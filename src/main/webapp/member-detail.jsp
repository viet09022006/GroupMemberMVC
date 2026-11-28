<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.Member, model.bean.Account" %>
<%
    Member m = (Member) request.getAttribute("member");
    String error = (String) request.getAttribute("errorMessage");
    Account currentAcc = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    boolean isOwner = (currentAcc != null && m != null && currentAcc.getMemberId() == m.getMemberId());
    boolean isAdminUser = (currentAcc != null && currentAcc.isAdmin());

    String avt = (m != null) ? m.getAvatar() : null;
    String avtUrl = null;
    if (avt != null && !avt.trim().isEmpty() && !"default-avatar.png".equals(avt)) {
        if (avt.startsWith("http://") || avt.startsWith("https://")) {
            avtUrl = avt;
        } else {
            avtUrl = request.getContextPath() + "/" + avt;
        }
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Chi Tiết Hồ Sơ - <%= m != null ? m.getFullName() : "Thành Viên" %></title>
  
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    body {
      font-family: 'Plus Jakarta Sans', sans-serif;
      background-color: #f0f4f9;
      color: #1e293b;
      min-height: 100vh;
    }
    .profile-card-3d {
      background: #fff;
      border-radius: 28px;
      overflow: hidden;
      border: 1px solid #e2e8f0;
      box-shadow: 0 20px 45px rgba(0,0,0,0.06);
    }
    .profile-header-banner {
      background: linear-gradient(135deg, #1e3a8a 0%, #2563eb 50%, #60a5fa 100%);
      padding: 50px 30px;
      text-align: center;
      color: #fff;
      position: relative;
    }
    .avatar-wrapper-lg {
      width: 140px;
      height: 140px;
      border-radius: 50%;
      margin: 0 auto 16px auto;
      padding: 5px;
      background: linear-gradient(135deg, #ec4899, #8b5cf6, #3b82f6);
      box-shadow: 0 10px 30px rgba(0,0,0,0.25);
    }
    .avatar-img-lg {
      width: 100%;
      height: 100%;
      border-radius: 50%;
      object-fit: cover;
      border: 4px solid #fff;
      background: #fff;
    }
    .info-card-box {
      background: #f8fafc;
      border-radius: 18px;
      padding: 20px 24px;
      border: 1px solid #edf2f7;
      margin-bottom: 20px;
    }
  </style>
</head>
<body class="py-5">

<div class="container">
  <div class="row justify-content-center">
    <div class="col-lg-8">
      
      <!-- Nút quay lại trang chủ -->
      <div class="d-flex justify-content-between align-items-center mb-4">
        <a href="HomeServlet" class="btn btn-white bg-white rounded-pill px-4 shadow-sm border fw-semibold text-secondary">
          <i class="bi bi-arrow-left me-1"></i>Quay lại trang chủ
        </a>
        <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill px-3 py-2 fw-bold">
          <i class="bi bi-shield-check me-1"></i>Mô hình MVC
        </span>
      </div>

      <% if (error != null) { %>
        <div class="alert alert-danger shadow-sm rounded-4 mb-4">
          <i class="bi bi-exclamation-triangle-fill me-2"></i><%= error %>
        </div>
      <% } else if (m != null) { %>
        <div class="profile-card-3d">
          
          <!-- Banner đỉnh đầu profile -->
          <div class="profile-header-banner">
            <div class="avatar-wrapper-lg">
              <% if (avtUrl != null) { %>
                <img src="<%= avtUrl %>" alt="<%= m.getFullName() %>" class="avatar-img-lg" onerror="this.onerror=null; this.parentElement.innerHTML='<div class=\'avatar-img-lg d-flex align-items-center justify-content-center bg-light text-primary fs-1 fw-bold\'>' + '<%= m.getFullName().substring(0, 1) %>' + '</div>';">
              <% } else { %>
                <div class="avatar-img-lg d-flex align-items-center justify-content-center bg-light text-primary fs-1 fw-bold">
                  <%= m.getFullName().substring(0, 1) %>
                </div>
              <% } %>
            </div>

            <h2 class="fw-extrabold text-white mb-2" style="font-weight: 800;"><%= m.getFullName() %></h2>
            <span class="badge bg-white text-primary px-3 py-1.5 rounded-pill fw-bold shadow-sm" style="font-size: 13px;">
              <i class="bi bi-stars me-1 text-warning"></i><%= m.getPosition() %>
            </span>
          </div>

          <!-- Thân hồ sơ -->
          <div class="p-4 p-md-5">
            
            <!-- Chuyên môn & Kỹ năng -->
            <div class="info-card-box">
              <h5 class="fw-bold text-primary mb-3">
                <i class="bi bi-briefcase-fill me-2"></i>Công Việc & Chuyên Môn
              </h5>
              <div class="row g-3">
                <div class="col-sm-4 text-muted small fw-semibold">Công việc đảm nhận:</div>
                <div class="col-sm-8 fw-bold text-dark"><%= m.getJobRole() %></div>
                <div class="col-sm-4 text-muted small fw-semibold">Giới thiệu bản thân:</div>
                <div class="col-sm-8 text-secondary">
                  <%= (m.getBio() != null && !m.getBio().isEmpty()) ? m.getBio() : "Thành viên tích cực tham gia phát triển dự án nhóm Web MVC." %>
                </div>
              </div>
            </div>

            <!-- Thông tin liên lạc -->
            <div class="info-card-box">
              <h5 class="fw-bold text-primary mb-3">
                <i class="bi bi-geo-alt-fill me-2"></i>Thông Tin Liên Lạc & Quyền Riêng Tư
              </h5>
              <div class="row g-3">
                <div class="col-sm-4 text-muted small fw-semibold">Địa chỉ liên hệ:</div>
                <div class="col-sm-8 fw-bold text-dark"><%= (m.getAddress() != null && !m.getAddress().isEmpty()) ? m.getAddress() : "Đà Nẵng" %></div>

                <div class="col-sm-4 text-muted small fw-semibold">Email:</div>
                <div class="col-sm-8">
                  <% if ("[Riêng tư]".equals(m.getEmail())) { %>
                    <span class="badge bg-secondary-subtle text-secondary"><i class="bi bi-lock-fill me-1"></i>Riêng tư (Chỉ hiển thị cho chính chủ và Quản trị viên)</span>
                  <% } else if ("[Chỉ thành viên nhóm]".equals(m.getEmail())) { %>
                    <span class="badge bg-info-subtle text-info"><i class="bi bi-people-fill me-1"></i>Nội bộ nhóm (Vui lòng đăng nhập để xem)</span>
                  <% } else if (m.getEmail() != null && !m.getEmail().isEmpty()) { %>
                    <a href="mailto:<%= m.getEmail() %>" class="text-decoration-none fw-bold text-primary"><%= m.getEmail() %></a>
                    <% if ("PUBLIC".equalsIgnoreCase(m.getEmailPrivacy())) { %>
                      <span class="badge bg-success-subtle text-success ms-2">Công khai</span>
                    <% } else if ("MEMBERS".equalsIgnoreCase(m.getEmailPrivacy())) { %>
                      <span class="badge bg-info-subtle text-info ms-2">Nội bộ</span>
                    <% } %>
                  <% } else { %>
                    <span class="text-muted">Chưa cập nhật</span>
                  <% } %>
                </div>

                <div class="col-sm-4 text-muted small fw-semibold">Số điện thoại:</div>
                <div class="col-sm-8">
                  <% if ("[Riêng tư]".equals(m.getPhone())) { %>
                    <span class="badge bg-secondary-subtle text-secondary"><i class="bi bi-lock-fill me-1"></i>Riêng tư (Chỉ hiển thị cho chính chủ và Quản trị viên)</span>
                  <% } else if ("[Chỉ thành viên nhóm]".equals(m.getPhone())) { %>
                    <span class="badge bg-info-subtle text-info"><i class="bi bi-people-fill me-1"></i>Nội bộ nhóm (Vui lòng đăng nhập để xem)</span>
                  <% } else if (m.getPhone() != null && !m.getPhone().isEmpty()) { %>
                    <span class="fw-bold text-dark"><%= m.getPhone() %></span>
                    <% if ("PUBLIC".equalsIgnoreCase(m.getPhonePrivacy())) { %>
                      <span class="badge bg-success-subtle text-success ms-2">Công khai</span>
                    <% } else if ("MEMBERS".equalsIgnoreCase(m.getPhonePrivacy())) { %>
                      <span class="badge bg-info-subtle text-info ms-2">Nội bộ</span>
                    <% } %>
                  <% } else { %>
                    <span class="text-muted">Chưa cập nhật</span>
                  <% } %>
                </div>
              </div>
            </div>

            <!-- Nút chỉnh sửa nếu là chính chủ hoặc Admin -->
            <div class="d-flex justify-content-between align-items-center pt-3 border-top">
              <a href="HomeServlet" class="btn btn-outline-secondary rounded-pill px-4">
                <i class="bi bi-arrow-left me-1"></i>Trang chủ
              </a>
              <div>
                <% if (isOwner) { %>
                  <a href="ProfileServlet" class="btn btn-warning rounded-pill px-4 fw-bold shadow-sm me-2">
                    <i class="bi bi-pencil-square me-1"></i>Cập nhật hồ sơ của tôi
                  </a>
                <% } %>
                <% if (isAdminUser) { %>
                  <a href="AdminMemberServlet?action=edit&id=<%= m.getMemberId() %>" class="btn btn-danger rounded-pill px-4 fw-bold shadow-sm">
                    <i class="bi bi-gear-fill me-1"></i>Chỉnh sửa (Admin)
                  </a>
                <% } %>
              </div>
            </div>

          </div>
        </div>
      <% } %>

    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
