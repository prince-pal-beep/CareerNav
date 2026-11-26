package com.careernav.dao;

import com.careernav.config.DBConnection;

import com.careernav.model.Feedback;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** Contact-us messages and feedback (simple inserts). */
public class MessageDAO {

    public void saveContact(String name, String email, String message) throws SQLException {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("INSERT INTO contact_messages(name,email,message) VALUES(?,?,?)")) {
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, message);
            ps.executeUpdate();
        }
    }

    public void saveFeedback(int userId, String comments) throws SQLException {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("INSERT INTO feedback(user_id,comments) VALUES(?,?)")) {
            ps.setInt(1, userId);
            ps.setString(2, comments);
            ps.executeUpdate();
        }
    }

    /** Most recent feedback first. */
    public List<Feedback> listFeedback(int limit) throws SQLException {
        List<Feedback> list = new ArrayList<>();
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement(
                 "SELECT f.comments, f.created_on, u.name FROM feedback f " +
                 "LEFT JOIN users u ON u.user_id=f.user_id ORDER BY f.created_on DESC, f.feedback_id DESC LIMIT ?")) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Feedback f = new Feedback();
                    f.setComments(rs.getString("comments"));
                    f.setCreatedOn(rs.getTimestamp("created_on"));
                    String n = rs.getString("name");
                    f.setUserName(n == null ? "Anonymous" : n);
                    list.add(f);
                }
            }
        }
        return list;
    }
}
