<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Users Data</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" 
      rel="stylesheet" 
      integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" 
      crossorigin="anonymous">
<%@include file="admin_nav.jsp" %>
</head>
<body>
<div class="container">
    <h1 class="text-center my-3">User Data</h1>
    <div class="row">
        <div class="col-10 offset-1">
            <table class="table table-bordered table-striped text-center">
                <thead class="text-light" style=" background-color: #02386E;">
                    <tr>
                        <th scope="col">Id</th>
                        <th scope="col">User Name</th>
                        <th scope="col">Email</th>
                        <th scope="col">Phone</th>
                        <th scope="col">Designation</th>
                        <th scope="col">Address</th>
                        <th scope="col">Technology</th>
                        <th scope="col">Experience</th>
                        <th scope="col">Salary</th>
                  
                        <th scope="col">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="i" items="${s}">
                        <tr>
                            <td>${i.id}</td>
                            <td>${i.name}</td>
                            <td>${i.email}</td>
                             <td>${i.phone}</td>
                              <td>${i.dsg}</td>
                               <td>${i.address}</td>
                                <td>${i.tech}</td>
                                 <td>${i.exp}</td>
                            <td>${i.salary}</td>
                            <td>
                                <a href="delete/${i.id}" class="btn btn-danger btn-sm">Delete</a>
                                <a href="update/${i.id}" class="btn btn-primary btn-sm">Edit</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
