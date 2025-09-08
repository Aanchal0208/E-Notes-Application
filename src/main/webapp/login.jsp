<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>E-Notes Application</title>
<%@ include file="Component/allcss.jsp" %>
</head>
<body>
<%@ include file="Component/navbar.jsp" %>
<%
String successmsg=(String)session.getAttribute("successmsg");
String errorsmsg=(String)session.getAttribute("errorsmsg");
%>

<div class="container mt-5">
<div class="row">
<div class ="col-md-6 offset-md-3">
<div class="register-card">
<div class="text-center form-title">User Login</div>
<div class="text-center">
<%if(successmsg!=null){
	%>
	<div class="text-success">
	<%=successmsg %>
	</div>
	<%
	session.removeAttribute("successmsg");
	}
	if(errorsmsg!=null){
	%>
	<div class="text-danger">
	<%=errorsmsg %>
	</div>
	<%
	session.removeAttribute("errorsmsg");
	}
	%>
</div>
<form method="post" action="Login">
  <div class="mb-3">
    <label for="exampleInputEmail" class="form-label">Enter Email address</label>
    <input type="email" class="form-control" id="exampleInputEmail" aria-describedby="emailHelp" name="email">
  </div>
  <div class="mb-3">
    <label for="exampleInputPassword" class="form-label">Enter Password</label>
    <input type="password" class="form-control" id="exampleInputPassword" name="pass">
  </div>
  <div class="d-grid">
  <button type="submit" class="btn btn-primary">Submit</button>
  </div>
    <div class="text-center mt-3">
    <a href="register.jsp" class="switch-link">Don't have an account? Register now...</a>
  </div>
</form>
</div>
</div>
</div>
</div>

<%@include file="Component/footer.jsp" %>
</body>
</html>