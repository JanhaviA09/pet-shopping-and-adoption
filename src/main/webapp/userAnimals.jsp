<%-- 
    Document   : userAnimals
    Created on : 28 Sep 2024, 12:22:59
    Author     : janhv
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.petbuddyy.entities.Petd" %>
<%@ page import="com.mycompany.petbuddyy.helper.FactoryProvider" %>
<%@ page import="org.hibernate.Session" %>
<%@ page import="org.hibernate.query.Query" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pet List</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2>All Pets</h2>
        <div class="row">
            <%
                // Open Hibernate session
                Session sessionn = FactoryProvider.getFactory().openSession();
                // Query to get all pets
                Query<Petd> query = sessionn.createQuery("FROM Petd", Petd.class);
                List<Petd> petList = query.getResultList();
                sessionn.close();
                
                if (petList.isEmpty()) {
            %>
                <p>No pets found.</p>
            <%
                } else {
                    for (Petd pet : petList) {
            %>
                        <div class="col-md-4 mb-4">
                            <div class="card">
                                <img src="uploads/<%= pet.getPetPhoto() != null ? pet.getPetPhoto() : "default.jpg" %>" class="card-img-top" style="height: 200px; object-fit: cover;" alt="Pet Photo">
                                <div class="card-body">
                                    <h5 class="card-title">Name: <%= pet.getPetName() %></h5>
                                    <p class="card-text">Type: <%= pet.getPetType() %></p>
                                    <p class="card-text">Location: <%= pet.getPickupLocation() %></p>
                                    <form action="userform.jsp" method="post">
    
                                     <button type="submit" class="btn btn-success">Request to Adopt</button>
                                    </form>
                                </div>
                            </div>
                        </div>
            <%
                    }
                }
            %>
        
</body>
</html>
