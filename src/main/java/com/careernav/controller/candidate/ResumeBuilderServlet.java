package com.careernav.controller.candidate;

import com.careernav.controller.BaseServlet;
import com.careernav.dao.ResumeDAO;
import com.careernav.model.ResumeItem;
import com.careernav.model.ResumeProfile;
import com.careernav.service.ResumeService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.util.*;

/** Resume hub: upload card, basic details form, and the experience / education / project / certification sections. */
@WebServlet("/candidate/resume")
public class ResumeBuilderServlet extends BaseServlet {

    private static final Map<String, String> SECTIONS = new LinkedHashMap<>();
    private static final Map<String, String> TITLE_LABEL = new HashMap<>(), ORG_LABEL = new HashMap<>(), PERIOD_HINT = new HashMap<>();
    static {
        SECTIONS.put("EXPERIENCE", "Work Experience");
        SECTIONS.put("EDUCATION", "Education");
        SECTIONS.put("PROJECT", "Projects");
        SECTIONS.put("CERTIFICATION", "Certifications");
        TITLE_LABEL.put("EXPERIENCE", "Job title");      ORG_LABEL.put("EXPERIENCE", "Company");
        TITLE_LABEL.put("EDUCATION", "Degree / course"); ORG_LABEL.put("EDUCATION", "College / university");
        TITLE_LABEL.put("PROJECT", "Project name");      ORG_LABEL.put("PROJECT", "Technologies / link");
        TITLE_LABEL.put("CERTIFICATION", "Certification"); ORG_LABEL.put("CERTIFICATION", "Issued by");
        PERIOD_HINT.put("EXPERIENCE", "e.g. Jun 2023 - Present");
        PERIOD_HINT.put("EDUCATION", "e.g. 2021 - 2024");
        PERIOD_HINT.put("PROJECT", "e.g. 2024");
        PERIOD_HINT.put("CERTIFICATION", "e.g. 2025");
    }

    @Override protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int uid = user(req).getUserId();
        ResumeService.Resume r = new ResumeService().load(uid);
        Map<String, List<ResumeItem>> bySection = new HashMap<>();
        bySection.put("EXPERIENCE", r.getExperience());
        bySection.put("EDUCATION", r.getEducation());
        bySection.put("PROJECT", r.getProjects());
        bySection.put("CERTIFICATION", r.getCertifications());

        req.setAttribute("resume", r);
        req.setAttribute("file", new ResumeDAO().getFileInfo(uid));
        req.setAttribute("sections", SECTIONS);
        req.setAttribute("itemsBySection", bySection);
        req.setAttribute("titleLabel", TITLE_LABEL);
        req.setAttribute("orgLabel", ORG_LABEL);
        req.setAttribute("periodHint", PERIOD_HINT);
        forward(req, resp, "candidate/resume");
    }

    @Override protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int uid = user(req).getUserId();
        ResumeDAO dao = new ResumeDAO();
        switch (param(req, "action")) {
            case "saveBasics": {
                ResumeProfile p = new ResumeProfile();
                p.setUserId(uid);
                p.setHeadline(limit(param(req, "headline"), 150));
                p.setSummary(limit(param(req, "summary"), 2000));
                p.setPhone(limit(param(req, "phone"), 30));
                p.setLocation(limit(param(req, "location"), 100));
                p.setLinkedin(limit(param(req, "linkedin"), 200));
                p.setPortfolio(limit(param(req, "portfolio"), 200));
                dao.saveProfile(p);
                flash(req, "Resume details saved.");
                break;
            }
            case "addItem": {
                String section = param(req, "section");
                String title = param(req, "title");
                if (!SECTIONS.containsKey(section) || title.isEmpty()) {
                    flash(req, "Please fill in the required field.");
                    break;
                }
                ResumeItem it = new ResumeItem();
                it.setUserId(uid);
                it.setSection(section);
                it.setTitle(limit(title, 150));
                it.setOrganization(limit(param(req, "organization"), 150));
                it.setPeriodText(limit(param(req, "periodText"), 60));
                it.setDetails(limit(param(req, "details"), 2000));
                dao.addItem(it);
                flash(req, "Added to " + SECTIONS.get(section) + ".");
                break;
            }
            case "deleteItem":
                dao.deleteItem(intParam(req, "itemId", 0), uid);
                flash(req, "Entry removed.");
                break;
            default:
                break;
        }
        redirect(req, resp, "/candidate/resume");
    }

    private static String limit(String s, int max) { return s.length() > max ? s.substring(0, max) : s; }
}
