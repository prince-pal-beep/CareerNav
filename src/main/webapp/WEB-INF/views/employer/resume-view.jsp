<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Candidate resume" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<div class="page-head no-print">
  <div><h2>Candidate resume</h2><p>Built on CareerNav by <c:out value="${resume.user.name}"/>.</p></div>
  <div class="d-flex gap-2">
    <a class="btn btn-outline-primary" href="javascript:history.back()"><i class="bi bi-arrow-left"></i> Back</a>
    <button class="btn btn-primary" onclick="window.print()"><i class="bi bi-printer"></i> Print / Save PDF</button>
  </div>
</div>
<jsp:include page="/WEB-INF/views/common/resume-document.jsp"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
