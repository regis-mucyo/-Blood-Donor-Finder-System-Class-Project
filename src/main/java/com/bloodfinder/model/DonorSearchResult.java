package com.bloodfinder.model;

public class DonorSearchResult {
    private String fullName;
    private String email;
    private String phoneNumber;
    private String bloodGroup;
    private String district;

    public DonorSearchResult() {}

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }
    public String getBloodGroup() { return bloodGroup; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }
    public String getDistrict() { return district; }
    public void setDistrict(String district) { this.district = district; }
}