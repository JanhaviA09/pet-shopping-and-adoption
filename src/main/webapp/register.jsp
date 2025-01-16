<%-- 
    Document   : register
    Created on : 2 Aug 2024, 19:42:34
    Author     : janhv
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>New User</title>
        
        <%@include file="components/common_css_js.jsp" %>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    </head>
    <body>
        <%@include file ="components/navbar.jsp" %>
        <div class="row mt-5">
            <div class="col-md-4 offset-md-4">
                <div class="card"  >
                    <%@include file="components/message.jsp" %>
                    <div class="card-body" style="background-color:#F7E7DC;">
                        <h3 class="text-center my-3">Sign Up Here!!!</h3>
                <form action="RegisterServlet" method="post">
                    <div class="form-group">
                      <label for="name">User Name</label>
                      <input name="user_name" type="text" class="form-control" id="name" placeholder="Enter here" aria-describedby="emailHelp" placeholder="Enter email">
                      
                    </div>
                    <div class="form-group">
                      <label for="email">User Email</label>
                      <input name="user_email" type="email" class="form-control" id="email" placeholder="Enter here" aria-describedby="emailHelp" placeholder="Enter email">
                    </div>  
                    
                     
             
                    <div class="form-group">
                      <label for="password">User password </label>
                      <input name="user_password" type="password" class="form-control" id="password" placeholder="Enter your password" aria-describedby=" passwordHelp" >
                    </div>  
                      
                    <div class="form-group">
                      <label for="phone">User mobile no. </label>
                      <input name="user_phone" type="number" class="form-control" id="phone" placeholder="Enter mobile no." aria-describedby="emailHelp" >
                    </div>  
                    <div class="form-group">
                      <label for="address"><i class="fas fa-home"style="font-size:12px;"></i> User Address </label>
                      <textarea name="user_address" style="height: 150px;" class="form-control"placeholder="Enter address here" ></textarea>
                    </div>  
                    <div class="container text-center">
                        <button class= "btn btn-outline-success">REGISTER</button> 
                        <button class= "btn btn-outline-warning">RESET</button> 
                    </div>    
                              
                              
               
                    
                    
                    
                </form>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>
