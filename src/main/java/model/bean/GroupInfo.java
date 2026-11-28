package model.bean;

public class GroupInfo {
    private int id;
    private String groupName;
    private String goal;
    private String field;
    private String projectDescription;

    public GroupInfo() {
    }

    public GroupInfo(int id, String groupName, String goal, String field, String projectDescription) {
        this.id = id;
        this.groupName = groupName;
        this.goal = goal;
        this.field = field;
        this.projectDescription = projectDescription;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getGroupName() {
        return groupName;
    }

    public void setGroupName(String groupName) {
        this.groupName = groupName;
    }

    public String getGoal() {
        return goal;
    }

    public void setGoal(String goal) {
        this.goal = goal;
    }

    public String getField() {
        return field;
    }

    public void setField(String field) {
        this.field = field;
    }

    public String getProjectDescription() {
        return projectDescription;
    }

    public void setProjectDescription(String projectDescription) {
        this.projectDescription = projectDescription;
    }
}
