package model.bo;

import java.util.List;
import model.bean.Account;
import model.bean.Member;
import model.dao.AccountDAO;
import model.dao.MemberDAO;

public class MemberBO {
    private MemberDAO memberDAO = new MemberDAO();
    private AccountDAO accountDAO = new AccountDAO();

    public List<Member> getAllActiveMembers() {
        return memberDAO.getAllActiveMembers();
    }

    public List<Member> searchMembers(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllActiveMembers();
        }
        return memberDAO.searchMembers(keyword.trim());
    }

    public Member getMemberById(int memberId) {
        return memberDAO.getMemberById(memberId);
    }

    // Nghiệp vụ bảo vệ quyền riêng tư 3 mức: PUBLIC, MEMBERS, PRIVATE
    // 1. PUBLIC: Bất kỳ ai cũng thấy
    // 2. MEMBERS: Phải đăng nhập (User / Admin) mới thấy
    // 3. PRIVATE: Chỉ chính chủ và Admin mới thấy
    public Member getMemberForViewer(int memberId, Account viewer) {
        Member m = memberDAO.getMemberById(memberId);
        if (m == null) return null;

        boolean isOwner = (viewer != null && viewer.getMemberId() == m.getMemberId());
        boolean isAdmin = (viewer != null && viewer.isAdmin());
        boolean isLoggedIn = (viewer != null);

        // Kiểm tra quyền xem Email
        if (!isOwner && !isAdmin) {
            if ("PRIVATE".equalsIgnoreCase(m.getEmailPrivacy())) {
                m.setEmail("[Riêng tư]");
            } else if ("MEMBERS".equalsIgnoreCase(m.getEmailPrivacy()) && !isLoggedIn) {
                m.setEmail("[Chỉ thành viên nhóm]");
            }
        }

        // Kiểm tra quyền xem Số điện thoại
        if (!isOwner && !isAdmin) {
            if ("PRIVATE".equalsIgnoreCase(m.getPhonePrivacy())) {
                m.setPhone("[Riêng tư]");
            } else if ("MEMBERS".equalsIgnoreCase(m.getPhonePrivacy()) && !isLoggedIn) {
                m.setPhone("[Chỉ thành viên nhóm]");
            }
        }

        return m;
    }

    public int addMember(Member m) {
        if (m.getFullName() == null || m.getFullName().trim().isEmpty()) {
            return -1;
        }
        if (m.getPosition() == null || m.getPosition().trim().isEmpty()) {
            m.setPosition("Thành viên");
        }
        if (m.getAvatar() == null || m.getAvatar().trim().isEmpty()) {
            m.setAvatar("default-avatar.png");
        }
        if (m.getEmailPrivacy() == null) m.setEmailPrivacy("PUBLIC");
        if (m.getPhonePrivacy() == null) m.setPhonePrivacy("PRIVATE");
        return memberDAO.insertMember(m);
    }

    public boolean updateMemberByAdmin(Member m) {
        if (m == null || m.getMemberId() <= 0 || m.getFullName() == null || m.getFullName().trim().isEmpty()) return false;
        return memberDAO.updateMemberByAdmin(m);
    }

    public boolean updateMemberByUser(Member m) {
        if (m == null || m.getMemberId() <= 0 || m.getFullName() == null || m.getFullName().trim().isEmpty()) return false;
        return memberDAO.updateMemberByUser(m);
    }

    public String deleteMember(int memberId, Account currentAdmin) {
        Account linkedAcc = accountDAO.getAccountByMemberId(memberId);
        if (linkedAcc != null) {
            if (currentAdmin != null && linkedAcc.getAccountId() == currentAdmin.getAccountId()) {
                return "Bạn không thể tự xóa tài khoản và hồ sơ của chính mình!";
            }

            if (linkedAcc.isAdmin()) {
                int activeAdmins = accountDAO.countActiveAdmins();
                if (activeAdmins <= 1) {
                    return "Không thể xóa Admin cuối cùng của hệ thống!";
                }
            }
        }

        boolean ok = memberDAO.softDeleteMember(memberId);
        if (ok) {
            if (linkedAcc != null) {
                accountDAO.lockAccountByMemberId(memberId);
            }
            return "SUCCESS";
        }
        return "Không thể xóa thành viên. Vui lòng thử lại!";
    }

    public int countTotalMembers() {
        return memberDAO.countTotalMembers();
    }
}
