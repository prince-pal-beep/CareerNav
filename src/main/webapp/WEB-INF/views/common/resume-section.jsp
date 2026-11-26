<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:if test="${not empty secItems}">
  <h6 class="r-sec"><c:out value="${secTitle}"/></h6>
  <c:forEach var="it" items="${secItems}">
    <div class="r-item">
      <div class="r-top"><span><c:out value="${it.title}"/></span><span class="r-period"><c:out value="${it.periodText}"/></span></div>
      <c:if test="${not empty it.organization}"><div class="r-org"><c:out value="${it.organization}"/></div></c:if>
      <c:if test="${not empty it.details}"><p><c:out value="${it.details}"/></p></c:if>
    </div>
  </c:forEach>
</c:if>
