<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Employee Update</title>
<%@ include file="admin_nav.jsp" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" 
      rel="stylesheet" 
      integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" 
      crossorigin="anonymous">
</head>
<body>
<div class="container mt-5">
    <div class="card shadow-lg rounded-4">
            <div class=" text-white text-center"style=" background-color: #02386E; padding-top: 1rem;">
        <h3 class="text-center mb-4">Update Form</h3>
</div>
<br>
      <form action="${pageContext.request.contextPath}/processForm" method="post">      
          <div class="row mb-3">
          <input type="hidden" name="id" value="${s.id}"/>
          </div>
           
    <div class="row mb-3">
        <label for="name" class="col-sm-3 col-form-label text-end">Name:</label>
        <div class="col-sm-6">
            <input type="text" class="form-control" name="name" placeholder="Full Name"
                   value="${s.name}">
        </div>
    </div>

            <div class="row mb-3">
                <label for="email" class="col-sm-3 col-form-label text-end">Email:</label>
                <div class="col-sm-6">
                    <input type="email" class="form-control" name="email" placeholder="Email Address"
                    value="${s.email}">
                </div>
            </div>

            <div class="row mb-3">
                <label for="phone" class="col-sm-3 col-form-label text-end">Phone:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="phone" name="phone" placeholder="Phone Number"
                    value="${s.phone}">
                </div>
            </div>

            <!-- Designation -->
            <div class="row mb-3">
                <label for="dsg" class="col-sm-3 col-form-label text-end">Designation:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="dsg" name="dsg" placeholder="Designation"
                    value="${s.dsg}">
                </div>
            </div>

            <div class="row mb-3">
                <label for="address" class="col-sm-3 col-form-label text-end">Address:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="address" name="address" placeholder="Address"
                    value="${s.address}">
                </div>
            </div>

            <div class="row mb-3">
                <label for="tech" class="col-sm-3 col-form-label text-end">Technology:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="tech" name="tech" placeholder="Technology"
                    value="${s.tech}">
                </div>
            </div>

            <div class="row mb-3">
                <label for="exp" class="col-sm-3 col-form-label text-end">Experience:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="exp" name="exp" placeholder="Experience"
                    value="${s.exp}">
                </div>
            </div>

            <div class="row mb-3">
                <label for="salary" class="col-sm-3 col-form-label text-end">Salary:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="salary" name="salary" placeholder="Salary"
                    value="${s.salary}">
                </div>
            </div>

           <div class="text-center mt-4 mb-4">
    <button type="submit" class="btn px-5 py-2" style="background-color:#02386E; color:white;">Update </button>
</div>
           
        </form>
    </div>
</div>
</body>
</html>

