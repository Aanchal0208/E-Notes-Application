<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.entity.User"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>E-Notes Application</title>
</head>
<body>

<%
User u=(User)session.getAttribute("userObj");
%>

<nav class="navbar navbar-expand-lg">
  <div class="container-fluid">
    <a class="navbar-brand" href="index.jsp">E-Notes</a>
    <button class="navbar-toggler text-white" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent"
      aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon bg-white"></span>
    </button>
    
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link" href="index.jsp"><i class="fa-solid fa-house me-1"></i>Home</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="addnotes.jsp"><i class="fa-solid fa-plus me-1"></i>Add Note</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="ShowNotes.jsp"><i class="fa-solid fa-user-plus me-1"></i>Show Notes</a>
        </li>
      </ul>
      <div class="d-flex">
      <%
	  if (u != null) {
      %>
      <div class="d-flex align-items-center justify-content-center">
  <button 
    type="button" 
    class="btn btn-sm btn-outline-light d-flex align-items-center" 
    style="font-weight: 600; font-size: 0.9rem; gap: 6px; padding: 4px 10px; border-radius: 20px;"
    data-bs-toggle="modal" 
    data-bs-target="#myModal"
  >
    <i class="fa-regular fa-user"></i>
    <span><%= u.getName() %></span>
  </button>
</div>
  

      <%
      }
      %>

     <%
     if(u!=null){
     %>
     <form action="Logout" method="post">
     <button type="submit" class="btn btn-light btn-custom"><i class="fa-solid fa-address-card me-1"></i>Logout</button>
     </form>
     <%} else{%>
     <a href="login.jsp" class="btn btn-warning btn-custom"><i class="fa-solid fa-arrow-right-to-bracket me-1"></i>Log In</a>
     <a href="register.jsp" class="btn btn-light btn-custom"><i class="fa-solid fa-address-card me-1"></i>Register</a>
     <% } %>
      </div>
    </div>
  </div>
</nav>

<%--modelpopup --%>
<!-- Modal -->
<%if(u!=null){ %>
<div class="modal fade" id="myModal" tabindex="-1" aria-labelledby="myModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
      <i class="fa-regular fa-user me-3"></i>
        <h5 class="modal-title" id="myModalLabel">User Information</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <p><strong>Name: </strong> <%= u.getName() %></p>
        <p><strong>Email: </strong> <%= u.getEmail() %></p>
        <p><strong>About: </strong> <%= u.getAbout() %></p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
      </div>
    </div>
  </div>
</div>
<%} %>

</body>
</html>