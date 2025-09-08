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
if (u == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<%
String sucmsg=(String)session.getAttribute("sucmsg");
String errmsg=(String)session.getAttribute("errmsg");
%>

<div class="container mt-5">
  <div class="row justify-content-center">
    <div class="col-md-8">
      <div class="notes-card">
        <div class="text-center notes-title">Add Notes</div>
        <div class="text-center">
        <%
        if(sucmsg!=null){
        %>
        <div class="text-success">
        <%=sucmsg %>
        </div>
        <%session.removeAttribute("sucmsg");
        }
        if(errmsg!=null){%>
        <div class="text-danger">
        <%=errmsg %>
        </div>
        <%session.removeAttribute("errmsg");
        }%>
        </div>
        <form method="post" action="addNotes">
          <div class="mb-4">
            <label for="noteTitle" class="form-label">Enter Title</label>
            <input type="text" class="form-control" id="noteTitle" placeholder="e.g. Shakespeare’s Plays Summary" name="name" required>
          </div>
          <div class="mb-4">
            <label for="noteContent" class="form-label">Note Content</label>
            <textarea class="form-control content" id="noteContent" placeholder="Write your note here..." name="content" required></textarea>
          </div>
          <div class="d-grid">
            <button type="submit" class="btn btn-primary">Submit</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<%@include file="Component/footer.jsp" %>
</body>
</html>