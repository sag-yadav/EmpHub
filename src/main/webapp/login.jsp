<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Login | EmpHub</title>
<%@include file="Nav.jsp" %> 

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" 
      rel="stylesheet" 
      integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" 
      crossorigin="anonymous"> 

<style>
   body {
    background: url("../image/imgback.jpg") no-repeat center center fixed;
    background-size: cover;  /* makes the image cover entire screen */
    min-height: 100vh;
    margin: 0;
    padding: 0;
}
    .login-card {
        width: 100%;
        max-width: 900px;
        margin: 7rem auto; /* pushes form down so nav stays above */
    }
    .card-header {
        background-color: #02386E;
        color: #fff;
        padding: 1rem;
    }
   .btn-custom {
    background-color: #02386E;
    color: #fff;              /* white text */
    border-radius: 6px;       /* slightly rounded corners */
    transition: 0.3s ease-in-out;
}
</style>
</head>

<body>

<div class="login-card p-5">
   <div class="card shadow-lg">
        <div class="card-header text-center">
            <h3>Welcome, Please Login Here!!</h3>
        </div>
        <div class="card-body p-4">
            <form action="LoginAction" method="post">

                <div class="mb-3">
                    <label for="floatingInput" class="form-label">Email address</label>
                    <input type="email" id="floatingInput" name="email" placeholder="email@example.com"
                           class="form-control" required>
                </div>

                <div class="mb-3">
                    <label for="floatingPassword" class="form-label">Password</label>
                    <input type="password" id="floatingPassword" name="pass" placeholder="password"
                           class="form-control" required>
                </div>

                <div class="text-center mt-4">
                    <button type="submit" class="btn btn-custom px-5 py-2" >Login</button>
                </div>

            </form>
        </div>
   </div>
</div>

</body>
</html>
