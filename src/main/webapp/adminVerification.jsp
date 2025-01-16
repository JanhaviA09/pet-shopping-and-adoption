<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.petbuddyy.entities.User2" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Verification</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2 class="text-center">User Adoption Requests</h2>
        
        <% 
            List<User2> userList = (List<User2>) request.getAttribute("userList");

            if (userList == null || userList.isEmpty()) {
        %>
            <p>No adoption requests found.</p>
        <% 
            } else { 
        %>
            <table class="table table-bordered table-striped">
                <thead>
                    <tr>
                        <th>Address</th>
                        <th>Email</th>
                        <th>Contact Number</th>
                    </tr>
                </thead>
                <tbody>
                <% 
                    for (User2 user : userList) { 
                %>
                    <tr>
                        <td><%= user.getAddress() %></td>
                        <td><%= user.getEmail() %></td>
                        <td><%= user.getContactNo() %></td>
                    </tr>
                <% 
                    } 
                %>
                </tbody>
            </table>
        <% 
            } 
        %>
    </div>
</body>
</html>