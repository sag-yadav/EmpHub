<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Employee Registration</title>
 <%@ include file="manager_nav.jsp" %>  
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" 
      rel="stylesheet" 
      integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" 
      crossorigin="anonymous">
</head>
<body>
<div class="container mt-5">
    <div class="card shadow-lg rounded-4">
            <div class=" text-white text-center"style=" background-color: #02386E; padding-top: 1rem;">
        <h3 class="text-center mb-4">Project Assignment Form</h3>
</div>
<br>
        <form action="${pageContext.request.contextPath}/updatecompleted" method="post">
  <div class="row mb-3">
          <input type="hidden" name="id" value="${c.id}"/>
          </div>
             <div class="row mb-3">
                <label for="email" class="col-sm-3 col-form-label text-end">Project Name:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="pname" name="pname" placeholder="Project Name"value="${c.pname}">
                </div>
            </div>

            <div class="row mb-3">
                <label for="name" class="col-sm-3 col-form-label text-end">Employee Name:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="name" name="name" placeholder="Full Name" value="${c.name}">
                </div>
            </div>
        <div class="row mb-3">
                <label for="status" class="col-sm-3 col-form-label text-end">Project Status:</label>
                <div class="col-sm-6">
                    <select class="form-select" id="status" name="status">
                        <option selected disabled>Status of Project</option>
                        <option >Completed</option>
                        <option >Yet to complete</option>
                        <option>Rejected</option>
                    </select>
                </div>
            </div>
            <div class="row mb-3">
                <label for="date" class="col-sm-3 col-form-label text-end">Completion Date:</label>
                <div class="col-sm-6">
                    <input type="date" class="form-control" id="address" name="date" placeholder="Completion Date">
                </div>
            </div>

            <!-- Submit Button -->
            <div class="text-center mt-4 mb-4">
                <button type="submit" class="btn px-5"style="background-color:#02386E; color:white;">Update</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
