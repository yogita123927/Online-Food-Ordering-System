package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import controller.db.DBConnection;

public class LoginServlet extends HttpServlet {

 protected void doPost(HttpServletRequest req, HttpServletResponse res)
 throws ServletException, IOException {

  String email = req.getParameter("email");
  String password = req.getParameter("password");

  if(email != null) {
   email = email.trim();
  }

  try {
   if(email == null || email.isEmpty() || password == null || password.isEmpty()) {
    HttpSession session = req.getSession();
    session.setAttribute("flashMessage", "Please enter both email and password.");
    session.setAttribute("flashType", "error");
    res.sendRedirect(req.getContextPath() + "/login.jsp");
    return;
   }

   Connection con = DBConnection.getConnection();
   if(con == null) {
    HttpSession session = req.getSession();
    session.setAttribute("flashMessage", "Database connection failed. Please try again.");
    session.setAttribute("flashType", "error");
    res.sendRedirect(req.getContextPath() + "/login.jsp");
    return;
   }

   PreparedStatement ps = con.prepareStatement(
   "SELECT id, name, email FROM users WHERE email=? AND password=?");

   ps.setString(1, email);
   ps.setString(2, password);

   ResultSet rs = ps.executeQuery();

   if(rs.next()) {
    HttpSession session = req.getSession();
    session.setAttribute("userEmail", rs.getString("email"));
    session.setAttribute("userName", rs.getString("name"));
    session.setAttribute("flashMessage", "Login successful. Welcome back, " + rs.getString("name") + "!");
    session.setAttribute("flashType", "success");
    res.sendRedirect(req.getContextPath() + "/index.jsp");
   } else {
    HttpSession session = req.getSession();
    session.setAttribute("flashMessage", "Invalid email or password. Please try again.");
    session.setAttribute("flashType", "error");
    res.sendRedirect(req.getContextPath() + "/login.jsp");
   }

  } catch(Exception e) {
   e.printStackTrace();
   HttpSession session = req.getSession();
   session.setAttribute("flashMessage", "Something went wrong while logging in.");
   session.setAttribute("flashType", "error");
   res.sendRedirect(req.getContextPath() + "/login.jsp");
  }
 }
}
