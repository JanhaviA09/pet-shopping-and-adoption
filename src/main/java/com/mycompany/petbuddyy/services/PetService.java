package com.mycompany.petbuddyy.services;

import com.mycompany.petbuddyy.entities.Petd;
import com.mycompany.petbuddyy.helper.FactoryProvider;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class PetService {

    // Method to get all pets from the database
    public List<Petd> getAllPets() {
        Session session = FactoryProvider.getFactory().openSession();
        List<Petd> pets = session.createQuery("from Petd", Petd.class).list();
        session.close();
        return pets;
    }

    // Method to get a pet by its ID
    public Petd getPetById(int petId) {
        Session session = FactoryProvider.getFactory().openSession();
        Petd pet = session.get(Petd.class, petId);
        session.close();
        return pet;
    }

    // Method to save or update a pet (if needed)
    public void saveOrUpdatePet(Petd pet) {
        Session session = FactoryProvider.getFactory().openSession();
        Transaction tx = session.beginTransaction();
        session.saveOrUpdate(pet);
        tx.commit();
        session.close();
    }
}
