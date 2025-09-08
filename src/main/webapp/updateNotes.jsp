<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.dao.NotesDAO" import="com.conn.DbConnection" import="com.entity.*"%>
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
int noteid = Integer.parseInt(request.getParameter("noteid"));
NotesDAO dao=new NotesDAO(DbConnection.getconn());
Notes n1=dao.selectNotesByNoteId(noteid);
%>
<%
String sucmsg=(String)session.getAttribute("sucmsg");
String errmsg=(String)session.getAttribute("errmsg");
%>
<div class="container mt-5">
  <div class="row justify-content-center">
    <div class="col-md-8">
      <div class="notes-card">
        <div class="text-center notes-title">Update Note</div>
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
        <form method="post" action="updateNotes">
          <div class="mb-4">
          <input type="hidden" name="noteid" value="<%= n1.getNoteid() %>" />
            <label for="noteTitle" class="form-label">Update Title</label>
            <input type="text" value="<%= n1.getName() %>" class="form-control" id="noteTitle" placeholder="e.g. Shakespeare’s Plays Summary" name="name" required>
          </div>
          <div class="mb-4">
            <label for="noteContent" class="form-label">Update Note Content</label>
            <textarea class="form-control content" id="noteContent" placeholder="Write your note here..." name="content" required><%= n1.getContent() %></textarea>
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