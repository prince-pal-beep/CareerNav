<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Company Profile" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<div class="row justify-content-center"><div class="col-lg-6">
  <div class="page-head"><div><h2>Company Profile</h2><p>These details are shown with your job postings.</p></div></div>
  <div class="card"><div class="card-body p-4">
    <form method="post" action="${ctx}/employer/profile">
      <div class="mb-3"><label class="form-label">Company name</label><input name="companyName" class="form-control" required maxlength="150" value="<c:out value='${company.companyName}'/>"></div>
      <div class="mb-3"><label class="form-label">Contact email</label><input type="email" name="email" class="form-control" maxlength="100" value="<c:out value='${company.email}'/>"></div>
      <div class="mb-3"><label class="form-label">Contact number</label><input name="contactNo" class="form-control" maxlength="20" value="<c:out value='${company.contactNo}'/>"></div>
      <button class="btn btn-primary">Save profile</button>
    </form>
  </div></div>
</div></div>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
