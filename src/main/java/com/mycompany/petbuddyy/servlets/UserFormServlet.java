package com.mycompany.petbuddyy.servlets;

import com.mycompany.petbuddyy.entities.User2;
import com.mycompany.petbuddyy.helper.FactoryProvider;
import org.hibernate.Session;
import org.hibernate.Transaction;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import javax.servlet.annotation.MultipartConfig;
import org.hibernate.query.Query;

@MultipartConfig
public class UserFormServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get form data
        String address = request.getParameter("address");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");

        // Debugging: Print received data
        System.out.println("Address: " + address);
        System.out.println("Email: " + email);
        System.out.println("Contact: " + contact);

        // Save user information using Hibernate
        try {
            // Create a User2 object
            User2 user = new User2(address, email, contact);

            // Open Hibernate session and save the user data
            Session session = FactoryProvider.getFactory().openSession();
            Transaction tx = session.beginTransaction();
            session.save(user);
            tx.commit();
            session.close();

            System.out.println("User saved successfully: " + user); // Debugging

            // Redirect to index.jsp
            response.sendRedirect("index.jsp");

        } catch (Exception e) {
            e.printStackTrace(); // Print stack trace for debugging
            response.sendRedirect("userform.jsp?error=Error%20while%20submitting%20form");
        }
    }
}