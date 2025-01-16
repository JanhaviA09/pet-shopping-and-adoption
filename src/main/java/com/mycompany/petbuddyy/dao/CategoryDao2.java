package com.mycompany.petbuddyy.dao;
import com.mycompany.petbuddyy.entities.Category2;
import java.util.List;
import org.hibernate.Session;
import  org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;


public class CategoryDao2 {
    private SessionFactory factory;

    public CategoryDao2(SessionFactory factory) {
        this.factory = factory;
    }
    public int saveCategory2(Category2 cat2)
    {
        Session session = this.factory.openSession();
        Transaction tx = session.beginTransaction();
        int catId2 = (int) session.save(cat2);
        tx.commit();
        
        session.close();
        return catId2;
    }
    
    public List<Category2> getCategories2()
    {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from Category2");
        List<Category2> list = query.list();
        return list;
        
    }
    
    public Category2 getCategoryById2(int cid2)
    {
        Category2 cat2 = null;
        try
        {
           Session session = this.factory.openSession();
           cat2 = session.get(Category2.class, cid2); 
           session.close();
            
        }catch(Exception e){
            e.printStackTrace();
        }
        return cat2; 
    }
    
    

    private static class Sessionfactory {

        public Sessionfactory() {
        }

        private Session opeSession() {
            throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
        }
    }

    
    
}
