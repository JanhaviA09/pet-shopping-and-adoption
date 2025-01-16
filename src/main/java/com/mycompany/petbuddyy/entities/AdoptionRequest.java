/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.mycompany.petbuddyy.entities;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "adoption_requests")
public class AdoptionRequest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "request_id", length = 10)
    private int requestId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pet_id", nullable = false)
    private Petd pet;

    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "request_date")
    private Date requestDate;

    @Column(name = "status", nullable = false)
    private String status;

    // Constructors
    public AdoptionRequest() {
        this.requestDate = new Date(); // Automatically set request date
        this.status = "PENDING";      // Default status is PENDING
    }

    public AdoptionRequest(User user, Petd pet) {
        this.user = user;
        this.pet = pet;
        this.requestDate = new Date();
        this.status = "PENDING";
    }

    // Getters and Setters
    public int getRequestId() {
        return requestId;
    }

    public void setRequestId(int requestId) {
        this.requestId = requestId;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Petd getPet() {
        return pet;
    }

    public void setPet(Petd pet) {
        this.pet = pet;
    }

    public Date getRequestDate() {
        return requestDate;
    }

    public void setRequestDate(Date requestDate) {
        this.requestDate = requestDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "AdoptionRequest{" +
                "requestId=" + requestId +
                ", user=" + user.getUserName() +
                ", pet=" + pet.getPetName() +
                ", requestDate=" + requestDate +
                ", status='" + status + '\'' +
                '}';
    }
}
