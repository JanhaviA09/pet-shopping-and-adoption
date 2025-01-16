<%-- 
    Document   : userform
    Created on : 28 Sep 2024, 15:02:57
    Author     : janhv
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Adoption Request</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2 class="text-center">Adoption Request Form</h2>
        <form action="UserFormServlet" method="post">
            <div class="form-group">
                <label for="address">Address:</label>
                <input type="text" class="form-control" id="address" name="address" required>
            </div>
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" class="form-control" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="contact">Contact Number:</label>
                <input type="text" class="form-control" id="contact" name="contact" required pattern="\d{10}">
                <small class="form-text text-muted">Please enter a valid 10-digit contact number.</small>
            </div>
            <button type="submit" class="btn btn-primary btn-block">Submit Request</button>
        </form>
        <div class="mt-3">
            <a href="index.jsp" class="btn btn-secondary btn-block">Back to Pet List</a>
        </div>
    </div>
</body>
</html>
