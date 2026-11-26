package com.careernav.controller.employer;

import com.careernav.controller.BaseServlet;
import com.careernav.dao.ApplicationDAO;
import com.careernav.dao.ResumeDAO;
import com.careernav.model.Employer;
import com.careernav.model.ResumeFile;
import com.careernav.service.ResumeService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Lets an employer open the resume of a candidate who applied to one of their jobs. */
@WebServlet("/employer/resume")
public class ApplicantResumeServlet extends BaseServlet {

    @Override protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Employer e = (Employer) req.getSession().getAttribute("employer");
        int candidateId = intParam(req, "userId", 0);
        if (candidateId <= 0 || !new ApplicationDAO().employerCanView(e.getEmployerId(), candidateId)) {
            resp.sendError(403, "You can only view resumes of candidates who applied to your jobs.");
            return;
        }
        if ("file".equals(param(req, "type"))) {
            ResumeFile f = new ResumeDAO().getFile(candidateId);
            if (f == null) { resp.sendError(404, "This candidate has not uploaded a resume."); return; }
            sendResumeFile(resp, f);
            return;
        }
        req.setAttribute("resume", new ResumeService().load(candidateId));
        forward(req, resp, "employer/resume-view");
    }
}
