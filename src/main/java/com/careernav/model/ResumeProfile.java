package com.careernav.model;

import java.util.*;

/** Plain Java Bean for the ResumeProfile entity. */
public class ResumeProfile implements java.io.Serializable {
    private int userId;
    private String headline;
    private String summary;
    private String phone;
    private String location;
    private String linkedin;
    private String portfolio;

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getHeadline() { return headline; }
    public void setHeadline(String headline) { this.headline = headline; }
    public String getSummary() { return summary; }
    public void setSummary(String summary) { this.summary = summary; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public String getLinkedin() { return linkedin; }
    public void setLinkedin(String linkedin) { this.linkedin = linkedin; }
    public String getPortfolio() { return portfolio; }
    public void setPortfolio(String portfolio) { this.portfolio = portfolio; }
}
