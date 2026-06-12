package com.skills;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.skills.user;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if(email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()){
            req.setAttribute("errorMsg", "Email and Password cannot be empty!");
            req.getRequestDispatcher("Login.jsp").forward(req, resp);
            return;
        }

        try {
            Connection con = JdbcConnection.getConnection();
            String sql = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                user user = new user();
                user.setUserId(rs.getInt("user_id"));
                user.setFirstName(rs.getString("first_name"));
                user.setLastName(rs.getString("last_name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setIsPlus(rs.getBoolean("is_plus"));

                HttpSession session = req.getSession();
                session.setAttribute("user", user);

                resp.sendRedirect("dashboard.jsp");
            } else {
                req.setAttribute("errorMsg", "Invalid email or password! You must be registered first.");
                req.getRequestDispatcher("Login.jsp").forward(req, resp);
            }

        } catch(Exception e){
            e.printStackTrace();
            req.setAttribute("errorMsg", "Server error! Check logs.");
            req.getRequestDispatcher("Login.jsp").forward(req, resp);
        }
    }
}