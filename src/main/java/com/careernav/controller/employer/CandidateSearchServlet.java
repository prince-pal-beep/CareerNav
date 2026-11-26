package com.careernav.controller.employer;

import com.careernav.controller.BaseServlet;
import com.careernav.dao.UserDAO;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Employers search active candidates by skill and minimum experience. */
@WebServlet("/employer/candidates")
public class CandidateSearchServlet extends BaseServlet {

    @Override protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String skill = param(req, "skill");
        int minExp = Math.max(0, intParam(req, "minExp", 0));
        req.setAttribute("skill", skill);
        req.setAttribute("minExp", minExp);
        req.setAttribute("results", new UserDAO().searchCandidates(skill, minExp));
        forward(req, resp, "employer/candidate-search");
    }
}
