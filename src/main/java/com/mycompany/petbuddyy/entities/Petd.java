package com.mycompany.petbuddyy.entities;

import java.util.List;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;

@Entity
public class Petd {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 10, name = "pet_id")
    private int petId;

    @Column(length = 100, name = "pet_name")
    private String petName;

    @Column(length = 100, name = "pet_type")
    private String petType;

    @Column(length = 150, name = "pickup_location")
    private String pickupLocation;

    @Column(length = 1500, name = "pet_photo")
    private String petPhoto;
    @OneToMany(mappedBy = "pet", cascade = CascadeType.ALL)
    private List<AdoptionRequest> adoptionRequests; 

    // Constructors
    public Petd() {
    }

    public Petd(String petName, String petType, String pickupLocation, String petPhoto) {
        this.petName = petName;
        this.petType = petType;
        this.pickupLocation = pickupLocation;
        this.petPhoto = petPhoto;
    }

    // Getters and Setters
    public int getPetId() {
        return petId;
    }

    public void setPetId(int petId) {
        this.petId = petId;
    }

    public String getPetName() {
        return petName;
    }

    public void setPetName(String petName) {
        this.petName = petName;
    }

    public String getPetType() {
        return petType;
    }

    public void setPetType(String petType) {
        this.petType = petType;
    }

    public String getPickupLocation() {
        return pickupLocation;
    }

    public void setPickupLocation(String pickupLocation) {
        this.pickupLocation = pickupLocation;
    }

    public String getPetPhoto() {
        return petPhoto;
    }

    public void setPetPhoto(String petPhoto) {
        this.petPhoto = petPhoto;
    }
    public List<AdoptionRequest> getAdoptionRequests() {
        return adoptionRequests;
    }

    public void setAdoptionRequests(List<AdoptionRequest> adoptionRequests) {
        this.adoptionRequests = adoptionRequests;
    }

    @Override
    public String toString() {
        return "Pet{" +
                "petId=" + petId +
                ", petName='" + petName + '\'' +
                ", petType='" + petType + '\'' +
                ", pickupLocation='" + pickupLocation + '\'' +
                ", petPhoto='" + petPhoto + '\'' +
                '}';
    }
}
