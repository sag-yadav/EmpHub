<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Employee</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" 
      rel="stylesheet" 
      integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" 
      crossorigin="anonymous">
<%@include file="manager_nav.jsp" %>
</head>
<body>
<div class="container">
    <h1 class="text-center my-3">Completed Project Record</h1>
    <div class="row">
        <div class="col-10 offset-1">
            <table class="table table-bordered table-striped text-center">
                <thead class="text-light" style=" background-color: #02386E;">
                    <tr>
                        <th scope="col">Id</th>
                        <th scope="col">Project Name</th>
                        <th scope="col">Employee Name</th>
                        <th scope="col">Status</th>
                        <th scope="col">Deadline</th>
                        <th scope="col">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="i" items="${c}">
                        <tr>
                            <td>${i.id}</td>
                            <td>${i.pname}</td>
                            <td>${i.name}</td>
                              <td>${i.status}</td>
                            <td>${i.date}</td>
                            <td>
                                <a href="deleteCompleted/${i.id}" class="btn btn-danger btn-sm">Delete</a>
                                <a href="updatecompleted/${i.id}" class="btn btn-primary btn-sm">Edit</a>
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