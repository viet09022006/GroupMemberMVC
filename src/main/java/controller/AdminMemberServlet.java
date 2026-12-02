package controller;

import java.io.File;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import model.bean.Account;
import model.bean.GroupInfo;
import model.bean.Member;
import model.bo.GroupInfoBO;
import model.bo.MemberBO;

@WebServlet("/AdminMemberServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class AdminMemberServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userAccount") == null) {
            response.sendRedirect("LoginServlet");
            return;
        }

        Account userAccount = (Account) session.getAttribute("userAccount");
        if (!userAccount.isAdmin()) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền quản trị thành viên!");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "list";

        MemberBO memberBO = new MemberBO();

        switch (action) {
            case "delete":
                int deleteId = Integer.parseInt(request.getParameter("id"));
                String delResult = memberBO.deleteMember(deleteId, userAccount);
                if ("SUCCESS".equals(delResult)) {
                    response.sendRedirect("HomeServlet?msg=deleted");
                } else {
                    request.setAttribute("errorMessage", delResult);
                    listMembers(request, response, memberBO);
                }
                break;

            case "edit":
                int editId = Integer.parseInt(request.getParameter("id"));
                Member editMember = memberBO.getMemberById(editId);
                request.setAttribute("member", editMember);
                RequestDispatcher rdEdit = request.getRequestDispatcher("admin-member-form.jsp");
                rdEdit.forward(request, response);
                break;

            case "add":
                RequestDispatcher rdAdd = request.getRequestDispatcher("admin-member-form.jsp");
                rdAdd.forward(request, response);
                break;

            case "list":
            default:
                listMembers(request, response, memberBO);
                break;
        }
    }

    private void listMembers(HttpServletRequest request, HttpServletResponse response, MemberBO memberBO)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        List<Member> list;
        if (keyword != null && !keyword.trim().isEmpty()) {
            list = memberBO.searchMembers(keyword);
            request.setAttribute("keyword", keyword.trim());
        } else {
            list = memberBO.getAllActiveMembers();
        }
        request.setAttribute("memberList", list);
        RequestDispatcher rd = request.getRequestDispatcher("admin-members.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userAccount") == null) {
            response.sendRedirect("LoginServlet");
            return;
        }

        Account userAccount = (Account) session.getAttribute("userAccount");
        if (!userAccount.isAdmin()) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Không có quyền thực hiện thao tác!");
            return;
        }

        String action = request.getParameter("action");
        MemberBO memberBO = new MemberBO();

        if ("insert".equals(action)) {
            String avatarPath = "default-avatar.png";
            try {
                Part filePart = request.getPart("avatarFile");
                if (filePart != null && filePart.getSize() > 0) {
                    String submittedFileName = filePart.getSubmittedFileName();
                    if (submittedFileName != null && !submittedFileName.trim().isEmpty()) {
                        String ext = "";
                        int dotIdx = submittedFileName.lastIndexOf('.');
                        if (dotIdx >= 0) ext = submittedFileName.substring(dotIdx).toLowerCase();
                        String newFileName = "avatar_" + System.currentTimeMillis() + ext;
                        String uploadDir = request.getServletContext().getRealPath("/uploads/avatars");
                        File dir = new File(uploadDir);
                        if (!dir.exists()) dir.mkdirs();
                        filePart.write(uploadDir + File.separator + newFileName);
                        avatarPath = "uploads/avatars/" + newFileName;
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            Member m = new Member();
            m.setFullName(request.getParameter("fullName"));
            m.setAvatar(avatarPath);
            m.setPosition(request.getParameter("position"));
            m.setJobRole(request.getParameter("jobRole"));
            m.setBio(request.getParameter("bio"));
            m.setAddress(request.getParameter("address"));
            m.setEmail(request.getParameter("email"));

            String emailPriv = request.getParameter("emailPrivacy");
            m.setEmailPrivacy(emailPriv != null ? emailPriv : "PUBLIC");

            m.setPhone(request.getParameter("phone"));
            String phonePriv = request.getParameter("phonePrivacy");
            m.setPhonePrivacy(phonePriv != null ? phonePriv : "PRIVATE");

            int newId = memberBO.addMember(m);
            if (newId > 0) {
                response.sendRedirect("HomeServlet?msg=created");
            } else {
                request.setAttribute("errorMessage", "Không thể thêm thành viên mới!");
                request.setAttribute("member", m);
                RequestDispatcher rd = request.getRequestDispatcher("admin-member-form.jsp");
                rd.forward(request, response);
            }
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("memberId"));
            Member oldMember = memberBO.getMemberById(id);
            String avatarPath = (oldMember != null) ? oldMember.getAvatar() : "default-avatar.png";

            try {
                Part filePart = request.getPart("avatarFile");
                if (filePart != null && filePart.getSize() > 0) {
                    String submittedFileName = filePart.getSubmittedFileName();
                    if (submittedFileName != null && !submittedFileName.trim().isEmpty()) {
                        String ext = "";
                        int dotIdx = submittedFileName.lastIndexOf('.');
                        if (dotIdx >= 0) ext = submittedFileName.substring(dotIdx).toLowerCase();
                        String newFileName = "avatar_" + id + "_" + System.currentTimeMillis() + ext;
                        String uploadDir = request.getServletContext().getRealPath("/uploads/avatars");
                        File dir = new File(uploadDir);
                        if (!dir.exists()) dir.mkdirs();
                        filePart.write(uploadDir + File.separator + newFileName);
                        avatarPath = "uploads/avatars/" + newFileName;
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            Member m = new Member();
            m.setMemberId(id);
            m.setFullName(request.getParameter("fullName"));
            m.setAvatar(avatarPath);
            m.setPosition(request.getParameter("position"));
            m.setJobRole(request.getParameter("jobRole"));
            m.setBio(request.getParameter("bio"));
            m.setAddress(request.getParameter("address"));
            m.setEmail(request.getParameter("email"));

            String emailPriv = request.getParameter("emailPrivacy");
            m.setEmailPrivacy(emailPriv != null ? emailPriv : "PUBLIC");

            m.setPhone(request.getParameter("phone"));
            String phonePriv = request.getParameter("phonePrivacy");
            m.setPhonePrivacy(phonePriv != null ? phonePriv : "PRIVATE");

            boolean ok = memberBO.updateMemberByAdmin(m);
            if (ok) {
                response.sendRedirect("HomeServlet?msg=updated");
            } else {
                request.setAttribute("errorMessage", "Cập nhật thành viên thất bại!");
                request.setAttribute("member", m);
                RequestDispatcher rd = request.getRequestDispatcher("admin-member-form.jsp");
                rd.forward(request, response);
            }
        } else if ("update_group_info".equals(action)) {
            GroupInfoBO groupInfoBO = new GroupInfoBO();
            GroupInfo gi = new GroupInfo();
            gi.setId(1);
            gi.setGroupName(request.getParameter("groupName"));
            gi.setGoal(request.getParameter("goal"));
            gi.setField(request.getParameter("field"));
            gi.setProjectDescription(request.getParameter("projectDescription"));
            if (groupInfoBO.updateGroupInfo(gi)) {
                response.sendRedirect("HomeServlet?msg=info_updated");
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Không thể cập nhật thông tin nhóm. Vui lòng kiểm tra dữ liệu và thử lại.");
            }
        }
    }
}
