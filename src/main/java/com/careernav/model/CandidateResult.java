package com.careernav.model;

import java.util.ArrayList;
import java.util.List;

/** One row of the employer's candidate search (no contact details are exposed). */
public class CandidateResult implements java.io.Serializable {
    private int userId;
    private String name;
    private String qualification;
    private int experience;
    private String interests;
    private List<String> skills = new ArrayList<>();

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getQualification() { return qualification; }
    public void setQualification(String qualification) { this.qualification = qualification; }
    public int getExperience() { return experience; }
    public void setExperience(int experience) { this.experience = experience; }
    public String getInterests() { return interests; }
    public void setInterests(String interests) { this.interests = interests; }
    public List<String> getSkills() { return skills; }
    public void setSkills(List<String> skills) { this.skills = skills; }
}
