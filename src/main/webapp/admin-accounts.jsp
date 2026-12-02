<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.bean.Account, model.bean.Member" %>
<%
    List<Account> accountList = (List<Account>) request.getAttribute("accountList");
    List<Member> membersWithoutAccount = (List<Member>) request.getAttribute("membersWithoutAccount");
    String error = (String) request.getAttribute("errorMessage");
    String msg = request.getParameter("msg");
    Account currentAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member currentMember = (session != null) ? (Member) session.getAttribute("userMember") : null;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Quản Lý Tài Khoản - Web MVC</title>
  <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/assets/images/favicon.svg">
  
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="<%= request.getContextPath() %>/assets/css/app-theme.css?v=20261201-21" rel="stylesheet">
</head>
<body class="admin-accounts-page">

  <%@ include file="common/sidebar.jsp" %>

  <main class="main-wrapper">
    <%@ include file="common/admin-topbar.jsp" %>
    <header class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <div class="page-eyebrow">ADMIN / TÀI KHOẢN</div>
        <h3 class="fw-extrabold mb-0" style="font-weight: 800;">Quản Lý Tài Khoản Người Dùng</h3>
        <p class="text-muted small mb-0">Cấp tài khoản mới cho thành viên, phân quyền (USER/ADMIN) và kiểm soát đăng nhập</p>
      </div>
    </header>

    <% if (error != null) { %>
      <div class="alert alert-danger shadow-sm rounded-4 mb-4 d-flex align-items-center gap-2">
        <i class="bi bi-exclamation-triangle-fill fs-5"></i>
        <span><%= error %></span>
      </div>
    <% } %>

    <% if ("created".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Cấp tài khoản mới cho thành viên thành công!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } else if ("reset_ok".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Đã đặt lại mật khẩu cho tài khoản thành công!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } %>

    <!-- Card Cấp tài khoản mới -->
    <div class="card-dashboard-3d p-4 mb-4">
      <h5 class="fw-bold text-primary mb-3">
        <i class="bi bi-person-plus-fill me-2"></i>Cấp Tài Khoản Mới Cho Thành Viên
      </h5>
      <% if (membersWithoutAccount != null && !membersWithoutAccount.isEmpty()) { %>
        <form action="AdminAccountServlet" method="POST" class="row g-3 align-items-end">
          <input type="hidden" name="action" value="create">
          
          <div class="col-md-3">
            <label class="form-label fw-bold small text-secondary">Chọn thành viên <span class="text-danger">*</span></label>
            <select name="memberId" class="form-select rounded-pill px-3 py-2" required>
              <option value="">-- Chọn thành viên --</option>
              <% for (Member mb : membersWithoutAccount) { %>
                <option value="<%= mb.getMemberId() %>"><%= mb.getFullName() %> (<%= mb.getPosition() %>)</option>
              <% } %>
            </select>
          </div>

          <div class="col-md-3">
            <label class="form-label fw-bold small text-secondary">Tên đăng nhập (Username) <span class="text-danger">*</span></label>
            <input type="text" name="username" class="form-control rounded-pill px-3 py-2" required placeholder="Tối thiểu 3 ký tự...">
          </div>

          <div class="col-md-3">
            <label class="form-label fw-bold small text-secondary">Mật khẩu khởi tạo <span class="text-danger">*</span></label>
            <input type="password" name="password" class="form-control rounded-pill px-3 py-2" required minlength="6" placeholder="Tối thiểu 6 ký tự...">
          </div>

          <div class="col-md-2">
            <label class="form-label fw-bold small text-secondary">Quyền hạn</label>
            <select name="role" class="form-select rounded-pill px-3 py-2">
              <option value="USER" selected>USER (Thành viên)</option>
              <option value="ADMIN">ADMIN (Quản trị)</option>
            </select>
          </div>

          <div class="col-md-1">
            <button type="submit" class="btn btn-primary rounded-pill w-100 py-2 fw-bold shadow">
              <i class="bi bi-key-fill"></i>
            </button>
          </div>
        </form>
      <% } else { %>
        <div class="p-3 bg-light rounded-4 text-muted small border">
          <i class="bi bi-check-circle-fill text-success me-1"></i>Tất cả các thành viên trong nhóm hiện tại đều đã được cấp tài khoản đăng nhập.
        </div>
      <% } %>
    </div>

    <!-- Danh sách tài khoản -->
    <div class="card-dashboard-3d">
      <div class="p-4 border-bottom d-flex flex-wrap justify-content-between align-items-center gap-3">
        <div><h5 class="fw-bold text-dark mb-1">Danh Sách Tài Khoản</h5><small class="text-muted">Quản lý quyền truy cập và trạng thái đăng nhập</small></div>
        <div class="account-list-filters">
          <label class="account-search"><i class="bi bi-search"></i><input id="accountSearch" type="search" placeholder="Tìm tên đăng nhập hoặc thành viên..." aria-label="Tìm tài khoản"></label>
          <select id="accountStateFilter" class="form-select" aria-label="Lọc trạng thái tài khoản"><option value="all">Tất cả trạng thái</option><option value="active">Đang hoạt động</option><option value="locked">Đã khóa</option></select>
          <select id="accountRoleFilter" class="form-select" aria-label="Lọc quyền tài khoản"><option value="all">Tất cả quyền</option><option value="ADMIN">ADMIN</option><option value="USER">USER</option></select>
        </div>
      </div>

      <div class="table-responsive">
        <table class="table table-modern align-middle mb-0">
          <thead>
            <tr>
              <th class="ps-4" style="width: 70px;">ID</th>
              <th>Tên Đăng Nhập</th>
              <th>Chủ Sở Hữu</th>
              <th>Chức Vụ</th>
              <th>Quyền Hạn (Role)</th>
              <th>Trạng Thái</th>
              <th class="text-center" style="width: 260px;">Hành Động</th>
            </tr>
          </thead>
          <tbody>
            <% if (accountList != null && !accountList.isEmpty()) { 
                for (Account acc : accountList) {
            %>
              <tr data-account-role="<%= acc.getRole() %>" data-account-state="<%= acc.isLocked() ? "locked" : "active" %>">
                <td class="ps-4 fw-bold text-muted"><%= acc.getAccountId() %></td>
                <td class="fw-bold text-dark"><%= acc.getUsername() %></td>
                <td class="fw-semibold"><%= acc.getMemberName() != null ? acc.getMemberName() : "-" %></td>
                <td><span class="badge bg-light text-secondary border rounded-pill px-3 py-1"><%= acc.getMemberPosition() != null ? acc.getMemberPosition() : "-" %></span></td>
                <td>
                  <span class="badge <%= acc.isAdmin() ? "bg-danger" : "bg-primary" %> rounded-pill px-3 py-1.5" style="font-size: 11px;">
                    <%= acc.getRole() %>
                  </span>
                </td>
                <td>
                  <% if (acc.isLocked()) { %>
                    <span class="badge bg-danger rounded-pill px-3 py-1.5" style="font-size: 11px;"><i class="bi bi-lock-fill me-1"></i>BỊ KHÓA</span>
                  <% } else { %>
                    <span class="badge bg-success rounded-pill px-3 py-1.5" style="font-size: 11px;"><i class="bi bi-check-circle-fill me-1"></i>HOẠT ĐỘNG</span>
                  <% } %>
                </td>
                <td class="text-center">
                  <!-- Đổi Role -->
                  <% if (acc.isAdmin()) { %>
                    <a href="AdminAccountServlet?action=change_role&id=<%= acc.getAccountId() %>&role=USER" 
                       class="btn btn-sm btn-outline-secondary rounded-pill px-3 py-1 me-1" 
                       style="font-size: 12px;"
                       onclick="return confirm('Chuyển tài khoản [<%= acc.getUsername() %>] thành USER?');">
                      Hạ User
                    </a>
                  <% } else { %>
                    <a href="AdminAccountServlet?action=change_role&id=<%= acc.getAccountId() %>&role=ADMIN" 
                       class="btn btn-sm btn-outline-warning rounded-pill px-3 py-1 me-1" 
                       style="font-size: 12px;"
                       onclick="return confirm('Cấp quyền ADMIN cho tài khoản [<%= acc.getUsername() %>]?');">
                      Lên Admin
                    </a>
                  <% } %>

                  <!-- Khóa / Mở Khóa -->
                  <% if (acc.isLocked()) { %>
                    <a href="AdminAccountServlet?action=toggle_status&id=<%= acc.getAccountId() %>" 
                       class="btn btn-sm btn-outline-success rounded-circle me-1" 
                       style="width: 32px; height: 32px;"
                       title="Mở khóa tài khoản"
                       onclick="return confirm('Mở khóa tài khoản [<%= acc.getUsername() %>]?');">
                      <i class="bi bi-unlock-fill"></i>
                    </a>
                  <% } else { %>
                    <a href="AdminAccountServlet?action=toggle_status&id=<%= acc.getAccountId() %>" 
                       class="btn btn-sm btn-outline-danger rounded-circle me-1" 
                       style="width: 32px; height: 32px;"
                       title="Khóa tài khoản"
                       onclick="return confirm('Khóa tài khoản [<%= acc.getUsername() %>]? Người dùng sẽ bị chặn đăng nhập!');">
                      <i class="bi bi-lock-fill"></i>
                    </a>
                  <% } %>

                  <!-- Reset Password -->
                  <button type="button" class="btn btn-sm btn-outline-dark rounded-circle" 
                          style="width: 32px; height: 32px;"
                          data-bs-toggle="modal" 
                          data-bs-target="#resetModal<%= acc.getAccountId() %>"
                          title="Đặt lại mật khẩu">
                    <i class="bi bi-key-fill"></i>
                  </button>

                  <!-- Modal Reset Password -->
                  <div class="modal fade" id="resetModal<%= acc.getAccountId() %>" tabindex="-1">
                    <div class="modal-dialog modal-dialog-centered">
                      <div class="modal-content rounded-4 border-0 shadow">
                        <form action="AdminAccountServlet" method="POST">
                          <input type="hidden" name="action" value="reset_password">
                          <input type="hidden" name="accountId" value="<%= acc.getAccountId() %>">
                          <div class="modal-header border-bottom">
                            <h5 class="modal-title fw-bold">Đặt Lại Mật Khẩu</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                          </div>
                          <div class="modal-body text-start p-4">
                            <p class="text-secondary small mb-3">Đặt mật khẩu mới cho tài khoản: <strong class="text-dark"><%= acc.getUsername() %></strong></p>
                            <label class="form-label fw-bold small text-secondary">Mật khẩu mới</label>
                            <input type="password" name="newPassword" class="form-control rounded-pill px-3 py-2" required minlength="6" placeholder="Tối thiểu 6 ký tự...">
                          </div>
                          <div class="modal-footer border-top">
                            <button type="button" class="btn btn-light rounded-pill px-4" data-bs-dismiss="modal">Đóng</button>
                            <button type="submit" class="btn btn-primary rounded-pill px-4 fw-bold">Xác nhận đặt lại</button>
                          </div>
                        </form>
                      </div>
                    </div>
                  </div>

                </td>
              </tr>
            <% 
                }
              } else { 
            %>
              <tr>
                <td colspan="7" class="text-center py-5 text-muted">Không có tài khoản nào.</td>
              </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    (function () {
      const search = document.getElementById('accountSearch');
      const state = document.getElementById('accountStateFilter');
      const role = document.getElementById('accountRoleFilter');
      if (!search || !state || !role) return;
      const rows = Array.from(document.querySelectorAll('.table-modern tbody tr[data-account-role]'));
      function filterAccounts() {
        const keyword = search.value.trim().toLocaleLowerCase('vi');
        rows.forEach(function (row) {
          const matchesText = row.innerText.toLocaleLowerCase('vi').includes(keyword);
          const matchesState = state.value === 'all' || row.dataset.accountState === state.value;
          const matchesRole = role.value === 'all' || row.dataset.accountRole === role.value;
          row.hidden = !(matchesText && matchesState && matchesRole);
        });
      }
      search.addEventListener('input', filterAccounts);
      state.addEventListener('change', filterAccounts);
      role.addEventListener('change', filterAccounts);
    }());
  </script>
</body>
</html>
