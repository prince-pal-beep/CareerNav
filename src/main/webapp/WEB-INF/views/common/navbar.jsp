<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="role" value="${sessionScope.user.role}"/>
<c:set var="u" value="${empty requestScope['javax.servlet.forward.servlet_path'] ? pageContext.request.servletPath : requestScope['javax.servlet.forward.servlet_path']}"/>
<nav class="navbar navbar-expand-lg app-nav">
  <div class="container">
    <a class="navbar-brand" href="${ctx}/index.jsp"><span class="brand-mark"><i class="bi bi-compass"></i></span> CareerNav</a>
    <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#nav"><span class="navbar-toggler-icon"></span></button>
    <div class="collapse navbar-collapse" id="nav">
      <ul class="navbar-nav me-auto ms-lg-3">
        <c:choose>
          <c:when test="${role == 'CANDIDATE'}">
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/candidate/profile') ? 'active' : ''}" href="${ctx}/candidate/profile">Profile</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/candidate/resume') ? 'active' : ''}" href="${ctx}/candidate/resume">Resume</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/candidate/recommendations') ? 'active' : ''}" href="${ctx}/candidate/recommendations">Careers</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/candidate/skill-gap') ? 'active' : ''}" href="${ctx}/candidate/skill-gap">Skill Gap</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/candidate/roadmap') ? 'active' : ''}" href="${ctx}/candidate/roadmap">Roadmap</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/candidate/jobs') ? 'active' : ''}" href="${ctx}/candidate/jobs">Jobs</a></li>
          </c:when>
          <c:when test="${role == 'EMPLOYER'}">
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/employer/dashboard') || fn:startsWith(u,'/employer/applicants') ? 'active' : ''}" href="${ctx}/employer/dashboard">Dashboard</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/employer/post-job') ? 'active' : ''}" href="${ctx}/employer/post-job">Post a job</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/employer/candidates') ? 'active' : ''}" href="${ctx}/employer/candidates">Candidates</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/employer/profile') ? 'active' : ''}" href="${ctx}/employer/profile">Company</a></li>
          </c:when>
          <c:when test="${role == 'ADMIN'}">
            <li class="nav-item"><a class="nav-link ${u == '/admin/dashboard' && param.view != 'reports' ? 'active' : ''}" href="${ctx}/admin/dashboard">Dashboard</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/admin/careers') ? 'active' : ''}" href="${ctx}/admin/careers">Careers</a></li>
            <li class="nav-item"><a class="nav-link ${fn:startsWith(u,'/admin/skills') ? 'active' : ''}" href="${ctx}/admin/skills">Skills</a></li>
            <li class="nav-item"><a class="nav-link ${param.view == 'reports' ? 'active' : ''}" href="${ctx}/admin/dashboard?view=reports">Reports</a></li>
          </c:when>
          <c:otherwise>
            <li class="nav-item"><a class="nav-link" href="${ctx}/index.jsp">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="${ctx}/about.jsp">About</a></li>
            <li class="nav-item"><a class="nav-link" href="${ctx}/feedback">Feedback</a></li>
            <li class="nav-item"><a class="nav-link" href="${ctx}/contact.jsp">Contact</a></li>
          </c:otherwise>
        </c:choose>
      </ul>
      <ul class="navbar-nav align-items-lg-center">
        <c:choose>
          <c:when test="${not empty sessionScope.user}">
            <li class="nav-item me-lg-2"><span class="user-chip"><span class="avatar"><c:out value="${fn:toUpperCase(fn:substring(sessionScope.user.name,0,1))}"/></span><c:out value="${sessionScope.user.name}"/></span></li>
            <li class="nav-item"><a class="nav-link" href="${ctx}/change-password" title="Change password"><i class="bi bi-key"></i></a></li>
            <li class="nav-item"><a class="nav-link" href="${ctx}/logout"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
          </c:when>
          <c:otherwise>
            <li class="nav-item"><a class="nav-link" href="${ctx}/login">Log in</a></li>
            <li class="nav-item"><a class="btn btn-primary btn-sm ms-lg-2" href="${ctx}/register">Get started</a></li>
          </c:otherwise>
        </c:choose>
      </ul>
    </div>
  </div>
</nav>
