package com.bloodfinder.controller;

import com.bloodfinder.dao.SearchDAO;
import com.bloodfinder.model.DonorSearchResult;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String bloodGroupStr = request.getParameter("bloodGroupId");
        String districtStr = request.getParameter("districtId");

        if (bloodGroupStr != null && districtStr != null) {
            int bloodGroupId = Integer.parseInt(bloodGroupStr);
            int districtId = Integer.parseInt(districtStr);

            SearchDAO searchDAO = new SearchDAO();
            List<DonorSearchResult> donors = searchDAO.findDonors(bloodGroupId, districtId);
            request.setAttribute("donorList", donors);
        }

        request.getRequestDispatcher("recipient_dashboard.jsp").forward(request, response);
    }
}