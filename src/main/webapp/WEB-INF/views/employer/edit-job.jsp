<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Edit Job" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<a href="${ctx}/employer/dashboard" class="small"><i class="bi bi-arrow-left"></i> Back to dashboard</a>
<h2 class="mt-2">Edit Job</h2>
<p class="text-muted small">After saving, the job returns to PENDING until the administrator approves it again.</p>
<form method="post" action="${ctx}/employer/edit-job">
  <input type="hidden" name="jobId" value="${job.jobId}">
  <div class="row">
    <div class="col-md-6 mb-3"><label class="form-label">Job title</label><input name="title" class="form-control" required maxlength="150" value="<c:out value='${job.title}'/>"></div>
    <div class="col-md-6 mb-3"><label class="form-label">Location</label><input name="location" class="form-control" maxlength="100" value="<c:out value='${job.location}'/>"></div>
    <div class="col-md-6 mb-3"><label class="form-label">Required experience (years)</label><input type="number" min="0" name="requiredExperience" class="form-control" value="${job.requiredExperience}"></div>
    <div class="col-md-6 mb-3"><label class="form-label">Salary range</label><input name="salaryRange" class="form-control" maxlength="50" value="<c:out value='${job.salaryRange}'/>"></div>
    <div class="col-12 mb-3"><label class="form-label">Description</label><textarea name="description" rows="4" class="form-control"><c:out value="${job.description}"/></textarea></div>
  </div>
  <label class="form-label">Required skills</label>
  <div class="row mb-3">
    <c:forEach var="s" items="${skills}">
      <div class="col-md-3 col-6"><div class="form-check">
        <input class="form-check-input" type="checkbox" name="skillIds" value="${s.skillId}" id="sk${s.skillId}" ${selected.contains(s.skillId) ? 'checked' : ''}>
        <label class="form-check-label" for="sk${s.skillId}"><c:out value="${s.skillName}"/></label>
      </div></div>
    </c:forEach>
  </div>
  <button class="btn btn-primary">Save changes</button>
</form>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
