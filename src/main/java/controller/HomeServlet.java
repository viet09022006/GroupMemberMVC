package controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.GroupInfo;
import model.bean.Member;
import model.bo.GroupInfoBO;
import model.bo.MemberBO;

@WebServlet(urlPatterns = {"/HomeServlet", "/home", ""})
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        GroupInfoBO groupInfoBO = new GroupInfoBO();
        MemberBO memberBO = new MemberBO();

        GroupInfo groupInfo = groupInfoBO.getGroupInfo();

        String keyword = request.getParameter("keyword");
        List<Member> memberList;
        if (keyword != null && !keyword.trim().isEmpty()) {
            memberList = memberBO.searchMembers(keyword);
            request.setAttribute("searchKeyword", keyword.trim());
        } else {
            memberList = memberBO.getAllActiveMembers();
        }

        request.setAttribute("groupInfo", groupInfo);
        request.setAttribute("memberList", memberList);

        RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}