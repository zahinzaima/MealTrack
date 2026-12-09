package com.mytoken.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import com.mytoken.dao.TokenDAO;
import com.mytoken.model.Token;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/employee/tokens")
public class TokenListServlet extends HttpServlet {
    private TokenDAO tokenDAO = new TokenDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String dateStr = request.getParameter("date");
        PrintWriter out = response.getWriter();

        try {
            Date date = new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);
            List<Token> tokens = tokenDAO.getTokensByDate(date);

            StringBuilder json = new StringBuilder("[");
            for (int i = 0; i < tokens.size(); i++) {
                Token t = tokens.get(i);
                if (i > 0) json.append(",");
                json.append("{")
                    .append("\"tokenId\":").append(t.getTokenId()).append(",")
                    .append("\"tokenName\":\"").append(t.getTokenName()).append("\",")
                    .append("\"canteenName\":\"").append(t.getCanteenName()).append("\",")
                    .append("\"category\":\"").append(t.getCategory()).append("\",")
                    .append("\"price\":").append(t.getPrice())
                    .append("}");
            }
            json.append("]");
            out.print(json.toString());
        } catch (Exception e) {
            out.print("[]");
        }
    }
}