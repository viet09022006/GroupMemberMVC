<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.bean.Member, model.bean.Account" %>
<%
    List<Member> list = (List<Member>) request.getAttribute("memberList");
    String error = (String) request.getAttribute("errorMessage");
    String msg = request.getParameter("msg");
    String keyword = (String) request.getAttribute("keyword");
    Account currentAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;
    Member currentMember = (session != null) ? (Member) session.getAttribute("userMember") : null;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Quản Lý Thành Viên - Web MVC</title>
  <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/assets/images/favicon.svg">
  
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <link href="<%= request.getContextPath() %>/assets/css/app-theme.css?v=20261201-21" rel="stylesheet">
</head>
<body>

  <%@ include file="common/sidebar.jsp" %>

  <main class="main-wrapper">
    <%@ include file="common/admin-topbar.jsp" %>
    <header class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <div class="page-eyebrow">ADMIN / THÀNH VIÊN</div>
        <h3 class="fw-extrabold mb-0" style="font-weight: 800;">Quản Lý Thành Viên Nhóm</h3>
        <p class="text-muted small mb-0">Thêm, sửa, xóa mềm và phân công chức vụ cho các thành viên</p>
      </div>

      <a href="AdminMemberServlet?action=add" class="btn btn-primary rounded-pill px-4 fw-semibold shadow-sm" style="font-size: 13.5px;">
        <i class="bi bi-person-plus-fill me-1"></i>Thêm Thành Viên Mới
      </a>
    </header>

    <% if (error != null) { %>
      <div class="alert alert-danger shadow-sm rounded-4 mb-4 d-flex align-items-center gap-2">
        <i class="bi bi-exclamation-triangle-fill fs-5"></i>
        <span><%= error %></span>
      </div>
    <% } %>

    <% if ("deleted".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Đã xóa mềm thành viên và tự động khóa tài khoản liên kết!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } else if ("created".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Thêm hồ sơ thành viên mới thành công! Bạn có thể cấp tài khoản cho thành viên này.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } else if ("updated".equals(msg)) { %>
      <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-4 mb-4" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i>Cập nhật thông tin thành viên thành công!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } %>

    <div class="card-dashboard-3d">
      <div class="p-4 border-bottom d-flex justify-content-between align-items-center">
        <span class="fw-bold text-dark">Tổng số: <%= list != null ? list.size() : 0 %> thành viên</span>
        
        <form class="d-flex" action="AdminMemberServlet" method="GET">
          <input type="hidden" name="action" value="list">
          <div class="input-group" style="width: 280px;">
            <input type="text" name="keyword" class="form-control rounded-start-pill px-3 py-1.5" style="font-size: 13px;" placeholder="Tìm tên/chức vụ..." value="<%= keyword != null ? keyword : "" %>">
            <button class="btn btn-outline-secondary rounded-end-pill px-3" type="submit"><i class="bi bi-search"></i></button>
          </div>
        </form>
      </div>

      <div class="table-responsive">
        <table class="table table-modern align-middle mb-0">
          <thead>
            <tr>
              <th class="ps-4" style="width: 70px;">ID</th>
              <th>Thành Viên</th>
              <th>Chức Vụ (Position)</th>
              <th>Công Việc Phụ Trách</th>
              <th>Email</th>
              <th>Điện Thoại</th>
              <th class="text-center" style="width: 140px;">Hành Động</th>
            </tr>
          </thead>
          <tbody>
            <% if (list != null && !list.isEmpty()) { 
                for (Member m : list) {
                    String avt = m.getAvatar();
                    String avtUrl = null;
                    if (avt != null && !avt.trim().isEmpty() && !"default-avatar.png".equals(avt)) {
                        if (avt.startsWith("http://") || avt.startsWith("https://")) {
                            avtUrl = avt;
                        } else {
                            avtUrl = request.getContextPath() + "/" + avt;
                        }
                    }
            %>
              <tr>
                <td class="ps-4 fw-bold text-muted"><%= m.getMemberId() %></td>
                <td>
                  <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle overflow-hidden border shadow-sm" style="width: 42px; height: 42px; background: #e2e8f0; flex-shrink: 0;">
                      <% if (avtUrl != null) { %>
                        <img src="<%= avtUrl %>" alt="<%= m.getFullName() %>" class="w-100 h-100" style="object-fit: cover;" onerror="this.onerror=null; this.parentElement.innerHTML='<div class=\'w-100 h-100 bg-primary text-white d-flex align-items-center justify-content-center fw-bold\'>' + '<%= m.getFullName().substring(0, 1) %>' + '</div>';">
                      <% } else { %>
                        <div class="w-100 h-100 bg-primary text-white d-flex align-items-center justify-content-center fw-bold">
                          <%= m.getFullName().substring(0, 1) %>
                        </div>
                      <% } %>
                    </div>
                    <div>
                      <a href="MemberDetailServlet?id=<%= m.getMemberId() %>" class="text-decoration-none fw-bold text-dark d-block">
                        <%= m.getFullName() %>
                      </a>
                    </div>
                  </div>
                </td>
                <td>
                  <span class="badge <%= "Trưởng nhóm".equalsIgnoreCase(m.getPosition()) ? "bg-danger" : "bg-primary" %> rounded-pill px-3 py-1.5" style="font-size: 11.5px;">
                    <%= m.getPosition() %>
                  </span>
                </td>
                <td class="small fw-semibold text-secondary"><%= m.getJobRole() %></td>
                <td class="small">
                  <span><%= m.getEmail() != null ? m.getEmail() : "-" %></span>
                  <% if ("PRIVATE".equalsIgnoreCase(m.getEmailPrivacy())) { %>
                    <span class="badge bg-secondary-subtle text-secondary ms-1" title="Riêng tư"><i class="bi bi-lock-fill"></i></span>
                  <% } else if ("MEMBERS".equalsIgnoreCase(m.getEmailPrivacy())) { %>
                    <span class="badge bg-info-subtle text-info ms-1" title="Chỉ thành viên"><i class="bi bi-people-fill"></i></span>
                  <% } else { %>
                    <span class="badge bg-success-subtle text-success ms-1" title="Công khai"><i class="bi bi-globe"></i></span>
                  <% } %>
                </td>
                <td class="small">
                  <span><%= m.getPhone() != null ? m.getPhone() : "-" %></span>
                  <% if ("PRIVATE".equalsIgnoreCase(m.getPhonePrivacy())) { %>
                    <span class="badge bg-secondary-subtle text-secondary ms-1" title="Riêng tư"><i class="bi bi-lock-fill"></i></span>
                  <% } else if ("MEMBERS".equalsIgnoreCase(m.getPhonePrivacy())) { %>
                    <span class="badge bg-info-subtle text-info ms-1" title="Chỉ thành viên"><i class="bi bi-people-fill"></i></span>
                  <% } else { %>
                    <span class="badge bg-success-subtle text-success ms-1" title="Công khai"><i class="bi bi-globe"></i></span>
                  <% } %>
                </td>
                <td class="text-center">
                  <a href="AdminMemberServlet?action=edit&id=<%= m.getMemberId() %>" class="btn btn-sm btn-outline-primary rounded-circle me-1" style="width: 32px; height: 32px;" title="Chỉnh sửa">
                    <i class="bi bi-pencil-fill"></i>
                  </a>
                  <a href="AdminMemberServlet?action=delete&id=<%= m.getMemberId() %>" 
                     class="btn btn-sm btn-outline-danger rounded-circle" 
                     style="width: 32px; height: 32px;"
                     title="Xóa thành viên"
                     onclick="return confirm('Bạn có chắc muốn xóa thành viên [<%= m.getFullName() %>]?\nTài khoản liên kết sẽ tự động bị khóa!');">
                    <i class="bi bi-trash-fill"></i>
                  </a>
                </td>
              </tr>
            <% 
                }
              } else { 
            %>
              <tr>
                <td colspan="7" class="text-center py-5 text-muted">Không tìm thấy thành viên nào.</td>
              </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
