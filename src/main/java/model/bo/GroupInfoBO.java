package model.bo;

import model.bean.GroupInfo;
import model.dao.GroupInfoDAO;

public class GroupInfoBO {
    private GroupInfoDAO groupInfoDAO = new GroupInfoDAO();

    public GroupInfo getGroupInfo() {
        return groupInfoDAO.getGroupInfo();
    }

    public boolean updateGroupInfo(GroupInfo g) {
        if (g == null || g.getGroupName() == null || g.getGroupName().trim().isEmpty()) {
            return false;
        }
        return groupInfoDAO.updateGroupInfo(g);
    }
}
