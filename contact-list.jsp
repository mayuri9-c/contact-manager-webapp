<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="model.Contact" %>

<!DOCTYPE html>
<html>
<head>
    <title>Contact List</title>
</head>
<body>

<h2>All Contacts</h2>

<a href="contact-form.jsp">Add New Contact</a>

<hr>

<%
ArrayList<Contact> contacts =
(ArrayList<Contact>) request.getAttribute("contacts");

if (contacts != null && !contacts.isEmpty()) {
%>

<table border="1" cellpadding="10">

<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Phone</th>
</tr>

<%
for (Contact c : contacts) {
%>

<tr>
    <td><%= c.getId() %></td>
    <td><%= c.getName() %></td>
    <td><%= c.getEmail() %></td>
    <td><%= c.getPhone() %></td>
</tr>

<%
}
%>

</table>

<%
} else {
%>

<p>No contacts available.</p>

<%
}
%>

</body>
</html>