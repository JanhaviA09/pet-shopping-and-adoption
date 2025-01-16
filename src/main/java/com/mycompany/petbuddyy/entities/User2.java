package com.mycompany.petbuddyy.entities;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class User2 {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 10, name = "user_id")
    private int userId;

    @Column(length = 255, name = "address", nullable = true)
    private String address;

    @Column(length = 100, name = "email", nullable = true)
    private String email;

    @Column(length = 15, name = "contact_no", nullable = true)
    private String contactNo;

    // Constructors
    public User2() {
    }

    public User2(String address, String email, String contactNo) {
        this.address = address;
        this.email = email;
        this.contactNo = contactNo;
    }

    // Getters and Setters
    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getContactNo() {
        return contactNo;
    }

    public void setContactNo(String contactNo) {
        this.contactNo = contactNo;
    }

    @Override
    public String toString() {
        return "User2{" +
                "userId=" + userId +
                ", address='" + address + '\'' +
                ", email='" + email + '\'' +
                ", contactNo='" + contactNo + '\'' +
                '}';
    }
}

