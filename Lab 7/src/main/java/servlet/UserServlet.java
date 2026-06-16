package servlet;

import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/user/*")
public class UserServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String pathInfo = request.getPathInfo();
        if (pathInfo == null || "/".equals(pathInfo) || "/index".equals(pathInfo)) {
            List<User> users = userDAO.findAll();
            request.setAttribute("items", users);
            request.getRequestDispatcher("/WEB-INF/views/user/list.jsp").forward(request, response);
            return;
        }

        if (pathInfo.startsWith("/edit/")) {
            String id = pathInfo.substring("/edit/".length());
            User user = userDAO.findById(id);
            request.setAttribute("form", user);
            request.setAttribute("items", userDAO.findAll());
            request.getRequestDispatcher("/WEB-INF/views/user/list.jsp").forward(request, response);
            return;
        }

        response.sendRedirect(request.getContextPath() + "/user/index");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String pathInfo = request.getPathInfo();
        if (pathInfo == null) {
            pathInfo = "/";
        }

        switch (pathInfo) {
            case "/create": {
                User user = getUserFromRequest(request);
                userDAO.create(user);
                response.sendRedirect(request.getContextPath() + "/user/index");
                break;
            }
            case "/update": {
                User user = getUserFromRequest(request);
                userDAO.update(user);
                response.sendRedirect(request.getContextPath() + "/user/index");
                break;
            }
            case "/delete": {
                String id = request.getParameter("id");
                userDAO.remove(id);
                response.sendRedirect(request.getContextPath() + "/user/index");
                break;
            }
            default:
                response.sendRedirect(request.getContextPath() + "/user/index");
        }
    }

    private User getUserFromRequest(HttpServletRequest request) {
        String id = request.getParameter("id");
        String password = request.getParameter("password");
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        boolean admin = "true".equalsIgnoreCase(request.getParameter("admin"));
        return new User(id, password, email, fullname, admin);
    }
}
