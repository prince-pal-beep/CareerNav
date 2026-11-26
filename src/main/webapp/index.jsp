<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Find your next career move" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<section class="hero-wrap">
  <div class="row align-items-center g-5">
    <div class="col-lg-7">
      <span class="eyebrow">Career guidance &middot; Resume &middot; Jobs</span>
      <h1>Know your next step. <span>Land the right job.</span></h1>
      <p class="lead mt-3">CareerNav matches your skills to careers, shows exactly what to learn next, helps you build a polished resume, and connects you with employers who are hiring.</p>
      <div class="d-flex flex-wrap gap-2 mt-4">
        <a class="btn btn-primary btn-lg" href="${ctx}/register">Create free account</a>
        <a class="btn btn-outline-primary btn-lg" href="${ctx}/login">Log in</a>
      </div>
    </div>
    <div class="col-lg-5">
      <div class="mock-card">
        <div class="d-flex justify-content-between align-items-center mb-2">
          <strong>Your career matches</strong><span class="badge bg-success">Sample</span>
        </div>
        <div class="mock-row"><span>Data Analyst</span><span class="text-success">86%</span></div>
        <div class="mock-row"><span>Software Developer</span><span class="text-primary">72%</span></div>
        <div class="mock-row"><span>Web Developer</span><span class="text-warning">48%</span></div>
        <div class="progress mt-3" style="height:8px"><div class="progress-bar" style="width:72%"></div></div>
        <div class="small text-muted mt-2">Skill readiness: 72%</div>
      </div>
    </div>
  </div>
</section>

<div class="section-title"><h2>Everything you need in one place</h2><p>From figuring out what to do, to getting the interview.</p></div>
<div class="row g-3">
  <div class="col-md-6 col-lg-3"><div class="card card-hover h-100"><div class="card-body"><div class="icon-box"><i class="bi bi-bullseye"></i></div><h5>Career matching</h5><p class="small text-muted mb-0">Careers ranked by how well your skills and interests fit.</p></div></div></div>
  <div class="col-md-6 col-lg-3"><div class="card card-hover h-100"><div class="card-body"><div class="icon-box"><i class="bi bi-bar-chart-steps"></i></div><h5>Skill gap analysis</h5><p class="small text-muted mb-0">See which skills you have and which ones to build.</p></div></div></div>
  <div class="col-md-6 col-lg-3"><div class="card card-hover h-100"><div class="card-body"><div class="icon-box"><i class="bi bi-signpost-split"></i></div><h5>Learning roadmap</h5><p class="small text-muted mb-0">A step-by-step plan with courses and resources.</p></div></div></div>
  <div class="col-md-6 col-lg-3"><div class="card card-hover h-100"><div class="card-body"><div class="icon-box"><i class="bi bi-file-earmark-person"></i></div><h5>Resume builder</h5><p class="small text-muted mb-0">Build a clean resume online, or upload your own.</p></div></div></div>
</div>

<div class="section-title"><h2>How it works</h2></div>
<div class="row g-4 text-center">
  <div class="col-md-3"><div class="step-num">1</div><h6>Create your profile</h6><p class="small text-muted">Add your skills, education and interests.</p></div>
  <div class="col-md-3"><div class="step-num">2</div><h6>Discover careers</h6><p class="small text-muted">Get matches and see what you are missing.</p></div>
  <div class="col-md-3"><div class="step-num">3</div><h6>Build your resume</h6><p class="small text-muted">Create one online or upload a PDF.</p></div>
  <div class="col-md-3"><div class="step-num">4</div><h6>Apply for jobs</h6><p class="small text-muted">Apply with one click and track every application.</p></div>
</div>

<div class="cta-band mt-5">
  <h2 class="text-white">Hiring? Reach candidates who fit.</h2>
  <p class="mb-4 opacity-75">Post jobs, review applicants and their resumes, and shortlist in one dashboard.</p>
  <a class="btn btn-light btn-lg" href="${ctx}/register?role=EMPLOYER">Sign up as an employer</a>
</div>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
