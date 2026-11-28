package model.bo;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.List;
import model.bean.Account;
import model.dao.AccountDAO;

public class AccountBO {
    private AccountDAO accountDAO = new AccountDAO();

    // Băm mật khẩu bằng thuật toán SHA-256 chuẩn
    public static String hashPassword(String password) {
        if (password == null) return "";
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes(StandardCharsets.UTF_8));
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (Exception e) {
            throw new RuntimeException("Lỗi băm mật khẩu: " + e.getMessage(), e);
        }
    }

    // Nghiệp vụ đăng nhập
    public String checkLogin(String username, String password) {
        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            return "Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu!";
        }

        Account acc = accountDAO.getAccountByUsername(username.trim());
        if (acc == null) {
            return "Tài khoản không tồn tại!";
        }

        String inputHash = hashPassword(password);
        if (!acc.getPasswordHash().equalsIgnoreCase(inputHash)) {
            return "Mật khẩu không chính xác!";
        }

        if (acc.isLocked()) {
            return "Tài khoản của bạn đã bị KHÓA bởi Quản trị viên!";
        }

        return "SUCCESS";
    }

    public Account getAccountByUsername(String username) {
        return accountDAO.getAccountByUsername(username);
    }

    public Account getAccountById(int accountId) {
        return accountDAO.getAccountById(accountId);
    }

    public Account getAccountByMemberId(int memberId) {
        return accountDAO.getAccountByMemberId(memberId);
    }

    public List<Account> getAllAccounts() {
        return accountDAO.getAllAccounts();
    }

    // Admin cấp tài khoản cho thành viên
    public String createAccount(String username, String password, String role, int memberId) {
        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            return "Tên đăng nhập và mật khẩu không được để trống!";
        }
        if (username.length() < 3) {
            return "Tên đăng nhập phải có ít nhất 3 ký tự!";
        }
        if (password.length() < 6) {
            return "Mật khẩu phải có ít nhất 6 ký tự!";
        }

        if (accountDAO.getAccountByUsername(username.trim()) != null) {
            return "Tên đăng nhập đã tồn tại, vui lòng chọn tên khác!";
        }

        if (accountDAO.getAccountByMemberId(memberId) != null) {
            return "Thành viên này đã được cấp tài khoản từ trước!";
        }

        Account acc = new Account();
        acc.setUsername(username.trim());
        acc.setPasswordHash(hashPassword(password));
        acc.setRole("ADMIN".equalsIgnoreCase(role) ? "ADMIN" : "USER");
        acc.setStatus("ACTIVE");
        acc.setMemberId(memberId);

        boolean ok = accountDAO.insertAccount(acc);
        return ok ? "SUCCESS" : "Không thể tạo tài khoản. Vui lòng thử lại!";
    }

    // Đổi mật khẩu cá nhân
    public String changePassword(int accountId, String oldPassword, String newPassword, String confirmPassword) {
        Account acc = accountDAO.getAccountById(accountId);
        if (acc == null) {
            return "Tài khoản không tồn tại!";
        }

        String oldHash = hashPassword(oldPassword);
        if (!acc.getPasswordHash().equalsIgnoreCase(oldHash)) {
            return "Mật khẩu hiện tại không chính xác!";
        }

        if (newPassword == null || newPassword.length() < 6) {
            return "Mật khẩu mới phải có ít nhất 6 ký tự!";
        }

        if (!newPassword.equals(confirmPassword)) {
            return "Mật khẩu xác nhận không khớp!";
        }

        boolean ok = accountDAO.updatePassword(accountId, hashPassword(newPassword));
        return ok ? "SUCCESS" : "Không thể cập nhật mật khẩu. Vui lòng thử lại!";
    }

    // Admin reset mật khẩu cho User
    public String resetPasswordByAdmin(int accountId, String newPassword) {
        if (newPassword == null || newPassword.length() < 6) {
            return "Mật khẩu mới phải có ít nhất 6 ký tự!";
        }
        boolean ok = accountDAO.updatePassword(accountId, hashPassword(newPassword));
        return ok ? "SUCCESS" : "Lỗi khi reset mật khẩu!";
    }

    // Khóa / Mở khóa tài khoản (Quy tắc an toàn)
    public String toggleStatus(int accountId, Account currentAdmin) {
        Account targetAcc = accountDAO.getAccountById(accountId);
        if (targetAcc == null) {
            return "Tài khoản không tồn tại!";
        }

        // Quy tắc: Admin không được tự khóa chính mình
        if (currentAdmin != null && targetAcc.getAccountId() == currentAdmin.getAccountId()) {
            return "Bạn không thể tự khóa tài khoản của chính mình!";
        }

        // Quy tắc: Không khóa Admin cuối cùng
        if ("ACTIVE".equals(targetAcc.getStatus()) && targetAcc.isAdmin()) {
            if (accountDAO.countActiveAdmins() <= 1) {
                return "Không thể khóa tài khoản Admin duy nhất còn hoạt động!";
            }
        }

        String newStatus = "ACTIVE".equals(targetAcc.getStatus()) ? "LOCKED" : "ACTIVE";
        boolean ok = accountDAO.updateStatus(accountId, newStatus);
        return ok ? "SUCCESS" : "Lỗi khi cập nhật trạng thái tài khoản!";
    }

    // Thay đổi quyền (Role)
    public String changeRole(int accountId, String newRole, Account currentAdmin) {
        Account targetAcc = accountDAO.getAccountById(accountId);
        if (targetAcc == null) {
            return "Tài khoản không tồn tại!";
        }

        // Admin không được tự hạ quyền chính mình
        if (currentAdmin != null && targetAcc.getAccountId() == currentAdmin.getAccountId()) {
            return "Bạn không thể tự thay đổi quyền hạn của chính mình!";
        }

        // Không hạ quyền Admin cuối cùng
        if ("USER".equalsIgnoreCase(newRole) && targetAcc.isAdmin()) {
            if (accountDAO.countActiveAdmins() <= 1) {
                return "Không thể hạ quyền Admin duy nhất còn lại của hệ thống!";
            }
        }

        boolean ok = accountDAO.updateRole(accountId, "ADMIN".equalsIgnoreCase(newRole) ? "ADMIN" : "USER");
        return ok ? "SUCCESS" : "Lỗi khi cập nhật quyền hạn!";
    }

    public int countTotalAccounts() {
        return accountDAO.countTotalAccounts();
    }

    public int countLockedAccounts() {
        return accountDAO.countLockedAccounts();
    }
}
