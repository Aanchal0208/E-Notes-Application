<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<%@ include file="allcss.jsp" %>
</head>
<body>

<footer class="bg-dark text-light pt-4 mt-5">
  <div class="container">
    <div class="row">
      <!-- About -->
      <div class="col-md-4">
        <h5 class="text-uppercase">E-Notes Application</h5>
        <p>A simple, secure way to manage your notes anywhere and anytime. Organize your ideas, reminders, and tasks all in one place.</p>
      </div>

      <!-- Quick Links -->
      <div class="col-md-4">
        <h5 class="text-uppercase">Quick Links</h5>
        <ul class="list-unstyled">
          <li><a href="index.jsp" class="text-light text-decoration-none">Home</a></li>
          <li><a href="addnotes.jsp" class="text-light text-decoration-none">Add Notes</a></li>
          <li><a href="serachNotes.jsp" class="text-light text-decoration-none">Search Notes</a></li>
          <li><a href="ShowNotes.jsp" class="text-light text-decoration-none">Show Notes</a></li>
          <li><a href="login.jsp" class="text-light text-decoration-none">Login</a></li>
        </ul>
      </div>

      <!-- Contact Info -->
      <div class="col-md-4">
        <h5 class="text-uppercase">Contact Info</h5>
        <p><i class="fa-solid fa-user me-2"></i> Aanchal Ganesh Agre</p>
        <p><i class="fa-solid fa-envelope me-2"></i> aanchalagre19@gmail.com</p>
        <p><i class="fa-solid fa-phone me-2"></i> +91 90822 20280</p>
        <p><i class="fa-solid fa-location-dot me-2"></i> Mumbai, Maharashtra, India</p>

        <!-- Social Icons -->
        <div class="mt-2">
          <a href="#" class="text-light me-3"><i class="fa-brands fa-facebook-f"></i></a>
          <a href="#" class="text-light me-3"><i class="fa-brands fa-instagram"></i></a>
          <a href="#" class="text-light me-3"><i class="fa-brands fa-linkedin-in"></i></a>
          <a href="#" class="text-light"><i class="fa-brands fa-github"></i></a>
        </div>
      </div>
    </div>

    <hr class="bg-light" />
    <div class="text-center pb-3">
      <small>&copy; 2025 Aanchal Ganesh Agre | All rights reserved.</small>
    </div>
  </div>
</footer>

</body>
</html>