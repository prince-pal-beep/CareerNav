package com.careernav.controller.candidate;

import com.careernav.controller.BaseServlet;
import com.careernav.service.ResumeService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Print-ready view of the built resume (use the browser's Print -> Save as PDF). */
@WebServlet("/candidate/resume-preview")
public class ResumePreviewServlet extends BaseServlet {
    @Override protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.setAttribute("resume", new ResumeService().load(user(req).getUserId()));
        forward(req, resp, "candidate/resume-preview");
    }
}
