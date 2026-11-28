package model.bean;

import java.sql.Timestamp;

public class Account {
    private int accountId;
    private String username;
    private String passwordHash;
    private String role;       // "USER", "ADMIN"
    private String status;     // "ACTIVE", "LOCKED"
    private int memberId;
    private Timestamp createdAt;

    // Các thông tin mở rộng tiện hiển thị trên giao diện (join từ bảng members)
    private String memberName;
    private String memberPosition;

    public Account() {
        this.role = "USER";
        this.status = "ACTIVE";
    }

    public Account(int accountId, String username, String passwordHash, String role, 
                   String status, int memberId, Timestamp createdAt) {
        this.accountId = accountId;
        this.username = username;
        this.passwordHash = passwordHash;
        this.role = role;
        this.status = status;
        this.memberId = memberId;
        this.createdAt = createdAt;
    }

    public int getAccountId() {
        return accountId;
    }

    public void setAccountId(int accountId) {
        this.accountId = accountId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getMemberId() {
        return memberId;
    }

    public void setMemberId(int memberId) {
        this.memberId = memberId;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public String getMemberName() {
        return memberName;
    }

    public void setMemberName(String memberName) {
        this.memberName = memberName;
    }

    public String getMemberPosition() {
        return memberPosition;
    }

    public void setMemberPosition(String memberPosition) {
        this.memberPosition = memberPosition;
    }

    public boolean isAdmin() {
        return "ADMIN".equalsIgnoreCase(this.role);
    }

    public boolean isLocked() {
        return "LOCKED".equalsIgnoreCase(this.status);
    }
}
