package controller;

import java.io.IOException;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.Account;
import model.bo.AccountBO;

@WebFilter("/*")
public class SessionAccountFilter implements Filter {
    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        HttpSession session = request.getSession(false);
        Account saved = session == null ? null : (Account) session.getAttribute("userAccount");
        if (saved != null) {
            Account current = new AccountBO().getAccountById(saved.getAccountId());
            if (current == null || current.isLocked()) {
                session.invalidate();
                saved = null;
            } else {
                session.setAttribute("userAccount", current);
                saved = current;
            }
        }
        String path = request.getServletPath();
        if (path.startsWith("/admin-") && path.endsWith(".jsp")) {
            if (saved == null) {
                response.sendRedirect(request.getContextPath() + "/LoginServlet");
                return;
            }
            if (!saved.isAdmin()) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
        }
        chain.doFilter(req, res);
    }
}
