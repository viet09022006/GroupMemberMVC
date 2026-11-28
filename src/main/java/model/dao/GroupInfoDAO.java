package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.bean.GroupInfo;

public class GroupInfoDAO {

    public GroupInfo getGroupInfo() {
        String sql = "SELECT id, group_name, goal, field, project_description FROM group_info WHERE id = 1";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return new GroupInfo(
                    rs.getInt("id"),
                    rs.getString("group_name"),
                    rs.getString("goal"),
                    rs.getString("field"),
                    rs.getString("project_description")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateGroupInfo(GroupInfo g) {
        String sql = "UPDATE group_info SET group_name = ?, goal = ?, field = ?, project_description = ? WHERE id = 1";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, g.getGroupName());
            ps.setString(2, g.getGoal());
            ps.setString(3, g.getField());
            ps.setString(4, g.getProjectDescription());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
