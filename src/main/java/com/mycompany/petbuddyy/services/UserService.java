/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.mycompany.petbuddyy.services;

import com.mycompany.petbuddyy.entities.User;
import com.mycompany.petbuddyy.helper.FactoryProvider;
import org.hibernate.Session;

public class UserService {

    // Method to get a user by their ID
    public User getUserById(int userId) {
        Session session = FactoryProvider.getFactory().openSession();
        User user = session.get(User.class, userId);
        session.close();
        return user;
    }

    // Method to save or update a user (if needed)
    public void saveOrUpdateUser(User user) {
        Session session = FactoryProvider.getFactory().openSession();
        session.beginTransaction();
        session.saveOrUpdate(user);
        session.getTransaction().commit();
        session.close();
    }
}

