<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Applicants" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<a href="${ctx}/employer/dashboard" class="small"><i class="bi bi-arrow-left"></i> Back to dashboard</a>
<div class="page-head mt-2"><div><h2>Applicants</h2><p><c:out value="${job.title}"/></p></div></div>
<div class="table-responsive">
<table class="table table-striped align-middle">
  <thead><tr><th>Candidate</th><th>Qualification</th><th>Exp.</th><th>Applied</th><th>Resume</th><th>Status</th><th>Update</th></tr></thead>
  <tbody>
  <c:forEach var="a" items="${applicants}">
    <tr>
      <td><div class="fw-semibold"><c:out value="${a.applicantName}"/></div><div class="small text-muted"><c:out value="${a.applicantEmail}"/></div></td>
      <td><c:out value="${a.applicantQualification}"/></td><td>${a.applicantExperience} yr</td>
      <td><fmt:formatDate value="${a.applicationDate}" pattern="dd MMM yyyy"/></td>
      <td class="text-nowrap">
        <c:if test="${a.hasResumeFile}"><a class="btn btn-sm btn-outline-primary mb-1" target="_blank" href="${ctx}/employer/resume?userId=${a.userId}&type=file"><i class="bi bi-file-earmark-arrow-down"></i> Uploaded</a></c:if>
        <c:if test="${a.hasBuiltResume}"><a class="btn btn-sm btn-outline-secondary mb-1" href="${ctx}/employer/resume?userId=${a.userId}&type=profile"><i class="bi bi-file-earmark-person"></i> Profile</a></c:if>
        <c:if test="${not a.hasResumeFile and not a.hasBuiltResume}"><span class="text-muted small">None</span></c:if>
      </td>
      <td><span class="badge bg-${a.status == 'SELECTED' ? 'success' : a.status == 'REJECTED' ? 'danger' : a.status == 'SHORTLISTED' ? 'info text-dark' : 'secondary'}">${a.status}</span></td>
      <td>
        <form method="post" action="${ctx}/employer/applicants" class="d-flex gap-1">
          <input type="hidden" name="applicationId" value="${a.applicationId}">
          <input type="hidden" name="jobId" value="${job.jobId}">
          <select name="status" class="form-select form-select-sm">
            <c:forEach var="s" items="${statuses}"><option value="${s}" ${s == a.status ? 'selected' : ''}>${s}</option></c:forEach>
          </select>
          <button class="btn btn-sm btn-primary">Save</button>
        </form>
      </td>
    </tr>
  </c:forEach>
  <c:if test="${empty applicants}"><tr><td colspan="7" class="text-muted">No applications yet.</td></tr></c:if>
  </tbody>
</table>
</div>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
