package model.bean;

import java.sql.Timestamp;

public class Member {
    private int memberId;
    private String fullName;
    private String avatar;
    private String position;
    private String jobRole;
    private String bio;
    private String address;
    private String email;
    private String emailPrivacy; // "PUBLIC", "MEMBERS", "PRIVATE"
    private String phone;
    private String phonePrivacy; // "PUBLIC", "MEMBERS", "PRIVATE"
    private boolean isDeleted;
    private Timestamp createdAt;

    public Member() {
        this.avatar = "default-avatar.png";
        this.emailPrivacy = "PUBLIC";
        this.phonePrivacy = "PRIVATE";
        this.isDeleted = false;
    }

    public Member(int memberId, String fullName, String avatar, String position, String jobRole, 
                  String bio, String address, String email, String emailPrivacy, 
                  String phone, String phonePrivacy, boolean isDeleted, Timestamp createdAt) {
        this.memberId = memberId;
        this.fullName = fullName;
        this.avatar = avatar;
        this.position = position;
        this.jobRole = jobRole;
        this.bio = bio;
        this.address = address;
        this.email = email;
        this.emailPrivacy = emailPrivacy != null ? emailPrivacy : "PUBLIC";
        this.phone = phone;
        this.phonePrivacy = phonePrivacy != null ? phonePrivacy : "PRIVATE";
        this.isDeleted = isDeleted;
        this.createdAt = createdAt;
    }

    public int getMemberId() {
        return memberId;
    }

    public void setMemberId(int memberId) {
        this.memberId = memberId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getAvatar() {
        return avatar != null && !avatar.trim().isEmpty() ? avatar : "default-avatar.png";
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }

    public String getJobRole() {
        return jobRole;
    }

    public void setJobRole(String jobRole) {
        this.jobRole = jobRole;
    }

    public String getBio() {
        return bio;
    }

    public void setBio(String bio) {
        this.bio = bio;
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

    public String getEmailPrivacy() {
        return emailPrivacy != null ? emailPrivacy : "PUBLIC";
    }

    public void setEmailPrivacy(String emailPrivacy) {
        this.emailPrivacy = emailPrivacy;
    }

    public boolean isEmailPublic() {
        return "PUBLIC".equalsIgnoreCase(emailPrivacy);
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPhonePrivacy() {
        return phonePrivacy != null ? phonePrivacy : "PRIVATE";
    }

    public void setPhonePrivacy(String phonePrivacy) {
        this.phonePrivacy = phonePrivacy;
    }

    public boolean isPhonePublic() {
        return "PUBLIC".equalsIgnoreCase(phonePrivacy);
    }

    public boolean isDeleted() {
        return isDeleted;
    }

    public void setDeleted(boolean isDeleted) {
        this.isDeleted = isDeleted;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
