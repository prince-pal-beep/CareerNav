package com.careernav.service;

import com.careernav.dao.ResumeDAO;
import com.careernav.dao.UserDAO;
import com.careernav.model.ResumeItem;
import com.careernav.model.ResumeProfile;
import com.careernav.model.User;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/** Assembles everything needed to display a candidate's built resume. */
public class ResumeService {

    public static class Resume {
        private User user;
        private ResumeProfile profile;
        private final List<ResumeItem> experience = new ArrayList<>(), education = new ArrayList<>(),
                projects = new ArrayList<>(), certifications = new ArrayList<>();
        private List<String> skills = new ArrayList<>();

        public User getUser() { return user; }
        public ResumeProfile getProfile() { return profile; }
        public List<ResumeItem> getExperience() { return experience; }
        public List<ResumeItem> getEducation() { return education; }
        public List<ResumeItem> getProjects() { return projects; }
        public List<ResumeItem> getCertifications() { return certifications; }
        public List<String> getSkills() { return skills; }
    }

    public Resume load(int userId) throws SQLException {
        ResumeDAO dao = new ResumeDAO();
        Resume r = new Resume();
        r.user = new UserDAO().findById(userId);
        if (r.user != null) r.user.setPassword(null);          // never expose the hash
        r.profile = dao.getProfile(userId);
        if (r.profile == null) r.profile = new ResumeProfile();
        for (ResumeItem it : dao.listItems(userId)) {
            switch (it.getSection()) {
                case "EXPERIENCE":    r.experience.add(it); break;
                case "EDUCATION":     r.education.add(it); break;
                case "PROJECT":       r.projects.add(it); break;
                case "CERTIFICATION": r.certifications.add(it); break;
                default: break;
            }
        }
        r.skills = dao.getSkillNames(userId);
        return r;
    }
}
