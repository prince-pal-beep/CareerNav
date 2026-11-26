<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Candidate Search" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<div class="page-head"><div><h2>Candidate Search</h2><p>Find active candidates by skill and experience. Contact details are shared only when a candidate applies to your job.</p></div></div>
<form method="get" action="${ctx}/employer/candidates" class="row g-2 mb-4">
  <div class="col-md-5"><input name="skill" class="form-control" placeholder="Skill, e.g. Java" maxlength="100" value="<c:out value='${skill}'/>"></div>
  <div class="col-md-3"><input type="number" min="0" name="minExp" class="form-control" placeholder="Min. experience (years)" value="${minExp}"></div>
  <div class="col-auto"><button class="btn btn-primary">Search</button></div>
</form>
<div class="table-responsive">
<table class="table table-striped align-middle">
  <thead><tr><th>Candidate</th><th>Qualification</th><th>Exp.</th><th>Skills (level 1-5)</th><th>Interests</th></tr></thead>
  <tbody>
  <c:forEach var="r" items="${results}">
    <tr><td class="fw-semibold"><c:out value="${r.name}"/></td><td><c:out value="${r.qualification}"/></td><td>${r.experience} yr</td>
      <td><c:forEach var="s" items="${r.skills}"><span class="badge bg-light text-dark border me-1"><c:out value="${s}"/></span></c:forEach></td>
      <td><c:out value="${r.interests}"/></td></tr>
  </c:forEach>
  <c:if test="${empty results}"><tr><td colspan="5" class="text-muted">No candidates match your search.</td></tr></c:if>
  </tbody>
</table>
</div>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
