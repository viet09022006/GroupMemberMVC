package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.bean.Member;

public class MemberDAO {

    private String normalizePrivacy(String val, String defaultVal) {
        if (val == null || val.trim().isEmpty()) return defaultVal;
        val = val.trim().toUpperCase();
        if ("1".equals(val) || "TRUE".equals(val)) return "PUBLIC";
        if ("0".equals(val) || "FALSE".equals(val)) return "PRIVATE";
        if ("PUBLIC".equals(val) || "MEMBERS".equals(val) || "PRIVATE".equals(val)) {
            return val;
        }
        return defaultVal;
    }

    private Member mapResultSetToMember(ResultSet rs) throws Exception {
        String emailPriv = normalizePrivacy(rs.getString("is_email_public"), "PUBLIC");
        String phonePriv = normalizePrivacy(rs.getString("is_phone_public"), "PRIVATE");

        return new Member(
            rs.getInt("member_id"),
            rs.getString("full_name"),
            rs.getString("avatar"),
            rs.getString("position"),
            rs.getString("job_role"),
            rs.getString("bio"),
            rs.getString("address"),
            rs.getString("email"),
            emailPriv,
            rs.getString("phone"),
            phonePriv,
            rs.getBoolean("is_deleted"),
            rs.getTimestamp("created_at")
        );
    }

    public List<Member> getAllActiveMembers() {
        List<Member> list = new ArrayList<>();
        String sql = "SELECT * FROM members WHERE is_deleted = 0 ORDER BY member_id ASC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapResultSetToMember(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Member> searchMembers(String keyword) {
        List<Member> list = new ArrayList<>();
        String sql = "SELECT * FROM members WHERE is_deleted = 0 AND (full_name LIKE ? OR position LIKE ? OR job_role LIKE ?) ORDER BY member_id ASC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String searchPattern = "%" + keyword + "%";
            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);
            ps.setString(3, searchPattern);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToMember(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Member getMemberById(int memberId) {
        String sql = "SELECT * FROM members WHERE member_id = ? AND is_deleted = 0";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, memberId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToMember(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public int insertMember(Member m) {
        String sql = "INSERT INTO members (full_name, avatar, position, job_role, bio, address, email, is_email_public, phone, is_phone_public) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, m.getFullName());
            ps.setString(2, m.getAvatar());
            ps.setString(3, m.getPosition());
            ps.setString(4, m.getJobRole());
            ps.setString(5, m.getBio());
            ps.setString(6, m.getAddress());
            ps.setString(7, m.getEmail());
            ps.setString(8, m.getEmailPrivacy());
            ps.setString(9, m.getPhone());
            ps.setString(10, m.getPhonePrivacy());
            int affected = ps.executeUpdate();
            if (affected > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getInt(1);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    // Admin có quyền sửa toàn bộ bao gồm position
    public boolean updateMemberByAdmin(Member m) {
        String sql = "UPDATE members SET full_name = ?, avatar = ?, position = ?, job_role = ?, bio = ?, address = ?, "
                   + "email = ?, is_email_public = ?, phone = ?, is_phone_public = ? WHERE member_id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getFullName());
            ps.setString(2, m.getAvatar());
            ps.setString(3, m.getPosition());
            ps.setString(4, m.getJobRole());
            ps.setString(5, m.getBio());
            ps.setString(6, m.getAddress());
            ps.setString(7, m.getEmail());
            ps.setString(8, m.getEmailPrivacy());
            ps.setString(9, m.getPhone());
            ps.setString(10, m.getPhonePrivacy());
            ps.setInt(11, m.getMemberId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // User chỉ sửa thông tin cá nhân, KHÔNG được sửa position
    public boolean updateMemberByUser(Member m) {
        String sql = "UPDATE members SET full_name = ?, avatar = ?, job_role = ?, bio = ?, address = ?, "
                   + "email = ?, is_email_public = ?, phone = ?, is_phone_public = ? WHERE member_id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getFullName());
            ps.setString(2, m.getAvatar());
            ps.setString(3, m.getJobRole());
            ps.setString(4, m.getBio());
            ps.setString(5, m.getAddress());
            ps.setString(6, m.getEmail());
            ps.setString(7, m.getEmailPrivacy());
            ps.setString(8, m.getPhone());
            ps.setString(9, m.getPhonePrivacy());
            ps.setInt(10, m.getMemberId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Xóa mềm
    public boolean softDeleteMember(int memberId) {
        String sql = "UPDATE members SET is_deleted = 1 WHERE member_id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, memberId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public int countTotalMembers() {
        String sql = "SELECT COUNT(*) FROM members WHERE is_deleted = 0";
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
