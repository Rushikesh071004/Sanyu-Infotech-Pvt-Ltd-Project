package com.skills;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Match the input names from your register.jsp
        String firstName = req.getParameter("fname");
        String lastName = req.getParameter("lname");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        // Null-safe validation
        if(firstName == null || firstName.trim().isEmpty() ||
           lastName == null || lastName.trim().isEmpty() ||
           email == null || email.trim().isEmpty() ||
           password == null || password.trim().isEmpty()) {

            req.setAttribute("errorMsg", "All fields are required!");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }

        try {
            // Get DB connection
            Connection con = JdbcConnection.getConnection();

            // Check if email already exists
            PreparedStatement check = con.prepareStatement("SELECT * FROM users WHERE email=?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();
            if(rs.next()){
                req.setAttribute("errorMsg", "Email is already registered!");
                req.getRequestDispatcher("register.jsp").forward(req, resp);
                return;
            }

            // Insert new user
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(first_name, last_name, email, password, role, is_plus) VALUES (?, ?, ?, ?, ?, ?)"
            );
            ps.setString(1, firstName);
            ps.setString(2, lastName);
            ps.setString(3, email);
            ps.setString(4, password);
            ps.setString(5, "student"); // default role
            ps.setBoolean(6, false);    // default is_plus

            int i = ps.executeUpdate();
            if(i > 0){
                req.setAttribute("successMsg", "Registration successful! Please login.");
                req.getRequestDispatcher("Login.jsp").forward(req, resp);
            } else {
                req.setAttribute("errorMsg", "Registration failed!");
                req.getRequestDispatcher("register.jsp").forward(req, resp);
            }

        } catch(Exception e){
            e.printStackTrace();
            req.setAttribute("errorMsg", "Server error! Check logs.");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
        }
    }
}