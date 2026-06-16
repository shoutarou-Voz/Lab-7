package servlet;

import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet({"/account/sign-in", "/account/sign-out"})
public class AccountServlet extends HttpServlet {

    private final UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getServletPath();
        if ("/account/sign-out".equals(action)) {
            var session = req.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect(req.getContextPath() + "/home/index");
            return;
        }

        req.getRequestDispatcher("/WEB-INF/views/account/sign-in.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String id = req.getParameter("username");
        String pw = req.getParameter("password");
        String returnUrl = req.getParameter("returnUrl");

        try {
            User user = dao.authenticate(id, pw);
            if (user == null) {
                req.setAttribute("message", "Sai tên đăng nhập hoặc mật khẩu!");
                req.getRequestDispatcher("/WEB-INF/views/account/sign-in.jsp").forward(req, resp);
                return;
            }

            req.getSession().setAttribute("user", user);
            if (isSafeReturnUrl(req, returnUrl)) {
                resp.sendRedirect(returnUrl);
            } else {
                resp.sendRedirect(req.getContextPath() + "/home/index");
            }
        } catch (Exception e) {
            req.setAttribute("message", "Đăng nhập thất bại!");
            req.getRequestDispatcher("/WEB-INF/views/account/sign-in.jsp").forward(req, resp);
        }
    }

    private boolean isSafeReturnUrl(HttpServletRequest req, String returnUrl) {
        return returnUrl != null
                && !returnUrl.isBlank()
                && returnUrl.startsWith(req.getContextPath() + "/");
    }
}
