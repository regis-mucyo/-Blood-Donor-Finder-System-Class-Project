package com.bloodfinder.controller;

import com.bloodfinder.dao.UserDAO;
import com.bloodfinder.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO userDAO = new UserDAO();
        User loggedInUser = userDAO.loginUser(email, password);

        if (loggedInUser != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", loggedInUser);

            int roleId = loggedInUser.getRoleId();
            if (roleId == 1) {
                response.sendRedirect("AdminServlet"); // Redirects to the servlet, not JSP
            } else if (roleId == 2) {
                response.sendRedirect("donor_dashboard.jsp");
            } else if (roleId == 3) {
                response.sendRedirect("recipient_dashboard.jsp");
            }
        } else {
            response.setContentType("text/html");
            PrintWriter out = response.getWriter();
            out.println("<h3>Login Failed. Invalid email or password.</h3>");
            out.println("<a href='login.jsp'>Try again</a>");
        }
    }
}