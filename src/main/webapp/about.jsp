<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="About" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<div class="page-head"><div><h2>About CareerNav</h2><p>Career guidance, skills and hiring in one simple platform.</p></div></div>
<p class="lead text-muted" style="max-width:48rem">Choosing a career and getting hired shouldn't feel like guesswork. CareerNav helps people see where their skills fit, what to learn next, and how to present themselves to employers.</p>
<div class="row g-3 mt-2">
  <div class="col-md-4"><div class="card h-100"><div class="card-body"><div class="icon-box"><i class="bi bi-person"></i></div><h5>For candidates</h5>
    <p class="small text-muted mb-0">Build a skill profile, get ranked career matches, follow a learning roadmap, create or upload your resume, and apply for jobs while tracking each application.</p></div></div></div>
  <div class="col-md-4"><div class="card h-100"><div class="card-body"><div class="icon-box"><i class="bi bi-building"></i></div><h5>For employers</h5>
    <p class="small text-muted mb-0">Post jobs with the skills you need, review applicants and their resumes, and move candidates through shortlisted, selected or rejected.</p></div></div></div>
  <div class="col-md-4"><div class="card h-100"><div class="card-body"><div class="icon-box"><i class="bi bi-shield-check"></i></div><h5>Quality &amp; safety</h5>
    <p class="small text-muted mb-0">Job posts are reviewed by administrators before going live, passwords are stored securely, and resumes are visible only to employers you apply to.</p></div></div></div>
</div>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
