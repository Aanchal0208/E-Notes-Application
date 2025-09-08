<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.dao.NotesDAO" import="com.conn.DbConnection" import="com.entity.*" import="java.util.List"%>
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
User userObj = (User) session.getAttribute("userObj");
if (userObj != null) {
    int userId = userObj.getId();
    NotesDAO dao = new NotesDAO(DbConnection.getconn());
    List<Notes> alluser = dao.selectNotesByUserId1(userId);
%>

<div class="container mt-5">
    <h2 class="text-center text-primary mb-4">Your Notes</h2>
    <div class="text-center">
	<%
	String sucess = (String)session.getAttribute("sucess");
	String error = (String)session.getAttribute("error");
	if(sucess!=null){
	%>
	<div class="text-success">
	<%=sucess %>
	</div>
	<%session.removeAttribute("sucess");
	}
	if(error!=null){
	%>
	<div class="text-danger">
	<%=error %>
	</div>
	<%session.removeAttribute("error");
	}%>
	</div>
    <div class="table-responsive">
        <table class="table table-bordered table-hover shadow-sm rounded">
            <thead class="table-dark text-center">
                <tr>
                    <th>#</th>
                    <th>Note Title</th>
                    <th>Note Content</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody class="text-center align-middle">
                <%
                if (alluser != null && !alluser.isEmpty()) {
                    int count = 1;
                    for (Notes n : alluser) {
                %>
                <tr>
                    <td><%= count++ %></td>
                    <td><%= n.getNoteid() %></td>
                    <td><%= n.getName() %></td>
                    <td><%= n.getContent() %></td>
                    <td>
                        <div class="d-flex justify-content-center gap-2">
                            <a href="updateNotes.jsp?noteid=<%=n.getNoteid() %>" class="btn btn-sm btn-outline-primary">
                                <i class="fa-solid fa-pen-to-square me-1"></i>Edit
                            </a>
                            <a href="deleteNotes?noteid=<%= n.getNoteid() %>" class="btn btn-sm btn-outline-danger"
                               onclick="return confirm('Are you sure you want to delete this note?');">
                                <i class="fa-solid fa-trash me-1"></i>Delete
                            </a>
                        </div>
                    </td>
                </tr>
                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="4" class="text-center text-danger fw-bold">No notes available.</td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
    </div>
</div>

<%
} else {
    response.sendRedirect("login.jsp");
}
%>

<%@include file="Component/footer.jsp" %>
</body>
</html>