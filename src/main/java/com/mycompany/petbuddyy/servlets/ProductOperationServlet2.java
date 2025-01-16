/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.mycompany.petbuddyy.servlets;

import com.mycompany.petbuddyy.dao.CategoryDao2;
import com.mycompany.petbuddyy.dao.ProductDao2;
import com.mycompany.petbuddyy.entities.Category2;
import com.mycompany.petbuddyy.entities.Product2;
import com.mycompany.petbuddyy.helper.FactoryProvider;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/**
 *
 * @author janhv
 */
public class ProductOperationServlet2 extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
          // servlet 2 :
          //add category
          //add product
          String op= request.getParameter("operation");
          if(op.trim().equals("addcategory"))
          {
              // fetcing category data 
              String title=request.getParameter("catTitle");
              String description = request.getParameter("catDescription");
              
              Category2 category2 = new Category2();
              category2.setCategoryTitle(title);
              category2.setCategoryDescription(description);
              //category database save:
              CategoryDao2 categoryDao2 = new CategoryDao2(FactoryProvider.getFactory());
              int catId2 = categoryDao2.saveCategory2(category2);
              out.println("category saved");
              HttpSession httpSession = request.getSession();
              httpSession.setAttribute("message","Category added successfully : "+catId2);
              response.sendRedirect("admin.jsp");
              return;
          }
          else if(op.trim().equals("addproduct"))
          {
              String pName= request.getParameter("pName");
              String pDesc= request.getParameter("pDesc");
              int pPrice= Integer.parseInt(request.getParameter("pPrice"));
              int pDiscount= Integer.parseInt(request.getParameter("pDiscount"));
              int pQuantity= Integer.parseInt(request.getParameter("pQuantity"));
              int catId2= Integer.parseInt(request.getParameter("catId2"));
              Part part=request.getPart("pPic");
              
              Product2 p2 = new Product2();
              p2.setpName(pName);
              p2.setpDesc(pDesc);
              p2.setpPrice(pPrice);
              p2.setpDiscount(pDiscount);
              p2.setpQuantity(pQuantity);
              p2.setpPhoto(part.getSubmittedFileName());
              //get category by id
              CategoryDao2 cdoa2= new CategoryDao2(FactoryProvider.getFactory());
              Category2 category2 = cdoa2.getCategoryById2(catId2);
              p2.setCategory(category2);
              
              //product save...
              ProductDao2 pdao2= new ProductDao2(FactoryProvider.getFactory());
              pdao2.saveProduct(p2);
              //pic upload
                 //find out the path to upload photo
                 String path = request.getRealPath("img")+File.separator+"products"+File.separator+part.getSubmittedFileName();
                 System.out.println(path);
                 //uploading code
                 try{
                     FileOutputStream fos = new FileOutputStream(path);
                     InputStream is = part.getInputStream();
                     //reading data
                     byte[] data = new byte[is.available()];
                     is.read(data);
                     //writing the data
                     fos.write(data);
                     fos.close();
                 }catch(Exception e){
                     e.printStackTrace();
                 }
                 
              
              
              
              out.println("Product save success...");
              HttpSession httpSession = request.getSession();
              httpSession.setAttribute("message","product is added successfully : ");
              response.sendRedirect("admin.jsp");
              return;
              
              
          }
          
         
         
         
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}