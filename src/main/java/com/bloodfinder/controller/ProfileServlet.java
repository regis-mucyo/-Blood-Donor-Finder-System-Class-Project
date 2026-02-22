package com.bloodfinder.controller;

import com.bloodfinder.dao.ProfileDAO;
import com.bloodfinder.model.DonorProfile;
import com.bloodfinder.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User loggedInUser = (User) session.getAttribute("user");
        int bloodGroupId = Integer.parseInt(request.getParameter("bloodGroupId"));
        int districtId = Integer.parseInt(request.getParameter("districtId"));
        String phoneNumber = request.getParameter("phoneNumber");
        boolean isAvailable = Boolean.parseBoolean(request.getParameter("isAvailable"));

        DonorProfile profile = new DonorProfile();
        profile.setUserId(loggedInUser.getUserId());
        profile.setBloodGroupId(bloodGroupId);
        profile.setDistrictId(districtId);
        profile.setPhoneNumber(phoneNumber);
        profile.setAvailable(isAvailable);

        ProfileDAO profileDAO = new ProfileDAO();
        boolean isSaved = profileDAO.saveOrUpdateProfile(profile);

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        if (isSaved) {
            out.println("<h3>Profile updated successfully!</h3><a href='donor_dashboard.jsp'>Back</a>");
        } else {
            out.println("<h3>Failed to update profile.</h3><a href='donor_dashboard.jsp'>Back</a>");
        }
    }
}