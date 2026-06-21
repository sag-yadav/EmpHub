<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>page</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<style>
        .nav-link:hover {
            text-decoration: underline;
        }
</style>
<body>
<nav class="navbar navbar-expand-lg navbar-dark" style=" background-color: #02386E; padding-top: 1rem; padding-bottom: 1rem;">
  <a class="navbar-brand" href="#">EmpHub</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" 
    aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>
  <div class="collapse navbar-collapse" id="navbarNav">
    <ul class="navbar-nav">
      <li class="nav-item">
        <a class="nav-link" href="signup">Add_Emp</a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="getAll">Get_Emp</a>
      </li>
        <li class="nav-item">
          <a class="nav-link" href="attend">Attendance</a>
        </li>
         <li class="nav-item">
        <a class="nav-link" href="getAttendence">Get_Attendance</a>
      </li>
          <li class="nav-item">
        <a class="nav-link" href="projassign">Project</a>
      </li>
       <li class="nav-item">
        <a class="nav-link" href="getProject">Get_Project</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-danger" href="login.jsp">Logout</a>
      </li>
    </ul>
  </div>
</nav>

<!-- ✅ Bootstrap JS via CDN -->
<script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>