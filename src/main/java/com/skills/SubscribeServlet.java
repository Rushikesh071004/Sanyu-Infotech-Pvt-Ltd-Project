package com.skills;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SubscribeServlet")
public class SubscribeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("user") == null){
            resp.sendRedirect("Login.jsp");
            return;
        }

        user currentUser = (user) session.getAttribute("user");
        String plan = req.getParameter("plan");

        try {
            Connection con = JdbcConnection.getConnection();
            String sql = "UPDATE users SET subscription_plan=?, is_plus=? WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, plan);
            ps.setBoolean(2, !"free".equalsIgnoreCase(plan)); // true if not free
            ps.setInt(3, currentUser.getUserId());
            ps.executeUpdate();

            // Update session object
            currentUser.setSubscriptionPlan(plan);
            currentUser.setIsPlus(!"free".equalsIgnoreCase(plan));
            session.setAttribute("user", currentUser);

            resp.sendRedirect("dashboard.jsp");

        } catch(Exception e){
            e.printStackTrace();
            resp.sendRedirect("plus.jsp?error=Subscription failed");
        }
    }
}