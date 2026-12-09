package com.mytoken.controller;

import java.io.IOException;
import java.util.Calendar;
import java.util.List;
import java.util.Map;

import com.mytoken.dao.BookingDAO;
import com.mytoken.dao.TokenDAO;
import com.mytoken.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


public class AdminReportServlet extends HttpServlet {
    private BookingDAO bookingDAO = new BookingDAO();
    private TokenDAO tokenDAO = new TokenDAO();
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Calendar cal = Calendar.getInstance();
        int month = cal.get(Calendar.MONTH) + 1;
        int year = cal.get(Calendar.YEAR);

        // Month filter from param
        String mParam = request.getParameter("month");
        String yParam = request.getParameter("year");
        if (mParam != null && yParam != null) {
            month = Integer.parseInt(mParam);
            year = Integer.parseInt(yParam);
        }

        Map<String, Object> summary = bookingDAO.getMonthlySummary(month, year);
        List<Map<String, Object>> userStats = bookingDAO.getMonthlyBookingsByUser(month, year);
        List<Map<String, Object>> categoryStats = bookingDAO.getCategoryBreakdown(month, year);
        int totalTokens = tokenDAO.getAllTokens().size();

        request.setAttribute("summary", summary);
        request.setAttribute("userStats", userStats);
        request.setAttribute("categoryStats", categoryStats);
        request.setAttribute("totalTokens", totalTokens);
        request.setAttribute("selectedMonth", month);
        request.setAttribute("selectedYear", year);

        request.getRequestDispatcher("/WEB-INF/views/admin/report.jsp")
               .forward(request, response);
    }
}