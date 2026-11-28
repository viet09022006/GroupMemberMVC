<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.bean.GroupInfo, model.bean.Member, model.bean.Account" %>
<%
    GroupInfo groupInfo = (GroupInfo) request.getAttribute("groupInfo");
    List<Member> memberList = (List<Member>) request.getAttribute("memberList");
    String searchKeyword = (String) request.getAttribute("searchKeyword");
    Account currentAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member currentMember = (session != null) ? (Member) session.getAttribute("userMember") : null;
    String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Nhóm Phát Triển Web MVC - Giới Thiệu & Quản Lý Thành Viên</title>
  
  <!-- Google Fonts: Plus Jakarta Sans -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <!-- Bootstrap 5 & Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="assets/css/app-theme.css" rel="stylesheet">

  <style>
    /* === HERO BANNER CÔNG NGHỆ 3D === */
    .hero-banner-3d {
      background: linear-gradient(135deg, #2563eb 0%, #3b82f6 50%, #60a5fa 100%);
      border-radius: 28px;
      padding: 40px 48px;
      color: #fff;
      position: relative;
      overflow: hidden;
      box-shadow: 0 15px 35px rgba(37,99,235,0.25);
      margin-bottom: 2.2rem;
    }
    .hero-banner-3d::after {
      content: "";
      position: absolute;
      bottom: -30px;
      left: 0;
      right: 0;
      height: 80px;
      background: radial-gradient(ellipse at bottom, rgba(255,255,255,0.3) 0%, transparent 70%);
      pointer-events-none;
    }
    .hero-badge {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      background: rgba(255,255,255,0.22);
      backdrop-filter: blur(8px);
      padding: 6px 14px;
      border-radius: 50px;
      font-size: 12.5px;
      font-weight: 700;
      color: #fff;
      margin-bottom: 1rem;
    }
    .hero-title {
      font-size: 34px;
      font-weight: 800;
      line-height: 1.25;
      margin-bottom: 12px;
    }
    .hero-title span {
      color: #e0e7ff;
      text-shadow: 0 2px 10px rgba(0,0,0,0.15);
    }
    .hero-subtitle {
      font-size: 14.5px;
      color: rgba(255,255,255,0.9);
      max-width: 520px;
      line-height: 1.6;
      margin-bottom: 20px;
    }
    .btn-hero {
      background: #fff;
      color: #1e3a8a;
      font-weight: 700;
      font-size: 14px;
      padding: 10px 24px;
      border-radius: 50px;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.1);
      transition: all 0.25s ease;
    }
    .btn-hero:hover {
      background: #f8fafc;
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(0,0,0,0.15);
      color: #1d4ed8;
    }

    /* 3D Floating Elements */
    .laptop-3d-mockup {
      position: absolute;
      right: 40px;
      top: 50%;
      transform: translateY(-50%);
      width: 320px;
      height: 220px;
      background: linear-gradient(145deg, #1e293b, #0f172a);
      border-radius: 16px;
      border: 3px solid rgba(255,255,255,0.2);
      box-shadow: 0 20px 40px rgba(0,0,0,0.35);
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      color: #38bdf8;
      text-align: center;
      padding: 20px;
    }
    .laptop-3d-mockup i {
      font-size: 56px;
      filter: drop-shadow(0 0 15px #38bdf8);
    }

    /* === BỘ LỌC TABS VIÊN THUỐC === */
    .filter-pill {
      background: #fff;
      border: 1px solid #e2e8f0;
      border-radius: 50px;
      padding: 6px 18px;
      font-size: 13px;
      font-weight: 600;
      color: #475569;
      cursor: pointer;
      transition: all 0.2s ease;
      display: inline-flex;
      align-items: center;
      gap: 6px;
    }
    .filter-pill:hover {
      background: #f1f5f9;
      color: #0f172a;
    }
    .filter-pill.active {
      background: #2563eb;
      color: #fff;
      border-color: #2563eb;
      box-shadow: 0 3px 12px rgba(37,99,235,0.3);
    }

    /* === MEMBER CARDS 3D SINH ĐỘNG === */
    .member-card-3d {
      background: #fff;
      border-radius: 24px;
      padding: 28px 24px 22px 24px;
      position: relative;
      border: 1px solid #edf2f7;
      box-shadow: 0 10px 30px rgba(0,0,0,0.03);
      transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
      overflow: hidden;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      height: 100%;
    }
    .member-card-3d:hover {
      transform: translateY(-8px);
      box-shadow: 0 20px 40px rgba(37,99,235,0.12);
      border-color: #cbd5e1;
    }

    /* Dấu hiệu nhận diện "Hồ sơ của bạn" */
    .my-profile-highlight {
      border: 2px solid #8b5cf6 !important;
      box-shadow: 0 10px 30px rgba(139,92,246,0.18) !important;
    }
    .my-profile-ribbon {
      position: absolute;
      top: 15px;
      left: -32px;
      background: linear-gradient(135deg, #ec4899, #8b5cf6);
      color: #fff;
      font-size: 10px;
      font-weight: 800;
      padding: 4px 34px;
      transform: rotate(-45deg);
      box-shadow: 0 2px 8px rgba(0,0,0,0.15);
      letter-spacing: 0.5px;
      text-transform: uppercase;
    }

    /* Thẻ màu pastel gradient viền đỉnh */
    .card-gradient-1 { background: linear-gradient(180deg, #faf5ff 0%, #ffffff 40%); }
    .card-gradient-2 { background: linear-gradient(180deg, #f0f9ff 0%, #ffffff 40%); }
    .card-gradient-3 { background: linear-gradient(180deg, #f0fdf4 0%, #ffffff 40%); }

    /* Trạng thái hoạt động */
    .status-badge {
      position: absolute;
      top: 20px;
      right: 20px;
      font-size: 11px;
      font-weight: 700;
      display: inline-flex;
      align-items: center;
      gap: 5px;
      padding: 4px 10px;
      border-radius: 50px;
      background: #dcfce7;
      color: #15803d;
    }
    .status-dot {
      width: 7px;
      height: 7px;
      border-radius: 50%;
      background: #22c55e;
      animation: pulseDot 2s infinite;
    }
    @keyframes pulseDot {
      0%, 100% { opacity: 1; transform: scale(1); }
      50% { opacity: 0.4; transform: scale(1.3); }
    }

    /* Avatar Container với viền phát quang */
    .avatar-center-box {
      width: 105px;
      height: 105px;
      border-radius: 50%;
      margin: 10px auto 16px auto;
      position: relative;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 4px;
      background: linear-gradient(135deg, #6366f1, #3b82f6, #ec4899);
      box-shadow: 0 8px 25px rgba(99,102,241,0.25);
    }
    .avatar-img-inner {
      width: 100%;
      height: 100%;
      border-radius: 50%;
      object-fit: cover;
      background: #fff;
      border: 3px solid #fff;
    }

    /* Mini sticker trang trí */
    .sticker-code-left {
      position: absolute;
      left: 15px;
      top: 65px;
      font-size: 26px;
      color: #c084fc;
      opacity: 0.85;
      user-select: none;
    }
    .sticker-code-right {
      position: absolute;
      right: 15px;
      top: 65px;
      font-size: 26px;
      color: #93c5fd;
      opacity: 0.85;
      user-select: none;
    }

    /* Role Pill Badge */
    .badge-role-pill {
      font-size: 11.5px;
      font-weight: 700;
      padding: 5px 14px;
      border-radius: 50px;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      margin-bottom: 6px;
    }
    .badge-role-leader {
      background: #f3e8ff;
      color: #7e22ce;
      border: 1px solid #e9d5ff;
    }
    .badge-role-frontend {
      background: #e0f2fe;
      color: #0369a1;
      border: 1px solid #bae6fd;
    }
    .badge-role-qa {
      background: #dcfce7;
      color: #15803d;
      border: 1px solid #bbf7d0;
    }

    /* Contact Info rows */
    .contact-item {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 12.5px;
      color: #475569;
      margin-bottom: 7px;
      word-break: break-all;
    }
    .contact-item i {
      font-size: 14px;
      color: #3b82f6;
      width: 18px;
    }

    .btn-detail-pill {
      background: #f8fafc;
      color: #1e293b;
      font-size: 12.5px;
      font-weight: 700;
      padding: 8px 18px;
      border-radius: 50px;
      text-decoration: none;
      border: 1px solid #e2e8f0;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      transition: all 0.2s ease;
      margin-top: 14px;
    }
    .btn-detail-pill:hover {
      background: #2563eb;
      color: #fff;
      border-color: #2563eb;
      box-shadow: 0 4px 14px rgba(37,99,235,0.3);
    }
  </style>
</head>
<body>

  <!-- ================= SIDEBAR TRÁI ================= -->
  <%@ include file="common/sidebar.jsp" %>

  <!-- ================= MAIN CONTENT TRẢI RỘNG ================= -->
  <main class="main-wrapper">
    
    <!-- TOP BAR (Tìm kiếm + Trạng thái User/Admin) -->
    <header class="d-flex justify-content-between align-items-center mb-4">
      <form class="top-search-bar" action="HomeServlet" method="GET">
        <i class="bi bi-search text-muted"></i>
        <input type="text" name="keyword" class="top-search-input" placeholder="Tìm kiếm thành viên..." value="<%= searchKeyword != null ? searchKeyword : "" %>">
        <span class="kbd-shortcut">Ctrl + K</span>
      </form>

      <div class="d-flex align-items-center gap-3">
        <!-- Chế độ sáng tối -->
        <button class="btn btn-light rounded-circle shadow-sm border p-2" title="Chế độ Sáng / Tối" style="width: 40px; height: 40px;">
          <i class="bi bi-sun-fill text-warning"></i>
        </button>

        <!-- Trạng thái Đăng nhập / User / Admin Profile -->
        <% if (currentAccount == null) { %>
          <a href="LoginServlet" class="btn btn-primary rounded-pill px-4 fw-semibold shadow-sm" style="font-size: 13.5px;">
            <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập
          </a>
        <% } else { %>
          <div class="dropdown">
            <button class="btn btn-white bg-white rounded-pill shadow-sm border px-3 py-1.5 d-flex align-items-center gap-2 dropdown-toggle" type="button" data-bs-toggle="dropdown">
              <span class="badge <%= currentAccount.isAdmin() ? "bg-danger" : "bg-primary" %> rounded-pill px-2.5 py-1" style="font-size: 10px;">
                <%= currentAccount.getRole() %>
              </span>
              <span class="fw-bold text-dark" style="font-size: 13.5px;">
                <%= currentMember != null ? currentMember.getFullName() : currentAccount.getUsername() %>
              </span>
            </button>
            <ul class="dropdown-menu dropdown-menu-end shadow border-0 rounded-4 mt-2 p-2" style="min-width: 220px;">
              <li><a class="dropdown-item py-2 rounded-3" href="ProfileServlet"><i class="bi bi-person-circle me-2 text-primary"></i>Hồ sơ cá nhân của tôi</a></li>
              <li><a class="dropdown-item py-2 rounded-3" href="ChangePasswordServlet"><i class="bi bi-key me-2 text-warning"></i>Đổi mật khẩu</a></li>
              <% if (currentAccount.isAdmin()) { %>
                <li><hr class="dropdown-divider"></li>
                <li><a class="dropdown-item py-2 rounded-3" href="AdminDashboardServlet"><i class="bi bi-speedometer2 me-2 text-info"></i>Dashboard Quản trị</a></li>
                <li><a class="dropdown-item py-2 rounded-3" href="AdminMemberServlet"><i class="bi bi-person-gear me-2 text-success"></i>Quản lý Thành viên</a></li>
                <li><a class="dropdown-item py-2 rounded-3" href="AdminAccountServlet"><i class="bi bi-shield-lock-fill me-2 text-danger"></i>Quản lý Tài khoản</a></li>
              <% } %>
              <li><hr class="dropdown-divider"></li>
              <li><a class="dropdown-item py-2 text-danger rounded-3 fw-semibold" href="LogoutServlet"><i class="bi bi-box-arrow-right me-2"></i>Đăng xuất</a></li>
            </ul>
          </div>
        <% } %>
      </div>
    </header>

    <!-- Thông báo nếu có hành động thêm/sửa/xóa -->
    <% if ("info_updated".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Cập nhật thông tin giới thiệu nhóm thành công!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } else if ("created".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Thêm hồ sơ thành viên mới thành công!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } else if ("updated".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Đã cập nhật thông tin thành viên thành công!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } else if ("deleted".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Đã xóa mềm thành viên và khóa tài khoản liên kết an toàn!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } %>

    <!-- HERO BANNER SỐNG ĐỘNG Y NHƯ ẢNH -->
    <section class="hero-banner-3d" id="about-section">
      <div class="row align-items-center">
        <div class="col-lg-8">
          <div class="hero-badge">
            <i class="bi bi-star-fill text-warning"></i>
            <span>Nhóm Web MVC</span>
          </div>
          <h1 class="hero-title">
            Nhóm Phát Triển<br>Hệ Thống Web <span>MVC</span>
          </h1>
          <p class="hero-subtitle">
            <%= (groupInfo != null && groupInfo.getProjectDescription() != null) ? groupInfo.getProjectDescription() : "Xây dựng web cá nhân của nhóm một cách chuyên nghiệp, hiện đại và dễ dàng quản lý." %>
          </p>
          <div class="d-flex flex-wrap align-items-center gap-3">
            <a href="#member-section" class="btn-hero">
              <i class="bi bi-people-fill"></i>
              <span>Khám phá thành viên</span>
              <i class="bi bi-arrow-right"></i>
            </a>

            <!-- Nút quyền đặc biệt cho Admin: Sửa thông tin nhóm trực tiếp -->
            <% if (currentAccount != null && currentAccount.isAdmin()) { %>
              <button type="button" class="btn btn-outline-light rounded-pill px-4 fw-semibold shadow-sm" style="font-size: 13.5px;" data-bs-toggle="modal" data-bs-target="#editGroupInfoModal">
                <i class="bi bi-pencil-square me-1"></i>Sửa thông tin nhóm (Admin)
              </button>
            <% } %>

            <span class="text-white-50 fst-italic ms-2 small" style="font-family: cursive;">Code · Connect · Grow</span>
          </div>
        </div>

        <!-- 3D Laptop Mockup bên phải -->
        <div class="col-lg-4 d-none d-lg-block position-relative">
          <div class="laptop-3d-mockup">
            <i class="bi bi-code-slash mb-2"></i>
            <h6 class="text-white fw-bold mb-1">Architecture & RBAC</h6>
            <span class="badge bg-primary-subtle text-primary border border-primary-subtle px-3 py-1 rounded-pill" style="font-size: 11px;">Zero-Trust MVC</span>
          </div>
        </div>
      </div>
    </section>

    <!-- SECTION DANH SÁCH THÀNH VIÊN -->
    <section id="member-section">
      <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">
        <div class="d-flex align-items-center gap-3">
          <div class="bg-primary text-white rounded-circle p-2 d-flex align-items-center justify-content-center" style="width: 44px; height: 44px;">
            <i class="bi bi-people-fill fs-5"></i>
          </div>
          <div>
            <h4 class="fw-extrabold mb-0" style="font-weight: 800;">Danh Sách Thành Viên</h4>
            <p class="text-muted small mb-0">Các thành viên hiện đang phụ trách các mảng kỹ thuật trong dự án</p>
          </div>
        </div>

        <div class="d-flex flex-wrap align-items-center gap-2">
          <!-- Các nút hành động đặc biệt dành riêng cho Admin -->
          <% if (currentAccount != null && currentAccount.isAdmin()) { %>
            <a href="AdminMemberServlet?action=add" class="btn btn-sm btn-primary rounded-pill px-3 py-1.5 fw-bold shadow-sm">
              <i class="bi bi-person-plus-fill me-1"></i>Thêm Thành Viên Mới
            </a>
            <a href="AdminAccountServlet" class="btn btn-sm btn-outline-dark rounded-pill px-3 py-1.5 fw-bold">
              <i class="bi bi-shield-lock-fill me-1"></i>QL Tài Khoản
            </a>
          <% } %>

          <!-- Bộ lọc Pills động -->
          <div class="d-flex gap-2">
            <button class="filter-pill active" onclick="filterMembers('all', this)">
              <i class="bi bi-people"></i>Tất cả
            </button>
            <button class="filter-pill" onclick="filterMembers('Backend', this)">
              <i class="bi bi-terminal"></i>Backend
            </button>
            <button class="filter-pill" onclick="filterMembers('Frontend', this)">
              <i class="bi bi-window"></i>Frontend
            </button>
            <button class="filter-pill" onclick="filterMembers('CSDL', this)">
              <i class="bi bi-database"></i>CSDL / QA
            </button>
          </div>
        </div>
      </div>

      <!-- Lưới Member Cards 3D -->
      <div class="row g-4" id="memberGrid">
        <% 
          if (memberList != null && !memberList.isEmpty()) {
            int index = 0;
            for (Member m : memberList) {
                index++;
                String cardGradientClass = (index % 3 == 1) ? "card-gradient-1" : (index % 3 == 2 ? "card-gradient-2" : "card-gradient-3");
                
                // Kiểm tra xem thẻ này có phải là hồ sơ của chính người đang đăng nhập không
                boolean isMyCard = (currentAccount != null && currentAccount.getMemberId() == m.getMemberId());
                boolean isAdmin = (currentAccount != null && currentAccount.isAdmin());

                // Xử lý avatar
                String avt = m.getAvatar();
                String avtUrl = null;
                if (avt != null && !avt.trim().isEmpty() && !"default-avatar.png".equals(avt)) {
                    if (avt.startsWith("http://") || avt.startsWith("https://")) {
                        avtUrl = avt;
                    } else {
                        avtUrl = request.getContextPath() + "/" + avt;
                    }
                }

                // Xác định role badge
                boolean isLeader = "Trưởng nhóm".equalsIgnoreCase(m.getPosition());
                String badgeClass = isLeader ? "badge-role-leader" : (m.getJobRole() != null && m.getJobRole().toLowerCase().contains("frontend") ? "badge-role-frontend" : "badge-role-qa");
                String iconRole = isLeader ? "bi-code-slash" : (m.getJobRole() != null && m.getJobRole().toLowerCase().contains("frontend") ? "bi-display" : "bi-shield-check");
        %>
          <div class="col-md-6 col-lg-4 member-item" data-role="<%= m.getJobRole() != null ? m.getJobRole() : "" %>">
            <div class="member-card-3d <%= cardGradientClass %> <%= isMyCard ? "my-profile-highlight" : "" %>">
              
              <!-- Ribbon nếu là hồ sơ của chính mình -->
              <% if (isMyCard) { %>
                <div class="my-profile-ribbon">Chính bạn</div>
              <% } %>

              <!-- Dấu chấm trạng thái hoạt động -->
              <span class="status-badge shadow-sm">
                <span class="status-dot"></span>Hoạt động
              </span>

              <!-- Sticker trang trí 3D góc thẻ -->
              <span class="sticker-code-left">&lt;/&gt;</span>
              <span class="sticker-code-right">&#123;&nbsp;&#125;</span>

              <div class="text-center">
                <!-- Avatar viền phát quang 3D -->
                <div class="avatar-center-box">
                  <% if (avtUrl != null) { %>
                    <img src="<%= avtUrl %>" alt="<%= m.getFullName() %>" class="avatar-img-inner" onerror="this.onerror=null; this.parentElement.innerHTML='<div class=\'avatar-img-inner d-flex align-items-center justify-content-center bg-light text-primary fs-2 fw-bold\'>' + '<%= m.getFullName().substring(0, 1) %>' + '</div>';">
                  <% } else { %>
                    <div class="avatar-img-inner d-flex align-items-center justify-content-center bg-light text-primary fs-2 fw-bold">
                      <%= m.getFullName().substring(0, 1) %>
                    </div>
                  <% } %>
                </div>

                <h5 class="fw-bold text-dark mb-1" style="font-weight: 800;"><%= m.getFullName() %></h5>
                
                <!-- Badge chức vụ -->
                <div class="mb-2">
                  <span class="badge-role-pill <%= badgeClass %> shadow-sm">
                    <i class="bi <%= iconRole %>"></i>
                    <span><%= m.getPosition() %></span>
                  </span>
                </div>

                <p class="text-muted small fw-medium mb-3" style="font-size: 12.5px;">
                  <%= m.getJobRole() %>
                </p>
              </div>

              <!-- Thông tin liên lạc kèm 3 mức riêng tư -->
              <div class="border-top pt-3 mt-1">
                <div class="contact-item">
                  <i class="bi bi-envelope-fill"></i>
                  <% if ("PRIVATE".equalsIgnoreCase(m.getEmailPrivacy()) && (currentAccount == null || (!currentAccount.isAdmin() && currentAccount.getMemberId() != m.getMemberId()))) { %>
                    <span class="badge bg-secondary-subtle text-secondary"><i class="bi bi-lock-fill me-1"></i>Riêng tư</span>
                  <% } else if ("MEMBERS".equalsIgnoreCase(m.getEmailPrivacy()) && currentAccount == null) { %>
                    <span class="badge bg-info-subtle text-info"><i class="bi bi-people-fill me-1"></i>Chỉ thành viên</span>
                  <% } else if (m.getEmail() != null && !m.getEmail().isEmpty()) { %>
                    <span class="text-dark"><%= m.getEmail() %></span>
                  <% } else { %>
                    <span class="text-muted">Chưa cập nhật</span>
                  <% } %>
                </div>

                <div class="contact-item">
                  <i class="bi bi-telephone-fill"></i>
                  <% if ("PRIVATE".equalsIgnoreCase(m.getPhonePrivacy()) && (currentAccount == null || (!currentAccount.isAdmin() && currentAccount.getMemberId() != m.getMemberId()))) { %>
                    <span class="badge bg-secondary-subtle text-secondary"><i class="bi bi-lock-fill me-1"></i>Riêng tư</span>
                  <% } else if ("MEMBERS".equalsIgnoreCase(m.getPhonePrivacy()) && currentAccount == null) { %>
                    <span class="badge bg-info-subtle text-info"><i class="bi bi-people-fill me-1"></i>Chỉ thành viên</span>
                  <% } else if (m.getPhone() != null && !m.getPhone().isEmpty()) { %>
                    <span class="text-dark"><%= m.getPhone() %></span>
                  <% } else { %>
                    <span class="text-muted">Chưa cập nhật</span>
                  <% } %>
                </div>

                <div class="contact-item">
                  <i class="bi bi-geo-alt-fill"></i>
                  <span class="text-dark"><%= m.getAddress() != null && !m.getAddress().isEmpty() ? m.getAddress() : "Đà Nẵng" %></span>
                </div>

                <!-- Nút xem chi tiết -->
                <a href="MemberDetailServlet?id=<%= m.getMemberId() %>" class="btn-detail-pill">
                  <i class="bi bi-eye-fill text-primary"></i>
                  <span>Xem Chi Tiết Hồ Sơ</span>
                  <i class="bi bi-arrow-right"></i>
                </a>

                <!-- CÁC NÚT CHỨC NĂNG BỔ SUNG THEO PHÂN QUYỀN TRÊN THẺ -->
                <% if (isMyCard) { %>
                  <a href="ProfileServlet" class="btn btn-sm btn-warning w-100 rounded-pill fw-bold shadow-sm mt-2">
                    <i class="bi bi-pencil-square me-1"></i>Cập nhật hồ sơ của tôi
                  </a>
                <% } %>

                <% if (isAdmin) { %>
                  <div class="d-flex gap-2 mt-2">
                    <a href="AdminMemberServlet?action=edit&id=<%= m.getMemberId() %>" class="btn btn-sm btn-outline-primary flex-grow-1 rounded-pill fw-semibold">
                      <i class="bi bi-pencil-fill me-1"></i>Sửa (Admin)
                    </a>
                    <a href="AdminMemberServlet?action=delete&id=<%= m.getMemberId() %>" 
                       class="btn btn-sm btn-outline-danger flex-grow-1 rounded-pill fw-semibold"
                       onclick="return confirm('Bạn có chắc muốn xóa thành viên [<%= m.getFullName() %>]?\nTài khoản liên kết sẽ tự động bị khóa an toàn!');">
                      <i class="bi bi-trash-fill me-1"></i>Xóa
                    </a>
                  </div>
                <% } %>
              </div>

            </div>
          </div>
        <% 
            }
          } else { 
        %>
          <div class="col-12 text-center py-5">
            <h5 class="text-muted">Không tìm thấy thành viên nào phù hợp.</h5>
          </div>
        <% } %>
      </div>
    </section>

  </main>

  <!-- Modal Admin Chỉnh Sửa Thông Tin Nhóm Trực Tiếp -->
  <% if (currentAccount != null && currentAccount.isAdmin() && groupInfo != null) { %>
    <div class="modal fade" id="editGroupInfoModal" tabindex="-1">
      <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content rounded-4 border-0 shadow-lg">
          <form action="AdminMemberServlet" method="POST">
            <input type="hidden" name="action" value="update_group_info">
            <div class="modal-header border-bottom">
              <h5 class="modal-title fw-bold text-primary"><i class="bi bi-pencil-square me-2"></i>Cập Nhật Thông Tin Giới Thiệu Nhóm</h5>
              <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body p-4">
              <div class="row g-3">
                <div class="col-md-6">
                  <label class="form-label fw-bold small text-secondary">Tên nhóm / Dự án</label>
                  <input type="text" name="groupName" class="form-control rounded-pill px-3 py-2" value="<%= groupInfo.getGroupName() %>" required>
                </div>
                <div class="col-md-6">
                  <label class="form-label fw-bold small text-secondary">Lĩnh vực hoạt động</label>
                  <input type="text" name="field" class="form-control rounded-pill px-3 py-2" value="<%= groupInfo.getField() %>" required>
                </div>
                <div class="col-12">
                  <label class="form-label fw-bold small text-secondary">Mục tiêu phát triển</label>
                  <textarea name="goal" class="form-control rounded-4 p-3" rows="2" required><%= groupInfo.getGoal() %></textarea>
                </div>
                <div class="col-12">
                  <label class="form-label fw-bold small text-secondary">Mô tả nội dung dự án</label>
                  <textarea name="projectDescription" class="form-control rounded-4 p-3" rows="3" required><%= groupInfo.getProjectDescription() %></textarea>
                </div>
              </div>
            </div>
            <div class="modal-footer border-top">
              <button type="button" class="btn btn-light rounded-pill px-4" data-bs-dismiss="modal">Đóng</button>
              <button type="submit" class="btn btn-primary rounded-pill px-5 fw-bold">Lưu Thay Đổi</button>
            </div>
          </form>
        </div>
      </div>
    </div>
  <% } %>

  <!-- Script lọc động bằng Tabs -->
  <script>
    function filterMembers(type, btn) {
      document.querySelectorAll('.filter-pill').forEach(b => b.classList.remove('active'));
      btn.classList.add('active');

      const items = document.querySelectorAll('.member-item');
      items.forEach(item => {
        const role = item.getAttribute('data-role').toLowerCase();
        if (type === 'all') {
          item.style.display = 'block';
        } else if (type === 'Backend' && role.includes('backend')) {
          item.style.display = 'block';
        } else if (type === 'Frontend' && role.includes('frontend')) {
          item.style.display = 'block';
        } else if (type === 'CSDL' && (role.includes('csdl') || role.includes('kiểm thử') || role.includes('tester') || role.includes('database'))) {
          item.style.display = 'block';
        } else {
          item.style.display = 'none';
        }
      });
    }

    // Phím tắt Ctrl + K trỏ nhanh vào ô tìm kiếm
    document.addEventListener('keydown', function(e) {
      if ((e.ctrlKey || e.metaKey) && e.key === 'k') {
        e.preventDefault();
        document.querySelector('.top-search-input').focus();
      }
    });
  </script>

  <!-- Bootstrap 5 JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
