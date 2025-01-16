    
package com.mycompany.petbuddyy.dao;

import com.mycompany.petbuddyy.entities.Product2;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;


public class ProductDao2
{
    private SessionFactory factory;

    public ProductDao2(SessionFactory factory) 
    {
        this.factory = factory;
    }
    
    public boolean saveProduct(Product2 product2)
    {
        boolean f = false;
        try
        {
           Session session = this.factory.openSession();
           Transaction tx = session.beginTransaction();
           
           session.save(product2);
           
           tx.commit();
           session.close();
           f= true;
            
        }catch(Exception e)
        {
            e.printStackTrace();
            f=false;
        }
        return f;
    }
    
    //get all products
    public List<Product2> getAllProducts()
    {
        Session s= this.factory.openSession();
        Query query = s.createQuery("from Product2");
        List<Product2> list = query.list();
        return list;
    }
    //products by cate
    public List<Product2> getAllProductsById(int cid2)
    {
        Session s= this.factory.openSession();
        Query query = s.createQuery("from Product2 as p2 where p2.category2.categoryId=: id");
        query.setParameter("id", cid2);
        List<Product2> list = query.list();
        return list;
    }
}

