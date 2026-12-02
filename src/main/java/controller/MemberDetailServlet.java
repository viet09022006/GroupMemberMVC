package controller;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.Account;
import model.bean.Member;
import model.bo.MemberBO;

@WebServlet("/MemberDetailServlet")
public class MemberDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect("HomeServlet");
            return;
        }

        try {
            int memberId = Integer.parseInt(idStr);
            HttpSession session = request.getSession(false);
            Account viewerAccount = (session != null) ? (Account) session.getAttribute("userAccount") : null;

            MemberBO memberBO = new MemberBO();
            Member member = memberBO.getMemberForViewer(memberId, viewerAccount);

            if (member == null) {
                request.setAttribute("errorMessage", "Không tìm thấy thông tin thành viên!");
            } else {
                request.setAttribute("member", member);
            }

            RequestDispatcher rd = request.getRequestDispatcher("member-detail.jsp");
            rd.forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect("HomeServlet");
        }
    }
}
