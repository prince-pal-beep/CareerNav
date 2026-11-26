package com.careernav.controller.employer;

import com.careernav.controller.BaseServlet;
import com.careernav.dao.JobDAO;
import com.careernav.dao.SkillDAO;
import com.careernav.model.Employer;
import com.careernav.model.Job;
import com.careernav.model.Skill;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.util.HashSet;
import java.util.Set;

/** Edit or delete a job that belongs to the logged-in employer. An edited job goes back to PENDING for re-approval. */
@WebServlet("/employer/edit-job")
public class EditJobServlet extends BaseServlet {

    @Override protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Employer e = (Employer) req.getSession().getAttribute("employer");
        JobDAO dao = new JobDAO();
        Job job = dao.findById(intParam(req, "jobId", 0));
        if (job == null || job.getEmployerId() != e.getEmployerId()) { resp.sendError(404); return; }
        req.setAttribute("job", job);
        req.setAttribute("skills", new SkillDAO().listAll());
        req.setAttribute("selected", dao.getSkillIds(job.getJobId()));
        forward(req, resp, "employer/edit-job");
    }

    @Override protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Employer e = (Employer) req.getSession().getAttribute("employer");
        JobDAO dao = new JobDAO();
        int jobId = intParam(req, "jobId", 0);

        if ("delete".equals(param(req, "action"))) {
            flash(req, dao.deleteOwned(jobId, e.getEmployerId()) ? "Job deleted." : "Job not found.");
            redirect(req, resp, "/employer/dashboard");
            return;
        }

        String title = param(req, "title");
        if (title.isEmpty()) {
            flash(req, "Job title is required.");
            redirect(req, resp, "/employer/edit-job?jobId=" + jobId);
            return;
        }
        Job j = new Job();
        j.setJobId(jobId);
        j.setEmployerId(e.getEmployerId());
        j.setTitle(limit(title, 150));
        j.setDescription(param(req, "description"));
        j.setLocation(limit(param(req, "location"), 100));
        j.setRequiredExperience(Math.max(0, intParam(req, "requiredExperience", 0)));
        j.setSalaryRange(limit(param(req, "salaryRange"), 50));

        // keep only skill ids that really exist
        Set<Integer> valid = new HashSet<>();
        for (Skill s : new SkillDAO().listAll()) valid.add(s.getSkillId());
        String[] raw = req.getParameterValues("skillIds");
        Set<Integer> chosen = new HashSet<>();
        if (raw != null) {
            for (String r : raw) {
                try { int id = Integer.parseInt(r); if (valid.contains(id)) chosen.add(id); } catch (NumberFormatException ignored) { }
            }
        }
        int[] ids = chosen.stream().mapToInt(Integer::intValue).toArray();

        if (dao.update(j, ids)) flash(req, "Job updated. It will be visible to candidates after admin approval.");
        else flash(req, "Job not found.");
        redirect(req, resp, "/employer/dashboard");
    }

    private static String limit(String s, int max) { return s.length() > max ? s.substring(0, max) : s; }
}
