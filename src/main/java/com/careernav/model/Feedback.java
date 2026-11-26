package com.careernav.model;

/** Plain Java Bean for a feedback entry shown on the Feedback page. */
public class Feedback implements java.io.Serializable {
    private String userName;
    private String comments;
    private java.sql.Timestamp createdOn;

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }
    public String getComments() { return comments; }
    public void setComments(String comments) { this.comments = comments; }
    public java.sql.Timestamp getCreatedOn() { return createdOn; }
    public void setCreatedOn(java.sql.Timestamp createdOn) { this.createdOn = createdOn; }
}
