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
        avtUrl = (avt.startsWith("http://") || avt.startsWith("https://")) ? avt : request.getContextPath() + "/" + avt;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Hồ sơ thành viên · <%= m != null ? m.getFullName() : "WEB MVC TEAM" %></title>
  <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/assets/images/favicon.svg">
  <link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="<%= request.getContextPath() %>/assets/css/app-theme.css?v=20261201-21" rel="stylesheet">
  <style>
    body.detail-page { background: linear-gradient(180deg, #F6FBFE 0%, #EAF6FC 100%); }
    .detail-shell { width: min(1490px, calc(100% - 128px)); margin: 28px auto 56px; }
    .detail-card { display: grid; grid-template-columns: 330px 1fr; overflow: hidden; background: #fff; border: 1px solid var(--border); border-radius: 14px; box-shadow: 0 16px 36px rgba(7,59,92,.09); }
    .detail-aside { padding: 38px 28px; color: #fff; background: linear-gradient(160deg, var(--navy), var(--primary)); }
    .detail-avatar { width: 190px; height: 235px; margin: 0 auto 24px; overflow: hidden; border: 5px solid rgba(255,255,255,.82); border-radius: 12px; background: var(--light-blue); box-shadow: 0 12px 28px rgba(0,0,0,.2); }
    .detail-avatar img, .detail-avatar > div { width: 100%; height: 100%; object-fit: cover; }
    .detail-aside h1 { font-size: 27px; line-height: 1.2; letter-spacing: -.04em; }
    .detail-role { display: inline-flex; padding: 6px 11px; color: var(--navy); background: #fff; border-radius: 999px; font-size: 12px; font-weight: 800; }
    .detail-contact { margin-top: 28px; padding-top: 20px; border-top: 1px solid rgba(255,255,255,.2); }
    .detail-contact-row { display: flex; gap: 9px; align-items: flex-start; margin-bottom: 12px; color: rgba(255,255,255,.86); font-size: 13px; word-break: break-word; }
    .detail-contact-row i { color: var(--sky); margin-top: 3px; }
    .detail-body { padding: 38px 42px; }
    .detail-body h2 { color: var(--navy); font-size: 24px; letter-spacing: -.03em; }
    .detail-info { padding: 20px; margin-bottom: 18px; background: #F7FBFD; border: 1px solid var(--border); border-radius: 9px; }
    .detail-info h3 { display: flex; align-items: center; gap: 8px; color: var(--primary); font-size: 15px; }
    .detail-label { color: var(--muted); font-size: 12px; font-weight: 700; }
    .detail-value { color: var(--text); font-weight: 600; }
    @media (max-width: 800px) { .detail-card { grid-template-columns: 1fr; } .detail-aside { padding: 32px 22px; text-align: center; } .detail-contact-row { justify-content: center; text-align: left; } .detail-body { padding: 28px 20px; } }
  </style>
</head>
<body class="detail-page">
  <%@ include file="common/navbar.jsp" %>
  <section class="detail-hero"><div class="detail-hero-content"><span>THÀNH VIÊN</span><h1>Chi tiết thành viên</h1></div></section>
  <main class="detail-shell">
    <div class="detail-breadcrumb"><a href="HomeServlet">Trang chủ</a><span class="mx-2">/</span><span>Thành viên</span><span class="mx-2">/</span><strong><%= m != null ? m.getFullName() : "Chi tiết" %></strong></div>
    <% if (error != null) { %>
      <div class="alert alert-danger mb-4"><i class="bi bi-exclamation-triangle-fill me-2"></i><%= error %></div>
    <% } else if (m != null) { %>
      <article class="detail-card">
        <aside class="detail-aside">
          <div class="detail-avatar">
            <% if (avtUrl != null) { %>
              <img src="<%= avtUrl %>" alt="<%= m.getFullName() %>">
            <% } else { %>
              <div class="d-flex align-items-center justify-content-center text-primary fs-1 fw-bold"><%= m.getFullName().substring(0, 1) %></div>
            <% } %>
          </div>
          <div class="page-eyebrow text-white-50">MEMBER PROFILE</div>
          <h1 class="fw-bold mb-3"><%= m.getFullName() %></h1>
          <span class="detail-role"><i class="bi bi-person-badge me-1"></i><%= m.getPosition() %></span>
          <div class="detail-contact">
            <% if (m.getAddress() != null && !m.getAddress().isEmpty()) { %><div class="detail-contact-row"><i class="bi bi-geo-alt-fill"></i><span><%= m.getAddress() %></span></div><% } %>
            <% if ("[Riêng tư]".equals(m.getEmail()) || "[Chỉ thành viên nhóm]".equals(m.getEmail())) { %><div class="detail-contact-row"><i class="bi bi-envelope-lock"></i><span>Thông tin email được giới hạn quyền xem.</span></div><% } else if (m.getEmail() != null && !m.getEmail().isEmpty()) { %><div class="detail-contact-row"><i class="bi bi-envelope-fill"></i><a class="text-white text-decoration-none" href="mailto:<%= m.getEmail() %>"><%= m.getEmail() %></a></div><% } %>
            <% if ("[Riêng tư]".equals(m.getPhone()) || "[Chỉ thành viên nhóm]".equals(m.getPhone())) { %><div class="detail-contact-row"><i class="bi bi-telephone-lock"></i><span>Thông tin điện thoại được giới hạn quyền xem.</span></div><% } else if (m.getPhone() != null && !m.getPhone().isEmpty()) { %><div class="detail-contact-row"><i class="bi bi-telephone-fill"></i><span><%= m.getPhone() %></span></div><% } %>
          </div>
        </aside>
        <section class="detail-body">
          <div class="d-flex justify-content-between align-items-start gap-3 mb-4"><div><div class="page-eyebrow">WEB MVC TEAM</div><h2 class="fw-bold mb-1">Hồ sơ chuyên môn</h2><p class="text-secondary mb-0">Thông tin được hiển thị theo quyền riêng tư của thành viên.</p></div><a href="HomeServlet#member-section" class="btn btn-outline-primary btn-sm"><i class="bi bi-arrow-left me-1"></i>Danh sách</a></div>
          <div class="detail-info"><h3><i class="bi bi-briefcase-fill"></i>Công việc phụ trách</h3><p class="detail-value mb-0"><%= m.getJobRole() != null && !m.getJobRole().isEmpty() ? m.getJobRole() : "Chưa cập nhật" %></p></div>
          <div class="detail-info"><h3><i class="bi bi-person-lines-fill"></i>Giới thiệu bản thân</h3><p class="mb-0 text-secondary"><%= m.getBio() != null && !m.getBio().isEmpty() ? m.getBio() : "Thành viên tích cực tham gia phát triển dự án nhóm Web MVC." %></p></div>
          <div class="detail-info"><h3><i class="bi bi-shield-check"></i>Quyền riêng tư</h3><div class="row g-3"><div class="col-sm-6"><div class="detail-label">Email</div><div class="detail-value"><%= "PUBLIC".equalsIgnoreCase(m.getEmailPrivacy()) ? "Công khai" : ("MEMBERS".equalsIgnoreCase(m.getEmailPrivacy()) ? "Thành viên nhóm" : "Riêng tư") %></div></div><div class="col-sm-6"><div class="detail-label">Số điện thoại</div><div class="detail-value"><%= "PUBLIC".equalsIgnoreCase(m.getPhonePrivacy()) ? "Công khai" : ("MEMBERS".equalsIgnoreCase(m.getPhonePrivacy()) ? "Thành viên nhóm" : "Riêng tư") %></div></div></div></div>
          <div class="d-flex flex-wrap gap-2 pt-2 border-top"><a href="HomeServlet" class="btn btn-outline-secondary"><i class="bi bi-arrow-left me-1"></i>Trang chủ</a><% if (isOwner) { %><a href="ProfileServlet" class="btn btn-warning"><i class="bi bi-pencil-square me-1"></i>Cập nhật hồ sơ</a><% } %><% if (isAdminUser) { %><a href="AdminMemberServlet?action=edit&id=<%= m.getMemberId() %>" class="btn btn-danger"><i class="bi bi-gear me-1"></i>Chỉnh sửa (Admin)</a><% } %></div>
        </section>
      </article>
    <% } %>
  </main>
  <footer class="site-footer text-light"><div class="detail-shell mb-0"><strong>WEB MVC TEAM</strong><span class="ms-4">Trường Đại học Bách khoa – Đại học Đà Nẵng · Khoa Công nghệ Thông tin</span><span class="float-end">© 2026</span></div></footer>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
