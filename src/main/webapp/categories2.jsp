<%-- 
    Document   : categories2
    Created on : 27 Sep 2024, 14:41:54
    Author     : janhv
--%>

<%@page import="com.mycompany.petbuddyy.entities.Category2"%>
<%@page import="com.mycompany.petbuddyy.helper.Helper"%>

<%@page import="com.mycompany.petbuddyy.dao.CategoryDao2"%>
<%@page import="com.mycompany.petbuddyy.entities.Product2"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.petbuddyy.dao.ProductDao2"%>
<%@page import="com.mycompany.petbuddyy.helper.FactoryProvider"%>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>petbuddyy</title>

        <%@include file="components/common_css_js.jsp" %>
    </head>
    <body>
        <%@include file ="components/navbar.jsp" %>
        <div class="container-fluid">
            <div class="row mt-3 mx-2">
                <%                String cat2 = request.getParameter("category2");
                    //out.println(cat);
                    ProductDao2 dao2 = new ProductDao2(FactoryProvider.getFactory());

                    List<Product2> list = null;
                    if (cat2 != null && cat2.trim().equals("all")) {
                        list = dao2.getAllProducts();
                    } else if (cat2 != null && !cat2.trim().isEmpty()) {
                        try {
                            int cid2 = Integer.parseInt(cat2.trim());
                            list = dao2.getAllProductsById(cid2);
                        } catch (NumberFormatException e) {
                            // Handle the case where cat is not a valid number
                            out.println("Invalid category ID.");
                        }
                    } else {
                        // Handle the case where cat is null or empty
                        out.println("Category ID is missing.");
                    }
                    //if (cat.trim().equals("all")) {
                    //list = dao.getAllProducts();
                    //  } else {
                    //int cid = Integer.parseInt(cat.trim());
                    //list = dao.getAllProductsById(cid);
                    //}

                    CategoryDao2 cdao2 = new CategoryDao2(FactoryProvider.getFactory());
                    List<Category2> clist = cdao2.getCategories2();

                %>
                <!--show category-->
                <div class="col-md-2">
                    <div class="list-group mt-4">
                        <a href="categories2.jsp?category2=all" class="list-group-item list-group-item-action active">
                            All products
                        </a>




                        <%                    for (Category2 c2 : clist) {


                        %>
                        <a href="categories2.jsp?category2=<%= c2.getCategoryId()%>" class="list-group-item list-group-item-action"><%= c2.getCategoryTitle()%></a> 

                        <%
                            }


                        %>

                    </div>

                </div>
                <!--show products-->
                <div class="col-md-8">
                    <!--row-->
                    <div class="row mt-4">
                        <!--col:12-->
                        <div class="col-md-12">
                            <div class="card-columns">
                                <%                                    
                                    if (list != null && !list.isEmpty()) {
                                %>
                                <!--traversing products-->
                                <%
                                    for (Product2 p2 : list) {


                                %>
                                <div class="card product-card">
                                    <img src="img/products/<%= p2.getpPhoto()%>" style="max-height: 270px;width: auto;" class="card-img-top m-2" alt="....">
                                    <div class="card-body">
                                        <h5 class="card-title"><%= p2.getpName()%></h5>
                                        <p>
                                            <%= Helper.get10Words(p2.getpDesc())%>  
                                        </p>
                                    </div>
                                    <div class="card-footer text-center">
                                        <button class="btn custom-bg text-white" onclick="add_to_cart(<%= p2.getPId()%>,'<%= p2.getpName()%>',<%= p2.getPriceAfterApplyingDiscount()%>)">Add to Cart</button>
                                        <button class="btn btn-outline-success"> &#8377;<%= p2.getPriceAfterApplyingDiscount()%> /- <span class="text-secondary discount-label ">&#8377;<%= p2.getpPrice()%> <%= p2.getpDiscount()%>% off </span></button>
                                    </div>
                                </div>

                                <% }
                                    if (list.size() == 0) {
                                        out.println("No products found here!!");

                                    }


                                %>

                            </div>
                            <%                                } 
                                    else {
                            %>
                            <h1>No products found!!.</h1>
                            <%
                                }
                            %>
                        </div>
                    </div>


                </div>
            </div>
        </div>
              <%@include file="components/common_modals.jsp" %>          

    </body>
    <footer class=" footer1 ">
        <div class="ml-5 mr-5 ">
            <div class="footertitle2 ml-5 mr-5 pt-4 pb-3">
                <p><span>PET PARENTS ALSO SEARCHED:</span>  Dog Food | Dry Dog Food | Cat Food | Wet Cat Food | Petbuddy Treats | Royal Canin | Petbuddy Deals | Royal Canin Dog Food | Pedigree Food | Whiskas | Cat Litter & Accessories | Cat Toys | Natural Treats | Fun Toys | New Products | Personalised Tags | Dog Collars & Leashes | Cat Harnesses | Sheba Cat Food | Hay | Vitamins & Supplements</p></br>
                <p><span>KNOW YOUR BREEDS :</span>  Beagle | Boxer | Daschund | Doberman | German Shepherd | Golden Retriever | Indie | Labrador | Pug | Rottweiler | Shih Tzu | Siberian Husky | Bengal | Himalayan | Indie | Maine Coon | Persian | Siamese</p></br></br>
                <div class="footertitle">
                    <div class="heading1">
                        <h5>Follow us</h5>
                        <div class="icon">
                            <a href="!#" class="icon fa fa-facebook ml-1"></a>
                            <a href="!#" class="icon fa fa-instagram ml-1"></a>
                            <a href="!#" class="icon fa fa-youtube ml-1"></a>
                            <a href="!#" class="icon fa fa-telegram ml-1"></a>
                        </div>
                    </div>
                    <div class="heading1">
                        <h5>Shop now</h5>
                        <div>
                            <p>Dog</br>Cats</br>Small animals</br>Birds</p>
                        </div>
                    </div>
                    <div class="heading1">
                        <h5>Online shopping</h5>
                        <div>
                            <p>Terms of Use</br>Privacy Policy</br>Returns Policy</br>Shipping Policy</br>Customer Grievance Redressal</br>Returns Center</br>Contact Us</p>
                        </div>
                    </div>
                    <div class="heading1">
                        <h5>The Petbuddy Difference</h5>
                        <div>
                            <p>Articles</br>Giving Back</p>
                        </div>
                    </div>
                    <div class="heading1">
                        <h5>Sign Up</h5>
                        <div>
                            <p>For us it's all about the love </br>for Pets! Subscribe to our Newsletter </br>and receive special promotions and fun content!</p></br>
                            <div>
                                <input class="input text-center" type="text" name="email" placeholder="Email address">
                                <button class="signup">Sign Up</button>
                            </div>
                        </div>
                    </div>

                </div>
                <p class="copyright"></br>&COPY;Petbuddy Limited.All rights reserved</p>
            </div>
        </div>
    </footer>
</html>


