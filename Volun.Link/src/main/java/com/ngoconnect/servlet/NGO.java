package com.ngoconnect.servlet;

import java.sql.Timestamp;

public class NGO {
    private int ngoId;
    private String organizationName;
    private String email;
    private String phone;
    private String website;
    private String contactPerson;
    private String designation;
    private String password;
    private String description;
    private String category;
    private String additionalAreas;
    private String address;
    private String city;
    private String state;
    private Integer yearEstablished;
    private String facebook;
    private String twitter;
    private String instagram;
    private String linkedin;
    private String registrationNumber;
    private String panNumber;
    private String registrationCertificate;
    private String addressProof;
    private String logo;
    private String additionalDocuments;
    private String status; // pending, approved, rejected
    private boolean verified;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    
    // Default constructor
    public NGO() {}
    
    // Constructor with basic fields
    public NGO(String organizationName, String email, String phone, String contactPerson) {
        this.organizationName = organizationName;
        this.email = email;
        this.phone = phone;
        this.contactPerson = contactPerson;
    }
    
    // Getters and Setters
    public int getNgoId() {
        return ngoId;
    }
    
    public void setNgoId(int ngoId) {
        this.ngoId = ngoId;
    }
    
    public String getOrganizationName() {
        return organizationName;
    }
    
    public void setOrganizationName(String organizationName) {
        this.organizationName = organizationName;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public String getPhone() {
        return phone;
    }
    
    public void setPhone(String phone) {
        this.phone = phone;
    }
    
    public String getWebsite() {
        return website;
    }
    
    public void setWebsite(String website) {
        this.website = website;
    }
    
    public String getContactPerson() {
        return contactPerson;
    }
    
    public void setContactPerson(String contactPerson) {
        this.contactPerson = contactPerson;
    }
    
    public String getDesignation() {
        return designation;
    }
    
    public void setDesignation(String designation) {
        this.designation = designation;
    }
    
    public String getPassword() {
        return password;
    }
    
    public void setPassword(String password) {
        this.password = password;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getCategory() {
        return category;
    }
    
    public void setCategory(String category) {
        this.category = category;
    }
    
    public String getAdditionalAreas() {
        return additionalAreas;
    }
    
    public void setAdditionalAreas(String additionalAreas) {
        this.additionalAreas = additionalAreas;
    }
    
    public String getAddress() {
        return address;
    }
    
    public void setAddress(String address) {
        this.address = address;
    }
    
    public String getCity() {
        return city;
    }
    
    public void setCity(String city) {
        this.city = city;
    }
    
    public String getState() {
        return state;
    }
    
    public void setState(String state) {
        this.state = state;
    }
    
    public Integer getYearEstablished() {
        return yearEstablished;
    }
    
    public void setYearEstablished(Integer yearEstablished) {
        this.yearEstablished = yearEstablished;
    }
    
    public String getFacebook() {
        return facebook;
    }
    
    public void setFacebook(String facebook) {
        this.facebook = facebook;
    }
    
    public String getTwitter() {
        return twitter;
    }
    
    public void setTwitter(String twitter) {
        this.twitter = twitter;
    }
    
    public String getInstagram() {
        return instagram;
    }
    
    public void setInstagram(String instagram) {
        this.instagram = instagram;
    }
    
    public String getLinkedin() {
        return linkedin;
    }
    
    public void setLinkedin(String linkedin) {
        this.linkedin = linkedin;
    }
    
    public String getRegistrationNumber() {
        return registrationNumber;
    }
    
    public void setRegistrationNumber(String registrationNumber) {
        this.registrationNumber = registrationNumber;
    }
    
    public String getPanNumber() {
        return panNumber;
    }
    
    public void setPanNumber(String panNumber) {
        this.panNumber = panNumber;
    }
    
    public String getRegistrationCertificate() {
        return registrationCertificate;
    }
    
    public void setRegistrationCertificate(String registrationCertificate) {
        this.registrationCertificate = registrationCertificate;
    }
    
    public String getAddressProof() {
        return addressProof;
    }
    
    public void setAddressProof(String addressProof) {
        this.addressProof = addressProof;
    }
    
    public String getLogo() {
        return logo;
    }
    
    public void setLogo(String logo) {
        this.logo = logo;
    }
    
    public String getAdditionalDocuments() {
        return additionalDocuments;
    }
    
    public void setAdditionalDocuments(String additionalDocuments) {
        this.additionalDocuments = additionalDocuments;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public boolean isVerified() {
        return verified;
    }
    
    public void setVerified(boolean verified) {
        this.verified = verified;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    public Timestamp getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    @Override
    public String toString() {
        return "NGO{" +
                "ngoId=" + ngoId +
                ", organizationName='" + organizationName + '\'' +
                ", email='" + email + '\'' +
                ", phone='" + phone + '\'' +
                ", contactPerson='" + contactPerson + '\'' +
                ", status='" + status + '\'' +
                ", verified=" + verified +
                '}';
    }
}