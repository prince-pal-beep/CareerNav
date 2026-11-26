<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Log in" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<div class="auth-card">
  <div class="card"><div class="card-body p-4">
    <div class="text-center mb-4"><span class="auth-icon"><i class="bi bi-person-lock"></i></span>
      <h3 class="mt-3 mb-1">Welcome back</h3><p class="text-muted small mb-0">Log in to continue to CareerNav</p></div>
    <form method="post" action="${ctx}/login">
      <div class="mb-3"><label class="form-label">Email</label><input type="email" name="email" class="form-control" required autofocus></div>
      <div class="mb-3"><label class="form-label">Password</label><input type="password" name="password" class="form-control" required></div>
      <button class="btn btn-primary w-100 py-2">Log in</button>
    </form>
    <p class="text-center mt-3 mb-0 small text-muted">New to CareerNav? <a href="${ctx}/register">Create an account</a></p>
  </div></div>
</div>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
