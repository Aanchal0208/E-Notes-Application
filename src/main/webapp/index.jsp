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
<div class="main-section">
  <div class="overlay"></div>
  <div class="main-content">
    <h1 class="main-title">Master the Classics</h1>
    <form action="serachNotes.jsp">
    <div class="search-bar input-group mb-3">
      <input type="text" class="form-control" placeholder="Search E-Notes..." name="name">
      <input class="btn btn-primary" type="submit" value="Search">
    </div>
    </form>
    <p class="description">
      We've summarized and analyzed every book on your syllabus.<br>
      From <em>Macbeth</em> and <em>The Great Gatsby</em> to obscure works for your higher level courses,<br>
      our in-depth guides are fact-checked by our team of experts to help you understand every story, chapter, theme, and character.
    </p>
  </div>
</div>
</body>

<%@include file="Component/footer.jsp" %>
</html>