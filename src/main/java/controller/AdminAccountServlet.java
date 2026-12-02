package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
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
import model.bean.Member;
import model.bo.AccountBO;
import model.bo.MemberBO;

@WebServlet("/AdminAccountServlet")
public class AdminAccountServlet extends HttpServlet {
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
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền quản trị tài khoản!");
            return;
        }

        String action = request.getParameter("action");
        AccountBO accountBO = new AccountBO();

        if ("toggle_status".equals(action)) {
            int accountId = Integer.parseInt(request.getParameter("id"));
            String result = accountBO.toggleStatus(accountId, userAccount);
            if (!"SUCCESS".equals(result)) {
                request.getSession().setAttribute("flashError", result);
            }
            response.sendRedirect("AdminAccountServlet");
            return;
        } else if ("change_role".equals(action)) {
            int accountId = Integer.parseInt(request.getParameter("id"));
            String newRole = request.getParameter("role");
            String result = accountBO.changeRole(accountId, newRole, userAccount);
            if (!"SUCCESS".equals(result)) {
                request.getSession().setAttribute("flashError", result);
            }
            response.sendRedirect("AdminAccountServlet");
            return;
        }

        listAccounts(request, response, accountBO);
    }

    private void listAccounts(HttpServletRequest request, HttpServletResponse response, AccountBO accountBO)
            throws ServletException, IOException {
        MemberBO memberBO = new MemberBO();
        List<Account> accountList = accountBO.getAllAccounts();
        List<Member> activeMembers = memberBO.getAllActiveMembers();

        // Lọc các thành viên chưa có tài khoản để Admin dễ dàng cấp mới
        List<Member> membersWithoutAccount = new ArrayList<>();
        for (Member m : activeMembers) {
            if (accountBO.getAccountByMemberId(m.getMemberId()) == null) {
                membersWithoutAccount.add(m);
            }
        }

        request.setAttribute("accountList", accountList);
        request.setAttribute("membersWithoutAccount", membersWithoutAccount);

        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("flashError") != null) {
            request.setAttribute("errorMessage", session.getAttribute("flashError"));
            session.removeAttribute("flashError");
        }

        RequestDispatcher rd = request.getRequestDispatcher("admin-accounts.jsp");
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
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Không có quyền thực hiện!");
            return;
        }

        String action = request.getParameter("action");
        AccountBO accountBO = new AccountBO();

        if ("create".equals(action)) {
            String u = request.getParameter("username");
            String p = request.getParameter("password");
            String role = request.getParameter("role");
            int memberId = Integer.parseInt(request.getParameter("memberId"));

            String result = accountBO.createAccount(u, p, role, memberId);
            if ("SUCCESS".equals(result)) {
                response.sendRedirect("AdminAccountServlet?msg=created");
            } else {
                request.setAttribute("errorMessage", result);
                listAccounts(request, response, accountBO);
            }
        } else if ("reset_password".equals(action)) {
            int accountId = Integer.parseInt(request.getParameter("accountId"));
            String newPass = request.getParameter("newPassword");

            String result = accountBO.resetPasswordByAdmin(accountId, newPass);
            if (!"SUCCESS".equals(result)) {
                request.getSession().setAttribute("flashError", result);
                response.sendRedirect("AdminAccountServlet");
                return;
            }
            response.sendRedirect("AdminAccountServlet?msg=reset_ok");
        }
    }
}
