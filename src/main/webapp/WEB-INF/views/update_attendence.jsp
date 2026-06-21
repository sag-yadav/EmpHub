<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Attendance Form</title>
<%@ include file="admin_nav.jsp" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" 
      rel="stylesheet" 
      integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" 
      crossorigin="anonymous">
</head>
<body>
<div class="container mt-5">
    <div class="card shadow-lg rounded-3">
        <div class=" text-white text-center"style=" background-color: #02386E; padding-top: 1rem; padding-bottom: 1rem;">
            <h3>Update Form</h3>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/processattend" method="post">
    <div class="row mb-3">
          <input type="hidden" name="id" value="${a.id}"/>
          </div>
           
                <div class="mb-3">
                    <label for="name" class="form-label">Name:</label>
                    <input type="text" class="form-control" id="name" name="name" placeholder="Enter employee name" required  value="${a.name}">
                </div>

                <div class="mb-3">
                    <label for="email" class="form-label">Email:</label>
                    <input type="email" class="form-control" id="email" name="email" placeholder="Enter email address" required  value="${a.email}">
                </div>

                <div class="mb-3">
                    <label for="dsg" class="form-label">Designation:</label>
                    <input type="text" class="form-control" id="dsg" name="dsg" placeholder="Enter designation" required   value="${a.dsg}">
 
                <div class="mb-3">
                    <label class="form-label d-block">Attendance:</label>
                    <div class="form-check form-check-inline">
                        <input class="form-check-input" type="radio" name="attend" id="present" value="Present" required   value="${a.attend}">
                        <label class="form-check-label" for="present">Present</label>
                    </div>
                    <div class="form-check form-check-inline">
                        <input class="form-check-input" type="radio" name="attend" id="absent" value="Absent"   value="${a.attend}">
                        <label class="form-check-label" for="absent">Absent</label>
                    </div>
                </div>

                <div class="text-center">
                    <button type="submit" class="btn px-4" style="background-color:#02386E; color:white;"> Submit</button>
                </div>
                
            </form>
        </div>
    </div>
</div>
</body>
</html>
