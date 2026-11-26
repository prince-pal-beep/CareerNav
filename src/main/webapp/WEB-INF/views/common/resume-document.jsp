<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="r" value="${resume}"/>
<article class="resume-paper">
  <h1><c:out value="${r.user.name}"/></h1>
  <c:if test="${not empty r.profile.headline}"><div class="r-headline"><c:out value="${r.profile.headline}"/></div></c:if>
  <div class="r-contact">
    <span><i class="bi bi-envelope"></i> <c:out value="${r.user.email}"/></span>
    <c:if test="${not empty r.profile.phone}"><span><i class="bi bi-telephone"></i> <c:out value="${r.profile.phone}"/></span></c:if>
    <c:if test="${not empty r.profile.location}"><span><i class="bi bi-geo-alt"></i> <c:out value="${r.profile.location}"/></span></c:if>
    <c:if test="${not empty r.profile.linkedin}"><span><i class="bi bi-linkedin"></i> <c:out value="${r.profile.linkedin}"/></span></c:if>
    <c:if test="${not empty r.profile.portfolio}"><span><i class="bi bi-globe"></i> <c:out value="${r.profile.portfolio}"/></span></c:if>
  </div>

  <c:if test="${not empty r.profile.summary}">
    <h6 class="r-sec">Summary</h6>
    <p class="mb-0" style="white-space:pre-line"><c:out value="${r.profile.summary}"/></p>
  </c:if>

  <c:if test="${not empty r.skills}">
    <h6 class="r-sec">Skills</h6>
    <div class="r-skills"><c:forEach var="s" items="${r.skills}"><span><c:out value="${s}"/></span></c:forEach></div>
  </c:if>

  <c:set var="secTitle" value="Work Experience" scope="request"/><c:set var="secItems" value="${r.experience}" scope="request"/>
  <jsp:include page="/WEB-INF/views/common/resume-section.jsp"/>
  <c:set var="secTitle" value="Education" scope="request"/><c:set var="secItems" value="${r.education}" scope="request"/>
  <jsp:include page="/WEB-INF/views/common/resume-section.jsp"/>
  <c:set var="secTitle" value="Projects" scope="request"/><c:set var="secItems" value="${r.projects}" scope="request"/>
  <jsp:include page="/WEB-INF/views/common/resume-section.jsp"/>
  <c:set var="secTitle" value="Certifications" scope="request"/><c:set var="secItems" value="${r.certifications}" scope="request"/>
  <jsp:include page="/WEB-INF/views/common/resume-section.jsp"/>
</article>
