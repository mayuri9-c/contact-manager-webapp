package controller;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Contact;

@WebServlet("/addContact")
public class AddContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        if (name == null || name.trim().isEmpty()) {

            request.setAttribute("error", "Name is required");

            request.getRequestDispatcher("contact-form.jsp")
                   .forward(request, response);

            return;
        }

        HttpSession session = request.getSession();

        ArrayList<Contact> contacts =
                (ArrayList<Contact>) session.getAttribute("contacts");

        if (contacts == null) {
            contacts = new ArrayList<>();
        }

        int id = contacts.size() + 1;

        Contact contact =
                new Contact(id, name, email, phone);

        contacts.add(contact);

        session.setAttribute("contacts", contacts);

        response.sendRedirect("contacts");
    }
}