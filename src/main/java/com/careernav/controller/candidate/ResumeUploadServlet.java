package com.careernav.controller.candidate;

import com.careernav.controller.BaseServlet;
import com.careernav.dao.ResumeDAO;
import com.careernav.model.ResumeFile;

import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.file.Paths;

/** GET: download my uploaded resume.  POST (multipart): upload / replace.  POST action=delete: remove. */
@WebServlet("/candidate/resume-upload")
@MultipartConfig(maxFileSize = ResumeUploadServlet.MAX_BYTES, maxRequestSize = ResumeUploadServlet.MAX_BYTES + 100 * 1024)
public class ResumeUploadServlet extends BaseServlet {

    static final int MAX_BYTES = 2 * 1024 * 1024;   // 2 MB

    @Override protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        ResumeFile f = new ResumeDAO().getFile(user(req).getUserId());
        if (f == null) { resp.sendError(404, "No resume uploaded"); return; }
        sendResumeFile(resp, f);
    }

    @Override protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int uid = user(req).getUserId();
        ResumeDAO dao = new ResumeDAO();
        try {
            String ct = req.getContentType();
            if (ct != null && ct.toLowerCase().startsWith("multipart/")) {
                flash(req, upload(req, uid, dao));
            } else if ("delete".equals(param(req, "action"))) {
                dao.deleteFile(uid);
                flash(req, "Uploaded resume removed.");
            }
        } catch (IllegalStateException tooBig) {
            flash(req, "File is too large. Maximum size is 2 MB.");
        }
        redirect(req, resp, "/candidate/resume");
    }

    private String upload(HttpServletRequest req, int uid, ResumeDAO dao) throws Exception {
        Part part = req.getPart("resumeFile");
        if (part == null || part.getSize() == 0) return "Please choose a file to upload.";

        String original = part.getSubmittedFileName() == null ? "resume" : Paths.get(part.getSubmittedFileName()).getFileName().toString();
        String lower = original.toLowerCase();
        String type;
        if (lower.endsWith(".pdf")) type = "application/pdf";
        else if (lower.endsWith(".docx")) type = "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
        else if (lower.endsWith(".doc")) type = "application/msword";
        else return "Only PDF, DOC and DOCX files are allowed.";

        byte[] data = readAll(part.getInputStream());
        if (data == null) return "File is too large. Maximum size is 2 MB.";
        if (!looksLike(type, data)) return "That file does not look like a valid " + type.substring(type.lastIndexOf('/') + 1).toUpperCase() + " document.";

        dao.saveFile(uid, original.length() > 255 ? original.substring(0, 255) : original, type, data);
        return "Resume uploaded successfully.";
    }

    /** Reads at most MAX_BYTES; returns null when the stream is longer. */
    private byte[] readAll(InputStream in) throws Exception {
        try (InputStream is = in; ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            byte[] buf = new byte[8192];
            int n;
            while ((n = is.read(buf)) != -1) {
                out.write(buf, 0, n);
                if (out.size() > MAX_BYTES) return null;
            }
            return out.toByteArray();
        }
    }

    /** Checks the file's first bytes so a renamed .exe cannot be stored as a resume. */
    private boolean looksLike(String type, byte[] d) {
        if (d.length < 4) return false;
        if (type.equals("application/pdf")) return d[0] == '%' && d[1] == 'P' && d[2] == 'D' && d[3] == 'F';
        if (type.equals("application/msword")) return (d[0] & 0xFF) == 0xD0 && (d[1] & 0xFF) == 0xCF && (d[2] & 0xFF) == 0x11 && (d[3] & 0xFF) == 0xE0;
        return d[0] == 'P' && d[1] == 'K' && d[2] == 3 && d[3] == 4;      // .docx is a zip file
    }
}
