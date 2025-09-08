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
<%@include file="Component/navbar.jsp" %>

<%
String sucssmsg=(String)session.getAttribute("sucssmsg");
String errormsg=(String)session.getAttribute("errormsg");
%>

<div class="container mt-5">
<div class="row">
<div class ="col-md-6 offset-md-3">
<div class="register-card">
<div class="text-center form-title">Register</div>
<div class="text-center form-title">
<%if(sucssmsg!=null){
%>
<div class="text-success">
<%=sucssmsg %>
</div>
<% session.removeAttribute("sucssmsg");
} 
if(errormsg!=null){
%>
<div class="text-danger">
<%=errormsg %>
</div>
<% session.removeAttribute("errormsg");
} 
%>
</div>
<form method="post" action="Register">
   <div class="mb-3">
    <label for="exampleInputName" class="form-label">Enter Name</label>
    <input type="text" class="form-control" id="exampleInputName" name="name">
  </div>
  <div class="mb-3">
    <label for="exampleInputEmail" class="form-label">Enter Email address</label>
    <input type="email" class="form-control" id="exampleInputEmail" aria-describedby="emailHelp" name="email">
  </div>
  <div class="mb-3">
    <label for="exampleInputPassword" class="form-label"> Enter Password</label>
    <input type="password" class="form-control" id="exampleInputPassword" name="pass">
  </div>
  <div class="mb-3">
    <label for="exampleInputAbout" class="form-label">About</label>
    <textarea class="form-control" id="exampleInputAbout" name="about"></textarea>
  </div>
  <div class="d-grid">
  <button type="submit" class="btn btn-primary">Submit</button>
  </div>
  <div class="text-center mt-3">
    <a href="login.jsp" class="switch-link">Already have an account? Log In now...</a>
  </div>


</form>
</div>
</div>
</div>
</div>

<%@include file="Component/footer.jsp" %>
</body>
</html>