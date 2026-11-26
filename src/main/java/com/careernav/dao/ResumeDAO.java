package com.careernav.dao;

import com.careernav.config.DBConnection;
import com.careernav.model.ResumeFile;
import com.careernav.model.ResumeItem;
import com.careernav.model.ResumeProfile;

import java.io.ByteArrayInputStream;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** Built-resume data (profile + sections) and uploaded resume files. */
public class ResumeDAO {

    // ---------- profile ----------
    public ResumeProfile getProfile(int userId) throws SQLException {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM resumes WHERE user_id=?")) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                ResumeProfile p = new ResumeProfile();
                p.setUserId(userId);
                p.setHeadline(rs.getString("headline"));
                p.setSummary(rs.getString("summary"));
                p.setPhone(rs.getString("phone"));
                p.setLocation(rs.getString("location"));
                p.setLinkedin(rs.getString("linkedin"));
                p.setPortfolio(rs.getString("portfolio"));
                return p;
            }
        }
    }

    public void saveProfile(ResumeProfile p) throws SQLException {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement(
                 "INSERT INTO resumes(user_id,headline,summary,phone,location,linkedin,portfolio) VALUES(?,?,?,?,?,?,?) " +
                 "ON DUPLICATE KEY UPDATE headline=VALUES(headline), summary=VALUES(summary), phone=VALUES(phone), " +
                 "location=VALUES(location), linkedin=VALUES(linkedin), portfolio=VALUES(portfolio)")) {
            ps.setInt(1, p.getUserId());
            ps.setString(2, p.getHeadline());
            ps.setString(3, p.getSummary());
            ps.setString(4, p.getPhone());
            ps.setString(5, p.getLocation());
            ps.setString(6, p.getLinkedin());
            ps.setString(7, p.getPortfolio());
            ps.executeUpdate();
        }
    }

    // ---------- sections (experience / education / projects / certifications) ----------
    public List<ResumeItem> listItems(int userId) throws SQLException {
        List<ResumeItem> list = new ArrayList<>();
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM resume_items WHERE user_id=? ORDER BY item_id")) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ResumeItem it = new ResumeItem();
                    it.setItemId(rs.getInt("item_id"));
                    it.setUserId(userId);
                    it.setSection(rs.getString("section"));
                    it.setTitle(rs.getString("title"));
                    it.setOrganization(rs.getString("organization"));
                    it.setPeriodText(rs.getString("period_text"));
                    it.setDetails(rs.getString("details"));
                    list.add(it);
                }
            }
        }
        return list;
    }

    public void addItem(ResumeItem it) throws SQLException {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement(
                 "INSERT INTO resume_items(user_id,section,title,organization,period_text,details) VALUES(?,?,?,?,?,?)")) {
            ps.setInt(1, it.getUserId());
            ps.setString(2, it.getSection());
            ps.setString(3, it.getTitle());
            ps.setString(4, it.getOrganization());
            ps.setString(5, it.getPeriodText());
            ps.setString(6, it.getDetails());
            ps.executeUpdate();
        }
    }

    public void deleteItem(int itemId, int userId) throws SQLException {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM resume_items WHERE item_id=? AND user_id=?")) {
            ps.setInt(1, itemId);
            ps.setInt(2, userId);
            ps.executeUpdate();
        }
    }

    /** Skill names for the resume, strongest first. */
    public List<String> getSkillNames(int userId) throws SQLException {
        List<String> list = new ArrayList<>();
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement(
                 "SELECT s.skill_name FROM user_skills us JOIN skills s ON s.skill_id=us.skill_id " +
                 "WHERE us.user_id=? ORDER BY us.proficiency_level DESC, s.skill_name")) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(rs.getString(1));
            }
        }
        return list;
    }

    // ---------- uploaded file (stored in the database so it survives cloud restarts) ----------
    public void saveFile(int userId, String fileName, String contentType, byte[] data) throws SQLException {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement(
                 "INSERT INTO resume_files(user_id,file_name,content_type,file_size,file_data) VALUES(?,?,?,?,?) " +
                 "ON DUPLICATE KEY UPDATE file_name=VALUES(file_name), content_type=VALUES(content_type), " +
                 "file_size=VALUES(file_size), file_data=VALUES(file_data), uploaded_on=CURRENT_TIMESTAMP")) {
            ps.setInt(1, userId);
            ps.setString(2, fileName);
            ps.setString(3, contentType);
            ps.setInt(4, data.length);
            ps.setBinaryStream(5, new ByteArrayInputStream(data), data.length);
            ps.executeUpdate();
        }
    }

    /** File details without the bytes. */
    public ResumeFile getFileInfo(int userId) throws SQLException {
        return readFile(userId, false);
    }

    /** File details including the bytes. */
    public ResumeFile getFile(int userId) throws SQLException {
        return readFile(userId, true);
    }

    private ResumeFile readFile(int userId, boolean withData) throws SQLException {
        String cols = withData ? "file_name,content_type,file_size,uploaded_on,file_data"
                               : "file_name,content_type,file_size,uploaded_on";
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT " + cols + " FROM resume_files WHERE user_id=?")) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                ResumeFile f = new ResumeFile();
                f.setUserId(userId);
                f.setFileName(rs.getString("file_name"));
                f.setContentType(rs.getString("content_type"));
                f.setFileSize(rs.getInt("file_size"));
                f.setUploadedOn(rs.getTimestamp("uploaded_on"));
                if (withData) f.setData(rs.getBytes("file_data"));
                return f;
            }
        }
    }

    public void deleteFile(int userId) throws SQLException {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM resume_files WHERE user_id=?")) {
            ps.setInt(1, userId);
            ps.executeUpdate();
        }
    }
}
