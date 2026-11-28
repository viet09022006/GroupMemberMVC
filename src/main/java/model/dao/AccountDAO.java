package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.bean.Account;

public class AccountDAO {

    public Account getAccountByUsername(String username) {
        String sql = "SELECT a.*, m.full_name, m.position FROM accounts a "
                   + "JOIN members m ON a.member_id = m.member_id "
                   + "WHERE a.username = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Account acc = new Account();
                    acc.setAccountId(rs.getInt("account_id"));
                    acc.setUsername(rs.getString("username"));
                    acc.setPasswordHash(rs.getString("password_hash"));
                    acc.setRole(rs.getString("role"));
                    acc.setStatus(rs.getString("status"));
                    acc.setMemberId(rs.getInt("member_id"));
                    acc.setCreatedAt(rs.getTimestamp("created_at"));
                    acc.setMemberName(rs.getString("full_name"));
                    acc.setMemberPosition(rs.getString("position"));
                    return acc;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public Account getAccountById(int accountId) {
        String sql = "SELECT a.*, m.full_name, m.position FROM accounts a "
                   + "JOIN members m ON a.member_id = m.member_id "
                   + "WHERE a.account_id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, accountId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Account acc = new Account();
                    acc.setAccountId(rs.getInt("account_id"));
                    acc.setUsername(rs.getString("username"));
                    acc.setPasswordHash(rs.getString("password_hash"));
                    acc.setRole(rs.getString("role"));
                    acc.setStatus(rs.getString("status"));
                    acc.setMemberId(rs.getInt("member_id"));
                    acc.setCreatedAt(rs.getTimestamp("created_at"));
                    acc.setMemberName(rs.getString("full_name"));
                    acc.setMemberPosition(rs.getString("position"));
                    return acc;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public Account getAccountByMemberId(int memberId) {
        String sql = "SELECT a.*, m.full_name, m.position FROM accounts a "
                   + "JOIN members m ON a.member_id = m.member_id "
                   + "WHERE a.member_id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, memberId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Account acc = new Account();
                    acc.setAccountId(rs.getInt("account_id"));
                    acc.setUsername(rs.getString("username"));
                    acc.setPasswordHash(rs.getString("password_hash"));
                    acc.setRole(rs.getString("role"));
                    acc.setStatus(rs.getString("status"));
                    acc.setMemberId(rs.getInt("member_id"));
                    acc.setCreatedAt(rs.getTimestamp("created_at"));
                    acc.setMemberName(rs.getString("full_name"));
                    acc.setMemberPosition(rs.getString("position"));
                    return acc;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Account> getAllAccounts() {
        List<Account> list = new ArrayList<>();
        String sql = "SELECT a.*, m.full_name, m.position FROM accounts a "
                   + "JOIN members m ON a.member_id = m.member_id "
                   + "ORDER BY a.account_id ASC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Account acc = new Account();
                acc.setAccountId(rs.getInt("account_id"));
                acc.setUsername(rs.getString("username"));
                acc.setPasswordHash(rs.getString("password_hash"));
                acc.setRole(rs.getString("role"));
                acc.setStatus(rs.getString("status"));
                acc.setMemberId(rs.getInt("member_id"));
                acc.setCreatedAt(rs.getTimestamp("created_at"));
                acc.setMemberName(rs.getString("full_name"));
                acc.setMemberPosition(rs.getString("position"));
                list.add(acc);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean insertAccount(Account acc) {
        String sql = "INSERT INTO accounts (username, password_hash, role, status, member_id) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, acc.getUsername());
            ps.setString(2, acc.getPasswordHash());
            ps.setString(3, acc.getRole());
            ps.setString(4, acc.getStatus());
            ps.setInt(5, acc.getMemberId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updatePassword(int accountId, String newPasswordHash) {
        String sql = "UPDATE accounts SET password_hash = ? WHERE account_id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPasswordHash);
            ps.setInt(2, accountId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateStatus(int accountId, String newStatus) {
        String sql = "UPDATE accounts SET status = ? WHERE account_id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setInt(2, accountId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateRole(int accountId, String newRole) {
        String sql = "UPDATE accounts SET role = ? WHERE account_id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newRole);
            ps.setInt(2, accountId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean lockAccountByMemberId(int memberId) {
        String sql = "UPDATE accounts SET status = 'LOCKED' WHERE member_id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, memberId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public int countActiveAdmins() {
        String sql = "SELECT COUNT(*) FROM accounts WHERE role = 'ADMIN' AND status = 'ACTIVE'";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int countTotalAccounts() {
        String sql = "SELECT COUNT(*) FROM accounts";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int countLockedAccounts() {
        String sql = "SELECT COUNT(*) FROM accounts WHERE status = 'LOCKED'";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
}
