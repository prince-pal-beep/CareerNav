package com.careernav.controller.employer;

import com.careernav.controller.BaseServlet;
import com.careernav.dao.UserDAO;
import com.careernav.model.Employer;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Company profile: the employer views and updates company name, contact email and contact number. */
@WebServlet("/employer/profile")
public class EmployerProfileServlet extends BaseServlet {

    @Override protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.setAttribute("company", new UserDAO().findEmployerByUserId(user(req).getUserId()));
        forward(req, resp, "employer/company-profile");
    }

    @Override protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        UserDAO dao = new UserDAO();
        Employer e = dao.findEmployerByUserId(user(req).getUserId());
        String name = param(req, "companyName"), email = param(req, "email");
        if (name.isEmpty()) {
            req.setAttribute("error", "Company name is required.");
        } else if (!email.isEmpty() && !email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
            req.setAttribute("error", "Enter a valid contact email.");
        } else {
            e.setCompanyName(limit(name, 150));
            e.setEmail(email.isEmpty() ? user(req).getEmail() : limit(email, 100));
            e.setContactNo(limit(param(req, "contactNo"), 20));
            dao.updateEmployer(e);
            req.getSession().setAttribute("employer", e);          // keep the session copy in step
            flash(req, "Company profile updated.");
            redirect(req, resp, "/employer/profile");
            return;
        }
        req.setAttribute("company", e);
        forward(req, resp, "employer/company-profile");
    }

    private static String limit(String s, int max) { return s.length() > max ? s.substring(0, max) : s; }
}
