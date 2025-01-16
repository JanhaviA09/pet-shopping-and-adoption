
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>user login </title>
        <%@include file="components/common_css_js.jsp" %>
    </head>
    <body>
        <%@include file ="components/navbar.jsp" %>
        <div class="container">
            <div class="row">
                <div class="col-md-6 offset-md-3 ">
                    <div class="card mt-3">
                        <div class="card-header ">
                            <h3>Login here</h3>
                            <div class="card-body">
                                <%@include file="components/message.jsp" %>
                                <form action="LoginServlet" method="post">
                                    <div class="form-group">
                                       <label for="exampleInputEmail1">Email address</label>
                                       <input name="email" type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" placeholder="Enter email">
                                       <small id="emailHelp" class="form-text text-muted">We'll never share your email with anyone else.</small>
                                    </div>
                                    <div class="form-group">
                                        <label for="exampleInputPassword1">Password</label>
                                        <input  name="password" type="password" class="form-control" id="exampleInputPassword1" placeholder="Password">
                                    </div>
                                    <div class="form-check">
                                        <input type="checkbox" class="form-check-input" id="exampleCheck1">
                                        <label class="form-check-label" for="exampleCheck1">Check me out</label>
                                    </div>
                                    <a href="register.jsp" class="text-centre d-block mb-4"> if not registered click here </a>
                                    
                                    <div class="container text-center">
                                        <button type="submit" class="btn btn-primary">Submit</button></div>
                                        <button type="reset" class="btn btn-primary">Reset</button></div>
                                    </div>
                                </form>
                            </div>
                                
                            
                            </div>
                        
                        </div>
                        
                    </div>
                    
                  
                </div>
            </div>
        </div>
    </body>
</html>
