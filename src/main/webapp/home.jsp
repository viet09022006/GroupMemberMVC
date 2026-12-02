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
  <title>WEB MVC TEAM · Team Profile</title>
  <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/assets/images/favicon.svg">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="<%= request.getContextPath() %>/assets/css/app-theme.css?v=20261201-21" rel="stylesheet">
  <link href="assets/css/home.css?v=20261202-1" rel="stylesheet">
</head>
<body class="home-page">
  <script>
    (function () {
      let dark = false;
      try { dark = localStorage.getItem('webMvcTheme') === 'dark'; } catch (error) {}
      document.body.classList.toggle('home-dark', dark);
      document.body.classList.toggle('theme-dark', dark);
    }());
  </script>
  <aside class="home-sidebar" id="homeSidebar" aria-label="Điều hướng chính">
    <div class="home-sidebar-top">
      <a class="home-sidebar-brand" href="HomeServlet" aria-label="WEB MVC TEAM - Trang chủ">
        <img class="theme-logo-light" src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-light.png?v=20261201-5" alt="WEB MVC TEAM · DUT">
        <img class="theme-logo-dark" src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-dark.png?v=20261201-5" alt="" aria-hidden="true">
      </a>
      <button type="button" class="home-sidebar-theme-toggle" aria-label="Đổi giao diện sáng tối" title="Đổi giao diện"><i class="bi bi-moon"></i></button>
      <div class="home-sidebar-controls">
        <button type="button" class="home-sidebar-collapse" aria-label="Thu gọn thanh bên" aria-expanded="true" title="Thu gọn thanh bên">
          <i class="bi bi-layout-sidebar-inset"></i>
        </button>
        <button type="button" class="home-sidebar-toggle" aria-label="Mở menu" aria-expanded="false" aria-controls="homeSidebarMenu">
          <i class="bi bi-list"></i><span>Menu</span>
        </button>
      </div>
      <nav class="home-sidebar-menu" id="homeSidebarMenu">
        <div class="home-sidebar-caption">KHÔNG GIAN LÀM VIỆC</div>
        <a class="home-sidebar-link active" href="HomeServlet"><i class="bi bi-house-door-fill"></i><span>Trang chủ</span></a>
        <% if (currentAccount != null) { %>
          <div class="home-sidebar-group">
            <div class="home-sidebar-caption">CÁ NHÂN</div>
            <a class="home-sidebar-link" href="ProfileServlet" target="homeContentFrame"><i class="bi bi-person-circle"></i><span>Hồ sơ của tôi</span></a>
            <a class="home-sidebar-link" href="ChangePasswordServlet" target="homeContentFrame"><i class="bi bi-key-fill"></i><span>Đổi mật khẩu</span></a>
          </div>
        <% } else { %>
          <div class="home-sidebar-group">
            <div class="home-sidebar-caption">CÁ NHÂN</div>
            <a class="home-sidebar-link" href="LoginServlet" target="homeContentFrame"><i class="bi bi-box-arrow-in-right"></i><span>Đăng nhập</span></a>
          </div>
        <% } %>
        <% if (currentAccount != null && currentAccount.isAdmin()) { %>
          <div class="home-sidebar-group">
            <div class="home-sidebar-caption home-sidebar-caption-admin">QUẢN TRỊ HỆ THỐNG</div>
            <a class="home-sidebar-link" href="AdminDashboardServlet" target="homeContentFrame"><i class="bi bi-speedometer2"></i><span>Tổng quan</span></a>
            <a class="home-sidebar-link" href="AdminMemberServlet" target="homeContentFrame"><i class="bi bi-person-gear"></i><span>Quản lý thành viên</span></a>
            <a class="home-sidebar-link" href="AdminAccountServlet" target="homeContentFrame"><i class="bi bi-shield-lock-fill"></i><span>Quản lý tài khoản</span></a>
            <% if (groupInfo != null) { %>
              <button type="button" class="home-sidebar-link home-sidebar-action" data-bs-toggle="modal" data-bs-target="#editGroupInfoModal"><i class="bi bi-pencil-square"></i><span>Sửa giới thiệu nhóm</span></button>
            <% } %>
          </div>
        <% } %>
      </nav>
    </div>
    <div class="home-sidebar-footer">
      <% if (currentAccount != null) { %>
        <div class="home-sidebar-account"><i class="bi bi-person-circle"></i><span><strong><%= currentMember != null ? currentMember.getFullName() : currentAccount.getUsername() %></strong><small><%= currentAccount.isAdmin() ? "Quản trị viên" : "Thành viên" %></small></span></div>
        <a class="home-sidebar-logout" href="LogoutServlet" target="homeContentFrame"><i class="bi bi-box-arrow-right"></i>Đăng xuất</a>
      <% } %>
      <div class="home-sidebar-message"><strong>Cùng xây dựng sản phẩm Web MVC.</strong><small>Academic · Practical · Connected</small></div>
      <div class="home-sidebar-copyright">© 2026 Web MVC Team</div>
    </div>
  </aside>
  <button type="button" class="home-sidebar-reopen" id="homeSidebarReopen" aria-label="Mở thanh bên" title="Mở thanh bên" hidden>
    <i class="bi bi-list"></i>
  </button>
  <div class="home-main">

  <div class="home-dashboard-view" id="homeDashboardView">
  <% if ("info_updated".equals(msg) || "created".equals(msg) || "updated".equals(msg) || "deleted".equals(msg)) { %>
    <div class="home-container pt-3">
      <div class="alert alert-success mb-0" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>
        <% if ("info_updated".equals(msg)) { %>Cập nhật thông tin giới thiệu nhóm thành công!<% } %>
        <% if ("created".equals(msg)) { %>Thêm hồ sơ thành viên mới thành công!<% } %>
        <% if ("updated".equals(msg)) { %>Cập nhật thông tin thành viên thành công!<% } %>
        <% if ("deleted".equals(msg)) { %>Đã xóa thành viên và khóa tài khoản liên kết an toàn!<% } %>
      </div>
    </div>
  <% } %>

  <main>
    <section class="home-hero" id="about-section">
      <div class="home-container">
        <div class="home-hero-content">
          <div class="home-hero-kicker">TEAM PROFILE</div>
          <h1>WEB MVC <span>TEAM</span></h1>
          <p class="home-hero-copy">Nhóm phát triển ứng dụng Web theo mô hình MVC<br>Ứng dụng thực tế - Kiến thức chuyên sâu - Làm việc nhóm</p>
          <div class="home-hero-actions">
            <a class="home-cta" href="#member-section"><i class="bi bi-people"></i>Khám phá đội ngũ <i class="bi bi-arrow-right"></i></a>
            <a class="home-cta-secondary" href="#site-footer"><i class="bi bi-play-circle"></i>Xem dự án</a>
          </div>
        </div>
      </div>
      <div class="home-location"><i class="bi bi-geo-alt-fill"></i>Đại học Bách khoa - Đại học Đà Nẵng</div>
    </section>

    <section class="members-section" id="member-section">
      <div class="home-container">
        <div class="members-toolbar">
          <div>
            <div class="members-kicker">THÀNH VIÊN</div>
            <h2 class="members-title">Đội ngũ <span>phát triển</span></h2>
            <p class="members-description">Những thành viên cùng xây dựng và phát triển hệ thống Web MVC.</p>
          </div>

          <div class="member-filter-tabs" role="group" aria-label="Lọc thành viên">
            <button type="button" class="member-filter active" onclick="filterMembers('all', this)"><i class="bi bi-stack"></i>Tất cả</button>
            <button type="button" class="member-filter" onclick="filterMembers('Backend', this)"><i class="bi bi-code-slash"></i>Backend</button>
            <button type="button" class="member-filter" onclick="filterMembers('Frontend', this)"><i class="bi bi-display"></i>Frontend</button>
            <button type="button" class="member-filter" onclick="filterMembers('CSDL', this)"><i class="bi bi-database"></i>CSDL / QA</button>
          </div>

          <form class="member-search" action="HomeServlet" method="GET">
            <i class="bi bi-search"></i>
            <input type="search" name="keyword" placeholder="Tìm kiếm thành viên..." value="<%= searchKeyword != null ? searchKeyword : "" %>" aria-label="Tìm kiếm thành viên">
            <button type="submit" aria-label="Tìm kiếm"><i class="bi bi-search"></i></button>
          </form>
        </div>

        <div class="members-grid" id="memberGrid">
          <% if (memberList != null && !memberList.isEmpty()) { %>
            <% for (Member m : memberList) {
                 String avt = m.getAvatar();
                 String avtUrl = null;
                 if (avt != null && !avt.trim().isEmpty() && !"default-avatar.png".equals(avt)) {
                   avtUrl = (avt.startsWith("http://") || avt.startsWith("https://")) ? avt : request.getContextPath() + "/" + avt;
                 }
                 String jobRole = m.getJobRole() != null ? m.getJobRole() : "";
                 String memberInitial = m.getFullName() != null && !m.getFullName().trim().isEmpty() ? m.getFullName().trim().substring(0, 1) : "?";
                 String lowerRole = jobRole.toLowerCase();
                 String roleLabel = jobRole;
                 String roleClass = "";
                 String roleIcon = "bi-code-slash";
                 if (lowerRole.contains("frontend")) { roleLabel = "Frontend"; roleClass = "role-frontend"; roleIcon = "bi-display"; }
                 else if (lowerRole.contains("backend")) { roleLabel = "Backend"; roleIcon = "bi-code-slash"; }
                 else if (lowerRole.contains("csdl") || lowerRole.contains("database") || lowerRole.contains("qa") || lowerRole.contains("kiểm thử")) { roleLabel = "CSDL / QA"; roleClass = "role-qa"; roleIcon = "bi-database"; }
                 else if (roleLabel.trim().isEmpty()) { roleLabel = m.getPosition() != null && !m.getPosition().trim().isEmpty() ? m.getPosition() : "Thành viên"; }
            %>
              <article class="member-card member-item" data-role="<%= jobRole %>">
                <div class="member-photo">
                  <% if (avtUrl != null) { %>
                    <img src="<%= avtUrl %>" alt="<%= m.getFullName() %>" onerror="this.hidden=true; this.nextElementSibling.classList.remove('d-none');">
                    <div class="member-initial d-none" aria-hidden="true"><span><%= memberInitial %></span><small>WEB MVC TEAM</small></div>
                  <% } else { %>
                    <div class="member-initial" aria-hidden="true"><span><%= memberInitial %></span><small>WEB MVC TEAM</small></div>
                  <% } %>
                </div>
                <div class="member-content">
                  <h3 class="member-name"><%= m.getFullName() %></h3>
                  <span class="member-role <%= roleClass %>"><i class="bi <%= roleIcon %>"></i><%= roleLabel %></span>
                  <ul class="member-highlights">
                    <% if (m.getJobRole() != null && !m.getJobRole().trim().isEmpty()) { %><li><%= m.getJobRole() %></li><% } %>
                    <% if (m.getPosition() != null && !m.getPosition().trim().isEmpty()) { %><li><%= m.getPosition() %></li><% } %>
                    <% if (m.getBio() != null && !m.getBio().trim().isEmpty()) { %><li><%= m.getBio() %></li><% } %>
                  </ul>
                  <% if (m.isEmailPublic() && m.getEmail() != null && !m.getEmail().trim().isEmpty()) { %>
                    <a class="member-email" href="mailto:<%= m.getEmail() %>"><i class="bi bi-envelope"></i><span><%= m.getEmail() %></span></a>
                  <% } %>
                  <a class="member-contact" href="MemberDetailServlet?id=<%= m.getMemberId() %>"><span>Xem hồ sơ chi tiết</span><i class="bi bi-arrow-right arrow"></i></a>
                </div>
              </article>
            <% } %>
          <% } else { %>
            <div class="empty-members">Không tìm thấy thành viên nào phù hợp.</div>
          <% } %>
        </div>
      </div>
    </section>
  </main>

  <footer class="home-footer" id="site-footer">
    <div class="home-container">
      <div class="home-footer-brand"><img class="theme-logo-light" src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-light.png?v=20261201-5" alt="WEB MVC TEAM · DUT"><img class="theme-logo-dark" src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-dark.png?v=20261201-5" alt="" aria-hidden="true"></div>
      <div class="home-footer-item"><i class="bi bi-building" aria-hidden="true"></i><span><strong>Trường Đại học Bách khoa – Đại học Đà Nẵng</strong><small>Khoa Công nghệ Thông tin</small></span></div>
      <div class="home-footer-item"><i class="bi bi-code-slash" aria-hidden="true"></i><span><strong>Dự án học phần</strong><small>Công nghệ Web</small></span></div>
      <div class="home-footer-item home-footer-right"><i class="bi bi-shield-check" aria-hidden="true"></i><span><strong>© 2026 WEB MVC TEAM.</strong><small>Tất cả quyền được bảo lưu.</small></span></div>
    </div>
  </footer>
  </div>
  <iframe class="home-content-frame" id="homeContentFrame" name="homeContentFrame" title="Nội dung chức năng" hidden></iframe>
  </div>

  <% if (currentAccount != null && currentAccount.isAdmin() && groupInfo != null) { %>
    <div class="modal fade home-admin-modal" id="editGroupInfoModal" tabindex="-1" aria-hidden="true">
      <div class="modal-dialog modal-dialog-centered modal-lg"><div class="modal-content">
        <form action="AdminMemberServlet" method="POST">
          <input type="hidden" name="action" value="update_group_info">
          <div class="modal-header"><h5 class="modal-title text-primary fw-bold">Cập nhật thông tin giới thiệu nhóm</h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
          <div class="modal-body"><div class="row g-3">
            <div class="col-md-6"><label class="form-label fw-semibold">Tên nhóm / Dự án</label><input type="text" name="groupName" class="form-control" value="<%= groupInfo.getGroupName() %>" required></div>
            <div class="col-md-6"><label class="form-label fw-semibold">Lĩnh vực hoạt động</label><input type="text" name="field" class="form-control" value="<%= groupInfo.getField() %>" required></div>
            <div class="col-12"><label class="form-label fw-semibold">Mục tiêu phát triển</label><textarea name="goal" class="form-control" rows="2" required><%= groupInfo.getGoal() %></textarea></div>
            <div class="col-12"><label class="form-label fw-semibold">Mô tả nội dung dự án</label><textarea name="projectDescription" class="form-control" rows="3" required><%= groupInfo.getProjectDescription() %></textarea></div>
          </div></div>
          <div class="modal-footer"><button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Đóng</button><button type="submit" class="btn btn-primary">Lưu thay đổi</button></div>
        </form>
      </div></div>
    </div>
  <% } %>

  <script>
    function filterMembers(type, button) {
      document.querySelectorAll('.member-filter').forEach(function (item) { item.classList.remove('active'); });
      button.classList.add('active');
      document.querySelectorAll('.member-item').forEach(function (item) {
        const role = (item.dataset.role || '').toLowerCase();
        const matches = type === 'all' || (type === 'Backend' && role.includes('backend')) || (type === 'Frontend' && role.includes('frontend')) || (type === 'CSDL' && (role.includes('csdl') || role.includes('database') || role.includes('qa') || role.includes('kiểm thử')));
        item.style.display = matches ? '' : 'none';
      });
    }
    const mobileToggle = document.querySelector('.home-sidebar-toggle');
    const sidebar = document.getElementById('homeSidebar');
    const collapseToggle = document.querySelector('.home-sidebar-collapse');
    const reopenToggle = document.getElementById('homeSidebarReopen');
    function setSidebarCollapsed(collapsed, persist) {
      document.body.classList.toggle('home-sidebar-collapsed', collapsed);
      collapseToggle.setAttribute('aria-expanded', collapsed ? 'false' : 'true');
      collapseToggle.setAttribute('aria-label', collapsed ? 'Mở thanh bên' : 'Thu gọn thanh bên');
      collapseToggle.title = collapsed ? 'Mở thanh bên' : 'Thu gọn thanh bên';
      collapseToggle.innerHTML = collapsed ? '<i class="bi bi-layout-sidebar"></i>' : '<i class="bi bi-layout-sidebar-inset"></i>';
      reopenToggle.hidden = !collapsed;
      if (persist) {
        try { localStorage.setItem('webMvcSidebarCollapsed', collapsed ? 'true' : 'false'); } catch (error) {}
      }
    }
    let sidebarStartsCollapsed = false;
    try { sidebarStartsCollapsed = window.innerWidth > 991 && localStorage.getItem('webMvcSidebarCollapsed') === 'true'; } catch (error) {}
    setSidebarCollapsed(sidebarStartsCollapsed, false);
    collapseToggle.addEventListener('click', function () { setSidebarCollapsed(true, true); });
    reopenToggle.addEventListener('click', function () { setSidebarCollapsed(false, true); });
    mobileToggle.addEventListener('click', function () {
      const open = sidebar.classList.toggle('is-open');
      mobileToggle.setAttribute('aria-expanded', open ? 'true' : 'false');
      mobileToggle.querySelector('i').className = open ? 'bi bi-x-lg' : 'bi bi-list';
    });
    const themeToggle = document.querySelector('.home-sidebar-theme-toggle');
    const syncThemeToggle = function () {
      const dark = document.body.classList.contains('home-dark');
      themeToggle.innerHTML = dark ? '<i class="bi bi-sun"></i>' : '<i class="bi bi-moon"></i>';
      themeToggle.setAttribute('aria-pressed', dark ? 'true' : 'false');
    };
    syncThemeToggle();
    themeToggle.addEventListener('click', function () {
      const dark = !document.body.classList.contains('home-dark');
      document.body.classList.toggle('home-dark', dark);
      document.body.classList.toggle('theme-dark', dark);
      try { localStorage.setItem('webMvcTheme', dark ? 'dark' : 'light'); } catch (error) {}
      syncThemeToggle();
      try { contentFrame.contentDocument.body.classList.toggle('theme-dark', dark); } catch (error) {}
    });
    window.addEventListener('storage', function (event) {
      if (event.key !== 'webMvcTheme') return;
      const dark = event.newValue === 'dark';
      document.body.classList.toggle('home-dark', dark);
      document.body.classList.toggle('theme-dark', dark);
      syncThemeToggle();
    });

    const homeView = document.getElementById('homeDashboardView');
    const contentFrame = document.getElementById('homeContentFrame');
    const sidebarLinks = Array.from(document.querySelectorAll('.home-sidebar-link[href]'));
    function setActiveSidebarLink(link) {
      sidebarLinks.forEach(function (item) { item.classList.toggle('active', item === link); });
    }
    function showHomeView(hash) {
      contentFrame.hidden = true;
      homeView.hidden = false;
      setActiveSidebarLink(document.querySelector('.home-sidebar-link[href="HomeServlet"]'));
      sidebar.classList.remove('is-open');
      mobileToggle.setAttribute('aria-expanded', 'false');
      mobileToggle.querySelector('i').className = 'bi bi-list';
      if (hash) {
        const target = document.querySelector(hash);
        if (target) requestAnimationFrame(function () {
          target.scrollIntoView({ behavior: 'smooth', block: 'start' });
        });
      } else {
        window.scrollTo({ top: 0, behavior: 'smooth' });
      }
    }
    function openInContentFrame(url, link) {
      homeView.hidden = true;
      contentFrame.hidden = false;
      setActiveSidebarLink(link || null);
      if (contentFrame.src !== url) contentFrame.src = url;
      else contentFrame.contentWindow.location.reload();
      if (document.getElementById('homeSidebar').classList.contains('is-open')) {
        document.getElementById('homeSidebar').classList.remove('is-open');
        mobileToggle.setAttribute('aria-expanded', 'false');
        mobileToggle.querySelector('i').className = 'bi bi-list';
      }
    }
    document.querySelectorAll('.home-sidebar-link[target="homeContentFrame"]').forEach(function (link) {
      link.addEventListener('click', function (event) {
        event.preventDefault();
        openInContentFrame(link.href, link);
      });
    });
    document.querySelector('.home-sidebar-link[href="HomeServlet"]').addEventListener('click', function (event) {
      event.preventDefault();
      showHomeView('');
    });
    document.querySelector('.home-sidebar-brand').addEventListener('click', function (event) {
      event.preventDefault();
      showHomeView('');
    });
    document.querySelector('.home-main').addEventListener('click', function (event) {
      const link = event.target.closest('a[href]');
      if (!link || link.target === '_blank' || link.href.startsWith('mailto:') || link.href.startsWith('tel:')) return;
      const url = new URL(link.href, window.location.href);
      if (url.origin !== window.location.origin || link.hash && !/Servlet/.test(url.pathname)) return;
      if (url.pathname.endsWith('/HomeServlet') || url.pathname.endsWith('/')) return;
      event.preventDefault();
      openInContentFrame(url.href, null);
    });
    contentFrame.addEventListener('load', function () {
      try {
        const frameDocument = contentFrame.contentDocument;
        if (!frameDocument || !frameDocument.body) return;
        if (frameDocument.body.classList.contains('home-page')) {
          window.location.reload();
          return;
        }
        frameDocument.body.classList.add('home-embedded-view');
        frameDocument.addEventListener('click', function (event) {
          const link = event.target.closest('a[href]');
          if (!link || link.target === '_blank') return;
          const url = new URL(link.href, frameDocument.location.href);
          if (url.origin === window.location.origin && (url.pathname.endsWith('/HomeServlet') || url.hash === '#member-section')) {
            event.preventDefault();
            showHomeView(url.hash === '#member-section' ? '#member-section' : '');
          }
        }, true);
      } catch (error) {}
    });
  </script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
