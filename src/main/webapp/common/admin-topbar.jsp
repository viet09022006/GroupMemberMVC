<%@ page pageEncoding="UTF-8" %>
<%
	model.bean.Account topbarAccount = (model.bean.Account) session.getAttribute("userAccount");
	model.bean.Member topbarMember = (model.bean.Member) session.getAttribute("userMember");
    String topbarAvatar = topbarMember != null ? topbarMember.getAvatar() : null;
    String topbarName = "Quản trị viên";
    if (topbarMember != null && topbarMember.getFullName() != null && !topbarMember.getFullName().trim().isEmpty()) {
        topbarName = topbarMember.getFullName().trim();
    } else if (topbarAccount != null && topbarAccount.getUsername() != null) {
        topbarName = topbarAccount.getUsername();
    }
    String topbarRole = topbarAccount != null ? topbarAccount.getRole() : null;
    if (topbarRole == null || topbarRole.trim().isEmpty()) {
        topbarRole = "Tài khoản";
    } else if ("ADMIN".equalsIgnoreCase(topbarRole.trim())) {
        topbarRole = "Quản trị viên";
    } else if ("MEMBER".equalsIgnoreCase(topbarRole.trim())) {
        topbarRole = "Thành viên";
    }
    if (topbarAvatar != null && !topbarAvatar.trim().isEmpty() && !topbarAvatar.startsWith("http://") && !topbarAvatar.startsWith("https://")) {
        topbarAvatar = request.getContextPath() + "/" + topbarAvatar;
    }
%>
<div class="admin-topbar">
  <a class="admin-topbar-brand" href="HomeServlet"><img src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-light.png?v=20261201-5" alt="WEB MVC TEAM · DUT" class="theme-logo-light"><img src="<%= request.getContextPath() %>/assets/images/web-mvc-logo-dark.png?v=20261201-5" alt="" aria-hidden="true" class="theme-logo-dark"></a>
  <div class="admin-topbar-user">
    <button class="admin-theme-toggle" type="button" aria-label="Đổi giao diện sáng tối" title="Đổi giao diện"><i class="bi bi-moon"></i></button>
    <span class="admin-topbar-context"><i class="bi bi-shield-check"></i> Khu vực quản trị</span>
    <span class="admin-topbar-divider"></span>
    <% if (topbarAvatar != null) { %>
      <img class="admin-topbar-avatar" src="<%= topbarAvatar %>" alt="Ảnh đại diện">
    <% } else { %>
      <span class="admin-topbar-avatar admin-topbar-placeholder"><i class="bi bi-person-fill"></i></span>
    <% } %>
    <span class="admin-topbar-name"><strong><%= topbarName %></strong><small><%= topbarRole %></small></span>
    <a class="admin-topbar-logout" href="LogoutServlet" title="Đăng xuất" aria-label="Đăng xuất"><i class="bi bi-box-arrow-right"></i></a>
  </div>
</div>
<script>
  (function () {
    if (window.self !== window.top) {
      const embeddedTopbar = document.querySelector('.admin-topbar');
      if (embeddedTopbar) embeddedTopbar.remove();
    }
    const toggle = document.querySelector('.admin-theme-toggle');
    if (!toggle) return;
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
</script>
