<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.dao.NotesDAO" import="com.conn.DbConnection" import="com.entity.*" import="java.util.*"%>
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
User u1 = (User) session.getAttribute("userObj");
if (u1 == null) {
    response.sendRedirect("login.jsp");
    return;
}

String name = request.getParameter("name");
String sucmsg=(String)session.getAttribute("sucmsg");
String errmsg=(String)session.getAttribute("errmsg");
%>

<div class="container mt-5">
    <h2 class="mb-4">Search Notes</h2>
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
    <%
    if (name != null && !name.trim().isEmpty()) {
        String userid = String.valueOf(u1.getId());
        NotesDAO dao = new NotesDAO(DbConnection.getconn());
        List<Notes> notesList = dao.searchNotes(name, userid);

        if (notesList.isEmpty()) {
    %>
        <div class="alert alert-warning">No notes found for "<%= name %>"</div>
    <%
        } else {
    %>
        <table class="table table-bordered">
            <thead class="table-dark">
                <tr>
                    <th>Note ID</th>
                    <th>Title</th>
                    <th>Content</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                for (Notes n1 : notesList) {
                %>
                <tr>
                    <td><%= n1.getNoteid() %></td>
                    <td><%= n1.getName() %></td>
                    <td><%= n1.getContent() %></td>
                    <td>
                        <div class="d-flex justify-content-center gap-2">
                            <a href="updateNotesSearch.jsp?noteid=<%=n1.getNoteid() %>" class="btn btn-sm btn-outline-primary">
                                <i class="fa-solid fa-pen-to-square me-1"></i>Edit
                            </a>
                            <a href="deleteNotesSerach?noteid=<%= n1.getNoteid() %>&name=<%= name %>" class="btn btn-sm btn-outline-danger"
                               onclick="return confirm('Are you sure you want to delete this note?');">
                                <i class="fa-solid fa-trash me-1"></i>Delete
                            </a>
                        </div>
                    </td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
    <%
        }
    } else {
    %>
        <div class="alert alert-info">Please enter a note name to search.</div>
    <%
    }
    %>
</div>
<%@include file="Component/footer.jsp" %>
</body>
</html>
