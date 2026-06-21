<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Employee Registration</title>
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
        <h3 class="text-center mb-4">Employee Registration Form</h3>
</div>
<br>
        <form action="processSignup" method="post">

            <div class="row mb-3">
                <label for="name" class="col-sm-3 col-form-label text-end">Name:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="name" name="name" placeholder="Full Name">
                </div>
            </div>

            <div class="row mb-3">
                <label for="email" class="col-sm-3 col-form-label text-end">Email:</label>
                <div class="col-sm-6">
                    <input type="email" class="form-control" id="email" name="email" placeholder="Email Address">
                </div>
            </div>

            <div class="row mb-3">
                <label for="phone" class="col-sm-3 col-form-label text-end">Phone:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="phone" name="phone" placeholder="Phone Number">
                </div>
            </div>

            <!-- Designation -->
            <div class="row mb-3">
                <label for="dsg" class="col-sm-3 col-form-label text-end">Designation:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="dsg" name="dsg" placeholder="Designation">
                </div>
            </div>

            <div class="row mb-3">
                <label for="address" class="col-sm-3 col-form-label text-end">Address:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="address" name="address" placeholder="Address">
                </div>
            </div>

            <div class="row mb-3">
                <label for="tech" class="col-sm-3 col-form-label text-end">Technology:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="tech" name="tech" placeholder="Technology">
                </div>
            </div>

            <div class="row mb-3">
                <label for="exp" class="col-sm-3 col-form-label text-end">Experience:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="exp" name="exp" placeholder="Experience">
                </div>
            </div>

            <div class="row mb-3">
                <label for="salary" class="col-sm-3 col-form-label text-end">Salary:</label>
                <div class="col-sm-6">
                    <input type="text" class="form-control" id="salary" name="salary" placeholder="Salary">
                </div>
            </div>

            <!-- Submit Button -->
            <div class="text-center mt-4 mb-4">
                <button type="submit" class="btn px-5"style="background-color:#02386E; color:white;">Submit</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>

