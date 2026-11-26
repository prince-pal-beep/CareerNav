<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Feedback" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<div class="row justify-content-center"><div class="col-lg-8">
  <div class="page-head"><div><h2>Feedback</h2><p>What registered users say about CareerNav.</p></div></div>
  <c:choose>
    <c:when test="${not empty sessionScope.user}">
      <div class="card mb-4"><div class="card-body p-4">
        <form method="post" action="${ctx}/feedback">
          <div class="mb-3"><label class="form-label">Your feedback</label><textarea name="comments" rows="3" class="form-control" required maxlength="1000"></textarea></div>
          <button class="btn btn-primary">Submit feedback</button>
        </form>
      </div></div>
    </c:when>
    <c:otherwise><p class="text-muted">Please <a href="${ctx}/login">log in</a> to submit feedback.</p></c:otherwise>
  </c:choose>
  <c:forEach var="f" items="${feedbackList}">
    <div class="card mb-2"><div class="card-body">
      <div class="fw-semibold"><c:out value="${f.userName}"/> <span class="small text-muted fw-normal">&middot; <fmt:formatDate value="${f.createdOn}" pattern="dd MMM yyyy"/></span></div>
      <div><c:out value="${f.comments}"/></div>
    </div></div>
  </c:forEach>
  <c:if test="${empty feedbackList}"><p class="text-muted">No feedback has been submitted yet.</p></c:if>
</div></div>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
