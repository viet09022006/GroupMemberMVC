package controller;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.bean.Account;
import model.bean.Member;
import model.bo.AccountBO;
import model.bo.MemberBO;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("userAccount") != null) {
            response.sendRedirect("HomeServlet");
            return;
        }
        RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String u = request.getParameter("username");
        String p = request.getParameter("password");

        AccountBO accountBO = new AccountBO();
        String result = accountBO.checkLogin(u, p);

        if ("SUCCESS".equals(result)) {
            Account acc = accountBO.getAccountByUsername(u);
            MemberBO memberBO = new MemberBO();
            Member member = memberBO.getMemberById(acc.getMemberId());

            HttpSession session = request.getSession();
            session.setAttribute("userAccount", acc);
            session.setAttribute("userMember", member);

            // Cả Admin và Thành viên sau khi đăng nhập đều ở lại giao diện chính sống động này!
            response.sendRedirect("HomeServlet");
        } else {
            request.setAttribute("errorMessage", result);
            request.setAttribute("username", u);
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
        }
    }
}
