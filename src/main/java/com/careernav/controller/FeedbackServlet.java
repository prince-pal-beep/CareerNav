package com.careernav.controller;

import com.careernav.dao.MessageDAO;
import com.careernav.model.User;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** GET: show recent feedback (public). POST: a logged-in user submits feedback. */
@WebServlet("/feedback")
public class FeedbackServlet extends BaseServlet {

    @Override protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.setAttribute("feedbackList", new MessageDAO().listFeedback(50));
        forward(req, resp, "common/feedback");
    }

    @Override protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        User u = user(req);
        if (u == null) {
            flash(req, "Please log in to submit feedback.");
            redirect(req, resp, "/login");
            return;
        }
        String comments = param(req, "comments");
        if (comments.isEmpty()) {
            flash(req, "Please write your feedback before submitting.");
        } else {
            if (comments.length() > 1000) comments = comments.substring(0, 1000);
            new MessageDAO().saveFeedback(u.getUserId(), comments);
            flash(req, "Thank you for your feedback!");
        }
        redirect(req, resp, "/feedback");
    }
}
