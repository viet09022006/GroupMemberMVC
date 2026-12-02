package controller;

import java.io.File;
import java.io.IOException;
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
import model.bean.Member;
import model.bo.MemberBO;

@WebServlet("/ProfileServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userAccount") == null) {
            response.sendRedirect("LoginServlet");
            return;
        }

        Account userAccount = (Account) session.getAttribute("userAccount");
        MemberBO memberBO = new MemberBO();
        Member member = memberBO.getMemberById(userAccount.getMemberId());

        request.setAttribute("member", member);
        RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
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
        MemberBO memberBO = new MemberBO();
        Member currentMember = memberBO.getMemberById(userAccount.getMemberId());

        // Xử lý upload ảnh đại diện từ máy tính
        String avatarPath = (currentMember != null) ? currentMember.getAvatar() : "default-avatar.png";
        try {
            Part filePart = request.getPart("avatarFile");
            if (filePart != null && filePart.getSize() > 0) {
                String submittedFileName = filePart.getSubmittedFileName();
                if (submittedFileName != null && !submittedFileName.trim().isEmpty()) {
                    String ext = "";
                    int dotIdx = submittedFileName.lastIndexOf('.');
                    if (dotIdx >= 0) {
                        ext = submittedFileName.substring(dotIdx).toLowerCase();
                    }
                    String newFileName = "avatar_" + userAccount.getMemberId() + "_" + System.currentTimeMillis() + ext;

                    String uploadDir = request.getServletContext().getRealPath("/uploads/avatars");
                    File dir = new File(uploadDir);
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }
                    filePart.write(uploadDir + File.separator + newFileName);
                    avatarPath = "uploads/avatars/" + newFileName;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        Member m = new Member();
        m.setMemberId(userAccount.getMemberId()); // Tuyệt đối lấy từ Session
        m.setFullName(request.getParameter("fullName"));
        m.setAvatar(avatarPath);
        m.setJobRole(request.getParameter("jobRole"));
        m.setBio(request.getParameter("bio"));
        m.setAddress(request.getParameter("address"));
        m.setEmail(request.getParameter("email"));

        // 3 Mức độ hiển thị
        String emailPriv = request.getParameter("emailPrivacy");
        m.setEmailPrivacy(emailPriv != null ? emailPriv : "PUBLIC");

        m.setPhone(request.getParameter("phone"));
        String phonePriv = request.getParameter("phonePrivacy");
        m.setPhonePrivacy(phonePriv != null ? phonePriv : "PRIVATE");

        boolean success = memberBO.updateMemberByUser(m);
        if (success) {
            request.setAttribute("successMessage", "Cập nhật hồ sơ cá nhân và quyền riêng tư thành công!");
            Member updated = memberBO.getMemberById(userAccount.getMemberId());
            session.setAttribute("userMember", updated);
            request.setAttribute("member", updated);
        } else {
            request.setAttribute("errorMessage", "Không thể cập nhật hồ sơ, vui lòng kiểm tra lại thông tin!");
            request.setAttribute("member", m);
        }

        RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
        rd.forward(request, response);
    }
}