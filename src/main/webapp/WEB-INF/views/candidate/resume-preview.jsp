<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Resume preview" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<div class="page-head no-print">
  <div><h2>Resume preview</h2><p>Click <b>Download PDF</b>, then choose "Save as PDF" as the destination.</p></div>
  <div class="d-flex gap-2">
    <a class="btn btn-outline-primary" href="${ctx}/candidate/resume"><i class="bi bi-pencil"></i> Edit</a>
    <button class="btn btn-primary" onclick="window.print()"><i class="bi bi-download"></i> Download PDF</button>
  </div>
</div>
<c:if test="${empty resume.profile.summary and empty resume.experience and empty resume.education and empty resume.projects and empty resume.certifications}">
  <div class="alert alert-warning no-print">Your resume is almost empty. <a href="${ctx}/candidate/resume">Add your details</a> to complete it.</div>
</c:if>
<jsp:include page="/WEB-INF/views/common/resume-document.jsp"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
