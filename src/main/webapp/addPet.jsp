<%-- 
    Document   : addPet
    Created on : 26 Sep 2024, 18:42:16
    Author     : janhv
--%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Pet</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2>Add Stray Pet Information</h2>
        <% 
            String error = request.getParameter("error");
            if (error != null) { 
        %>
            <div class="alert alert-danger"><%= error %></div>
        <% 
            } 
        %>
        <form action="AdddPetServlet" method="post" enctype="multipart/form-data">
            <!-- Pet Name -->
            <div class="form-group">
                <label for="petName">Pet Name:</label>
                <input type="text" name="petName" class="form-control" required>
            </div>

            <!-- Pet Type -->
            <div class="form-group">
                <label for="petType">Pet Type:</label>
                <input type="text" name="petType" class="form-control" required>
            </div>

            <!-- Pickup Location -->
            <div class="form-group">
                <label for="location">Location to Pick Up:</label>
                <input type="text" name="location" class="form-control" required>
            </div>

            <!-- Upload Pet Photo (optional) -->
            <div class="form-group">
                <label for="petPhoto">Pet Photo (optional):</label>
                <input type="file" name="petPhoto" class="form-control-file">
            </div>

            <button type="submit" class="btn btn-primary">Add Pet</button>
        </form>
    </div>
</body>
</html>
