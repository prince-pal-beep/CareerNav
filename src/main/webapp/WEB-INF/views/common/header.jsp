<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" scope="request"/>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="CareerNav - discover careers that fit your skills, close skill gaps, build your resume and apply for jobs.">
  <title><c:out value="${empty pageTitle ? 'CareerNav' : pageTitle}"/> | CareerNav</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link href="${ctx}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/navbar.jsp"/>
<main class="container py-4">
<c:if test="${not empty sessionScope.flash}">
  <div class="alert alert-primary alert-dismissible fade show" role="alert">
    <i class="bi bi-info-circle me-1"></i> <c:out value="${sessionScope.flash}"/>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  </div>
  <c:remove var="flash" scope="session"/>
</c:if>
<c:if test="${not empty error}">
  <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-1"></i> <c:out value="${error}"/></div>
</c:if>
