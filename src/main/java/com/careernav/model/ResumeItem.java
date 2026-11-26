package com.careernav.model;

import java.util.*;

/** Plain Java Bean for the ResumeItem entity. */
public class ResumeItem implements java.io.Serializable {
    private int itemId;
    private int userId;
    private String section;
    private String title;
    private String organization;
    private String periodText;
    private String details;

    public int getItemId() { return itemId; }
    public void setItemId(int itemId) { this.itemId = itemId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getSection() { return section; }
    public void setSection(String section) { this.section = section; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getOrganization() { return organization; }
    public void setOrganization(String organization) { this.organization = organization; }
    public String getPeriodText() { return periodText; }
    public void setPeriodText(String periodText) { this.periodText = periodText; }
    public String getDetails() { return details; }
    public void setDetails(String details) { this.details = details; }
}
