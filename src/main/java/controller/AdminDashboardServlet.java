package controller;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
//import jakarta.servlet.RequestDispatcher;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.HttpSession;
import model.bean.Account;
import model.bo.AccountBO;
import model.bo.GroupInfoBO;
import model.bo.MemberBO;

@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userAccount") == null) {
            response.sendRedirect("LoginServlet");
            return;
        }

        Account userAccount = (Account) session.getAttribute("userAccount");
        if (!userAccount.isAdmin()) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập trang quản trị!");
            return;
        }

        MemberBO memberBO = new MemberBO();
        AccountBO accountBO = new AccountBO();
        GroupInfoBO groupInfoBO = new GroupInfoBO();

        request.setAttribute("totalMembers", memberBO.countTotalMembers());
        request.setAttribute("totalAccounts", accountBO.countTotalAccounts());
        request.setAttribute("lockedAccounts", accountBO.countLockedAccounts());
        request.setAttribute("groupInfo", groupInfoBO.getGroupInfo());

        RequestDispatcher rd = request.getRequestDispatcher("admin-dashboard.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}