package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import controller.db.DBConnection;

public class RegisterServlet extends HttpServlet {

 protected void doPost(HttpServletRequest req, HttpServletResponse res)
 throws ServletException, IOException {

  String name = req.getParameter("name");
  String email = req.getParameter("email");
  String password = req.getParameter("password");

  if(name != null) {
   name = name.trim();
  }
  if(email != null) {
   email = email.trim();
  }

  try {
   if(name == null || name.isEmpty() || email == null || email.isEmpty() || password == null || password.isEmpty()) {
    HttpSession session = req.getSession();
    session.setAttribute("flashMessage", "Please fill in name, email, and password.");
    session.setAttribute("flashType", "error");
    res.sendRedirect(req.getContextPath() + "/register.jsp");
    return;
   }

   Connection con = DBConnection.getConnection();
   if(con == null) {
    HttpSession session = req.getSession();
    session.setAttribute("flashMessage", "Database connection failed. Please try again.");
    session.setAttribute("flashType", "error");
    res.sendRedirect(req.getContextPath() + "/register.jsp");
    return;
   }

   PreparedStatement checkUser = con.prepareStatement(
   "SELECT id FROM users WHERE email=?");
   checkUser.setString(1, email);
   ResultSet existingUser = checkUser.executeQuery();

   if(existingUser.next()) {
    HttpSession session = req.getSession();
    session.setAttribute("flashMessage", "This email is already registered. Please log in.");
    session.setAttribute("flashType", "error");
    res.sendRedirect(req.getContextPath() + "/login.jsp");
    return;
   }

   PreparedStatement ps = con.prepareStatement(
   "INSERT INTO users(name,email,password) VALUES(?,?,?)");

   ps.setString(1, name);
   ps.setString(2, email);
   ps.setString(3, password);

   int result = ps.executeUpdate();
   
   if(result > 0) {
    HttpSession session = req.getSession();
    session.setAttribute("flashMessage", "Registration successful. Please log in with your new account.");
    session.setAttribute("flashType", "success");
    res.sendRedirect(req.getContextPath() + "/login.jsp");
   } else {
    HttpSession session = req.getSession();
    session.setAttribute("flashMessage", "Registration failed. Please try again.");
    session.setAttribute("flashType", "error");
    res.sendRedirect(req.getContextPath() + "/register.jsp");
   }

  } catch(Exception e) {
   e.printStackTrace();
   HttpSession session = req.getSession();
   session.setAttribute("flashMessage", "Something went wrong while registering.");
   session.setAttribute("flashType", "error");
   res.sendRedirect(req.getContextPath() + "/register.jsp");
  }
 }
}
