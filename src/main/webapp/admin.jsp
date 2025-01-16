<%@page import="com.mycompany.petbuddyy.entities.Category2"%>
<%@page import="com.mycompany.petbuddyy.dao.CategoryDao2"%>
<%@page import="com.mycompany.petbuddyy.entities.Category"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.petbuddyy.dao.CategoryDao"%>
<%@page import="com.mycompany.petbuddyy.helper.FactoryProvider"%>
<%@page import="com.mycompany.petbuddyy.entities.User"%>
<%
    User user = (User) session.getAttribute("current-user");
    if (user == null) {
        session.setAttribute("message", "You are not logged in !!! login First");
        response.sendRedirect("login.jsp");
        return;
    } else {
        if (user.getUserType().equals("normal")) {
            session.setAttribute("message", "You are not admin !!! Do not access this page");
            response.sendRedirect("login.jsp");
            return;

        }

    }
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Panel</title>
        <%@include file = "components/common_css_js.jsp"%>


    </head>
    <body>
        <%@include file="components/navbar.jsp" %>
        <div class= "container admin">

            <div class ="container-fluid mt-3">
                <%@include file="components/message.jsp" %>
            </div>
            <div class="row mt-3">
                <!--first col-->
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <div clas="container">
                                <img style= "max-width: 120px;"class="img-fluid rounded-circle" src="img/team.png" alt="user_icon">
                            </div>
                            <h1></h1>
                            <h1 class="text-uppercase text-muted ">Users</h1>
                        </div>
                    </div> 

                </div>
                <!--second col-->
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <div clas="container">
                                <img style= "max-width: 120px;"class="img-fluid rounded-circle" src="img/application.png" alt="categories_icon">
                            </div>

                            <h1></h1>
                            <h1 class="text-uppercase text-muted ">Categories</h1>
                        </div>
                    </div> 

                </div>
                <!--third col-->
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <div clas="container">
                                <img style= "max-width: 120px;"class="img-fluid rounded-circle" src="img/pet-bowl.png" alt="products_icon">
                            </div>
                            <h1></h1>
                            <h1 class="text-uppercase text-muted ">Pet Products</h1>
                        </div>
                    </div>  

                </div>


            </div>
            <!--second row-->
            <div class="row mt-3 ">
                <!--first col-->
                <div class="col-md-4">
                    <div class="card" data-toggle="modal" data-target="#add-category-modal">
                        <div class="card-body text-center">
                            <div clas="container">
                                <img style= "max-width: 120px;"class="img-fluid rounded-circle" src="img/add.png" alt="addcategory_icon">
                            </div>
                            <h1></h1>
                            <h1 class="text-uppercase text-muted ">Add Category</h1>
                        </div>
                    </div> 

                </div>
                <!--second col-->
                <div class="col-md-4">
                    <div class="card" data-toggle="modal" data-target="#add-product-modal">
                        <div class="card-body text-center">
                            <div clas="container">
                                <img style= "max-width: 120px;"class="img-fluid rounded-circle" src="img/add-product.png" alt="addproducts_icon">
                            </div>

                            <h1></h1>
                            <h1 class="text-uppercase text-muted ">Add Products</h1>
                        </div>
                    </div> 

                </div>
                <!--third col-->
                <div class="col-md-4">
                    <div class="card" data-toggle="modal" data-target="#add-category2-modal">
                        <div class="card-body text-center">
                            <div clas="container">
                                <img style= "max-width: 120px;"class="img-fluid rounded-circle" src="img/pet.png" alt="petcategory_icon">
                            </div>
                            <h1></h1>
                            <h1 class="text-uppercase text-muted ">Pet Category</h1>
                        </div>
                    </div>  

                </div>


            </div>
            <div class="row mt-3 ">
                <!--first col-->
                <div class="col-md-6">
                    <div class="card "  data-toggle="modal" data-target="#add-product2-modal">
                        <div class="card-body text-center">
                            <div clas="container">
                                <img style= "max-width: 120px;"class="img-fluid rounded-circle" src="img/cat.png" alt="addpets_icon">
                            </div>
                            <h1></h1>
                            <h1 class="text-uppercase text-muted ">Add Pets</h1>
                        </div>
                    </div> 

                </div>
                <!--second col-->
                <div class="col-md-6">
                    <a href="admin2.jsp" style="text-decoration: none;" >
                    <div class="card">
                        <div class="card-body text-center">
                            <div clas="container">
                                <img style= "max-width: 120px;"class="img-fluid rounded-circle" src="img/veterinary.png" alt="adopt_icon">
                            </div>

                            <h1></h1>
                            
                            <h1 class="text-uppercase text-muted ">Adopt</h1>
                            
                        </div>
                    </div> 
                     </a>
                </div>

            </div>

            <!--add category model-->
            <!-- Button trigger modal -->


            <!-- Modal -->
            <div class="modal fade" id="add-category-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-lg" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title" id="add-category-modal">Fill category details</h5>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <div class="modal-body">
                            <form action="ProductOperationServlet" method="post">
                                <input type="hidden" name="operation" value="addcategory">
                                <div class="form-group">
                                    <input type="text" class="form-control" name="catTitle" placeholder="Enter category title" required />

                                </div>
                                <div class="form-group">
                                    <textarea style=" height: 200px;" class="form-control" placeholder="Enter category description" name="catDescription" required>
                                        
                                    </textarea>
                                </div>
                                <div class="container text-center">
                                    <button class="btn btn-outline-success">Add Category</button>
                                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>

                                </div>

                            </form>
                        </div>

                    </div>
                </div>
            </div>

            <!--product modal-->
            
            

            <!-- Modal -->
            <div class="modal fade" id="add-product-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-lg" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title" id="exampleModalLabel">Product Details!!</h5>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <div class="modal-body">
                            <form action="ProductOperationServlet" method="post"enctype="multipart/form-data" >
                                <input type="hidden" name="operation" value="addproduct"/>
                                
                                <div class="form-group">
                                    <input type="text" class="form-control" placeholder= "Enter title of product" name="pName" required />
                                    
                                </div> 
                                <div class="form-group">
                                    <textarea style="height:150px;" class= "form-control" placeholder="Enter product description" name="pDesc"></textarea>
                                </div>
                                <div class="form-group">
                                    <input type="number" class="form-control" placeholder= "Enter price of product" name="pPrice" required />
                                    
                                </div> 
                                <div class="form-group">
                                    <input type="number" class="form-control" placeholder= "Enter discount of product" name="pDiscount" required />
                                    
                                </div> 
                                
                                <div class="form-group">
                                    <input type="number" class="form-control" placeholder= "Enter quantity" name="pQuantity" required />
                                    
                                </div> 
                                <%
                                   CategoryDao cdao = new CategoryDao(FactoryProvider.getFactory());
                                   List<Category> list = cdao.getCategories();
                                %>
                                
                                <div class="form-group">
                                    <select name="catId" class="form-control" id="">
                                        <%
                                            for(Category c : list){
                                        %>
                                        <option value="<%= c.getCategoryId() %>"><%= c.getCategoryTitle()%></option>
                                        <%
                                            }
                                        %>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="pPic">Select Picture of product</label>
                                    <br>
                                    <input type="file" id="pPic" name="pPic" required />
                                </div>
                                <div class="container text-center">
                                    <button class="btn btn-outline-success">Add Product</button>
                                </div>
                                
                                
                                
                            </form>
                        </div>
                        
                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                            
                        
                    </div>
                </div>
            </div>
            <div class="modal fade" id="add-category2-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-lg" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title" id="add-category2-modal">Fill category details</h5>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <div class="modal-body">
                            <form action="ProductOperationServlet2" method="post">
                                <input type="hidden" name="operation" value="addcategory">
                                <div class="form-group">
                                    <input type="text" class="form-control" name="catTitle" placeholder="Enter category title" required />

                                </div>
                                <div class="form-group">
                                    <textarea style=" height: 200px;" class="form-control" placeholder="Enter category description" name="catDescription" required>
                                        
                                    </textarea>
                                </div>
                                <div class="container text-center">
                                    <button class="btn btn-outline-success">Add Category</button>
                                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>

                                </div>

                            </form>
                        </div>

                    </div>
                </div>
            </div>
            <div class="modal fade" id="add-product2-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-lg" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title" id="exampleModalLabel">Product Details!!</h5>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <div class="modal-body">
                            <form action="ProductOperationServlet2" method="post"enctype="multipart/form-data" >
                                <input type="hidden" name="operation" value="addproduct"/>
                                
                                <div class="form-group">
                                    <input type="text" class="form-control" placeholder= "Enter title of product" name="pName" required />
                                    
                                </div> 
                                <div class="form-group">
                                    <textarea style="height:150px;" class= "form-control" placeholder="Enter product description" name="pDesc"></textarea>
                                </div>
                                <div class="form-group">
                                    <input type="number" class="form-control" placeholder= "Enter price of product" name="pPrice" required />
                                    
                                </div> 
                                <div class="form-group">
                                    <input type="number" class="form-control" placeholder= "Enter discount of product" name="pDiscount" required />
                                    
                                </div> 
                                
                                <div class="form-group">
                                    <input type="number" class="form-control" placeholder= "Enter quantity" name="pQuantity" required />
                                    
                                </div> 
                                <%
                                   CategoryDao2 cdao2 = new CategoryDao2(FactoryProvider.getFactory());
                                   List<Category2> list2 = cdao2.getCategories2();
                                %>
                                
                                <div class="form-group">
                                    <select name="catId2" class="form-control" id="">
                                        <%
                                            for(Category2 c2 : list2){
                                        %>
                                        <option value="<%= c2.getCategoryId() %>"><%= c2.getCategoryTitle()%></option>
                                        <%
                                            }
                                        %>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="pPic">Select Picture of product</label>
                                    <br>
                                    <input type="file" id="pPic" name="pPic" required />
                                </div>
                                <div class="container text-center">
                                    <button class="btn btn-outline-success">Add Product</button>
                                </div>
                                
                                
                                
                            </form>
                        </div>
                        
                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                            
                        
                    </div>
                </div>
            </div>

    </body>
</html>

