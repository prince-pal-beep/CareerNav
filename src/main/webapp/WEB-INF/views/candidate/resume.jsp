<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="My resume" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="page-head">
  <div><h2>My resume</h2><p>Upload an existing resume, or build one here with your details.</p></div>
  <a class="btn btn-primary" href="${ctx}/candidate/resume-preview"><i class="bi bi-eye"></i> Preview &amp; download PDF</a>
</div>

<div class="row g-3 mb-3">
  <!-- Upload -->
  <div class="col-lg-7"><div class="card h-100"><div class="card-body">
    <h5><i class="bi bi-cloud-arrow-up me-1 text-primary"></i> Upload a resume</h5>
    <p class="small text-muted">PDF, DOC or DOCX, up to 2 MB. Employers you apply to can view it.</p>
    <c:if test="${not empty file}">
      <div class="d-flex justify-content-between align-items-center border rounded-3 p-3 mb-3 bg-light">
        <div>
          <div class="fw-semibold"><i class="bi bi-file-earmark-text me-1"></i> <c:out value="${file.fileName}"/></div>
          <div class="small text-muted"><fmt:formatNumber value="${file.fileSize / 1024}" maxFractionDigits="0"/> KB &middot; uploaded <fmt:formatDate value="${file.uploadedOn}" pattern="dd MMM yyyy"/></div>
        </div>
        <div class="d-flex gap-2">
          <a class="btn btn-sm btn-outline-primary" href="${ctx}/candidate/resume-upload" target="_blank">View</a>
          <form method="post" action="${ctx}/candidate/resume-upload" data-confirm="Remove the uploaded resume?">
            <input type="hidden" name="action" value="delete"><button class="btn btn-sm btn-outline-danger">Remove</button>
          </form>
        </div>
      </div>
    </c:if>
    <form method="post" action="${ctx}/candidate/resume-upload" enctype="multipart/form-data" class="upload-zone">
      <label class="form-label">${empty file ? 'Choose a file' : 'Replace with a new file'}</label>
      <div class="input-group">
        <input type="file" name="resumeFile" class="form-control" accept=".pdf,.doc,.docx" required>
        <button class="btn btn-primary">Upload</button>
      </div>
    </form>
  </div></div></div>

  <!-- Checklist -->
  <div class="col-lg-5"><div class="card h-100"><div class="card-body">
    <h5><i class="bi bi-list-check me-1 text-primary"></i> Resume checklist</h5>
    <ul class="list-unstyled small mb-0 mt-3">
      <li class="mb-2"><i class="bi ${not empty resume.profile.headline ? 'bi-check-circle-fill text-success' : 'bi-circle text-muted'}"></i> Headline</li>
      <li class="mb-2"><i class="bi ${not empty resume.profile.summary ? 'bi-check-circle-fill text-success' : 'bi-circle text-muted'}"></i> Professional summary</li>
      <li class="mb-2"><i class="bi ${not empty resume.skills ? 'bi-check-circle-fill text-success' : 'bi-circle text-muted'}"></i> Skills <a href="${ctx}/candidate/profile">(edit in profile)</a></li>
      <li class="mb-2"><i class="bi ${not empty resume.education ? 'bi-check-circle-fill text-success' : 'bi-circle text-muted'}"></i> Education</li>
      <li class="mb-2"><i class="bi ${not empty resume.experience or not empty resume.projects ? 'bi-check-circle-fill text-success' : 'bi-circle text-muted'}"></i> Experience or projects</li>
      <li><i class="bi ${not empty file or not empty resume.education ? 'bi-check-circle-fill text-success' : 'bi-circle text-muted'}"></i> A resume employers can open</li>
    </ul>
  </div></div></div>
</div>

<!-- Basic details -->
<div class="card mb-3"><div class="card-body">
  <h5 class="mb-3"><i class="bi bi-person-vcard me-1 text-primary"></i> Basic details</h5>
  <form method="post" action="${ctx}/candidate/resume">
    <input type="hidden" name="action" value="saveBasics">
    <div class="row">
      <div class="col-md-6 mb-3"><label class="form-label">Professional headline</label>
        <input name="headline" class="form-control" maxlength="150" placeholder="e.g. Junior Data Analyst" value="<c:out value='${resume.profile.headline}'/>"></div>
      <div class="col-md-6 mb-3"><label class="form-label">Location</label>
        <input name="location" class="form-control" maxlength="100" placeholder="City, Country" value="<c:out value='${resume.profile.location}'/>"></div>
      <div class="col-md-4 mb-3"><label class="form-label">Phone</label>
        <input name="phone" class="form-control" maxlength="30" value="<c:out value='${resume.profile.phone}'/>"></div>
      <div class="col-md-4 mb-3"><label class="form-label">LinkedIn</label>
        <input name="linkedin" class="form-control" maxlength="200" placeholder="linkedin.com/in/you" value="<c:out value='${resume.profile.linkedin}'/>"></div>
      <div class="col-md-4 mb-3"><label class="form-label">Portfolio / GitHub</label>
        <input name="portfolio" class="form-control" maxlength="200" placeholder="github.com/you" value="<c:out value='${resume.profile.portfolio}'/>"></div>
      <div class="col-12 mb-3"><label class="form-label">Professional summary</label>
        <textarea name="summary" rows="4" class="form-control" maxlength="2000" placeholder="2-4 lines about who you are and what you are looking for."><c:out value="${resume.profile.summary}"/></textarea></div>
    </div>
    <p class="small text-muted">Your name and email come from your account. Skills are taken from your profile.</p>
    <button class="btn btn-primary">Save details</button>
  </form>
</div></div>

<!-- Sections -->
<c:forEach var="sec" items="${sections}">
  <div class="card mb-3"><div class="card-body">
    <div class="d-flex justify-content-between align-items-center mb-2">
      <h5 class="mb-0"><c:out value="${sec.value}"/></h5>
      <button class="btn btn-sm btn-outline-primary" type="button" data-bs-toggle="collapse" data-bs-target="#add-${sec.key}"><i class="bi bi-plus-lg"></i> Add</button>
    </div>

    <c:forEach var="it" items="${itemsBySection[sec.key]}">
      <div class="entry-row">
        <div>
          <div class="fw-semibold"><c:out value="${it.title}"/><c:if test="${not empty it.organization}"> <span class="text-muted fw-normal">&middot; <c:out value="${it.organization}"/></span></c:if></div>
          <c:if test="${not empty it.periodText}"><div class="small text-muted"><c:out value="${it.periodText}"/></div></c:if>
          <c:if test="${not empty it.details}"><div class="small mt-1" style="white-space:pre-line"><c:out value="${it.details}"/></div></c:if>
        </div>
        <form method="post" action="${ctx}/candidate/resume" data-confirm="Remove this entry?">
          <input type="hidden" name="action" value="deleteItem"><input type="hidden" name="itemId" value="${it.itemId}">
          <button class="btn btn-sm btn-outline-danger" title="Remove"><i class="bi bi-trash"></i></button>
        </form>
      </div>
    </c:forEach>
    <c:if test="${empty itemsBySection[sec.key]}"><p class="text-muted small mb-0">Nothing added yet.</p></c:if>

    <div class="collapse mt-3" id="add-${sec.key}">
      <form method="post" action="${ctx}/candidate/resume" class="border rounded-3 p-3 bg-light">
        <input type="hidden" name="action" value="addItem"><input type="hidden" name="section" value="${sec.key}">
        <div class="row">
          <div class="col-md-6 mb-2"><label class="form-label"><c:out value="${titleLabel[sec.key]}"/> *</label><input name="title" class="form-control" required maxlength="150"></div>
          <div class="col-md-6 mb-2"><label class="form-label"><c:out value="${orgLabel[sec.key]}"/></label><input name="organization" class="form-control" maxlength="150"></div>
          <div class="col-md-6 mb-2"><label class="form-label">Period</label><input name="periodText" class="form-control" maxlength="60" placeholder="<c:out value='${periodHint[sec.key]}'/>"></div>
          <div class="col-12 mb-2"><label class="form-label">Details</label><textarea name="details" rows="3" class="form-control" maxlength="2000" placeholder="What you did, achievements, results..."></textarea></div>
        </div>
        <button class="btn btn-primary btn-sm">Save entry</button>
      </form>
    </div>
  </div></div>
</c:forEach>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
