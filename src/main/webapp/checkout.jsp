<%-- 
    Document   : checkout
    Created on : 21 Sep 2024, 23:22:46
    Author     : janhv
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>checkout</title>
        <%@include file = "components/common_css_js.jsp"%>
    </head>
    <body>
        <%@include file="components/navbar.jsp" %>
        <div class="container">
            <div class="row mt-5">
                <div class="col-md-6">
                   <!--cart--> 
                   <div class="card">
                       <div class="card-body">
                           <h3 class="text-center mb-3">Your selected items</h3>
                           <div class="cart-body">
                       
                           </div>
                    
                       </div>
                   </div>
                    
                </div>
                <div class="col-md-6">
                   <!--form details-->  
                   <div class="card">
                       <div class="card-body">
                       <h3 class="text-center mb-3">Your details for orders</h3>
                       <form action="#!">
                           <div class="form-group">
                               <label for="exampleInputEmail1">Email address</label>
                               <input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp">
                               <small id="emailHelp" class="form-text text-muted">We'll never share your email with anyone else.</small>
                           </div>
                           <div class="form-group">
                               <label for="name">Your name</label>
                               <input type="text" class="form-control" id="name" aria-describedby="emailHelp" placeholder="Enter name">
                               
                           </div>
                           <div class="form-group">
                               <label for="exampleFormControlTextarea1">Your shipping address</label>
                               <textarea class="form-control" id="exampleFormControlTextarea1" placeholder="Enter your address" rows="3"></textarea>
                           </div>
                           <div class="container text-centre">
                               <button class="btn btn-outline-success"><a href="payment.jsp">Order Now</a></button>
                               <button class="btn btn-outline-primary">Continue Shopping</button>
                           </div>
                       </form>
                    
                       </div>
                   </div>
                    
                </div>
                
               
               
               
            </div>
        </div>
        
        
        <%@include file="components/common_modals.jsp" %>   
    </body>
</html>
