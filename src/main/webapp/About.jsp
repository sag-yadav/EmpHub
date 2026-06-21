<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>EmpHub</title>
  <link rel="stylesheet" href="css/style.css" type="text/css">
  <%@include file = "Nav.jsp" %>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" 
        rel="stylesheet" 
        integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" 
        crossorigin="anonymous"> 

</head>
<body>
<main class="container-fluid py-5" style="background: linear-gradient(to right, #f8f9fa, #e9f2f9);">
  <div class="row justify-content-center">
    <div class="col-md-10 text-center">
      <h2 class="mb-4" style="color:#02386E; font-weight:bold;">About Us</h2>
      <p class="mb-4" style="font-size:19px;">
        The <strong>EmpHub System</strong> is a comprehensive platform designed to simplify and automate HR processes. 
        Founded with the vision of making work force management smarter and more accessible, EmpHub provides tools that 
        streamline everyday tasks—whether it’s tracking attendance, managing projects, or fostering communication between teams.
      </p>
      <p class="mb-5" style="font-size:19px;">
      
        We combine technology with a human touch, ensuring that businesses can focus on growth while employees feel valued, 
        engaged, and supported. Our goal is to empower organizations with seamless solutions that improve efficiency, 
        transparency, and collaboration.
      </p>

      <div class="row text-center">
        <div class="col-md-4 mb-4">
          <div class="p-5 bg-white rounded ">
            <h4>Our Mission</h4>
            <p>To revolutionize employee management with smart, user-friendly solutions that drive productivity and engagement.</p>
          </div>
        </div>
        <div class="col-md-4 mb-4">
          <div class="p-5 bg-white rounded">
            <h4>Our Vision</h4>
            <p>To be the leading employee management platform, empowering businesses worldwide to build thriving workplaces.</p>
          </div>
        </div>
        <div class="col-md-4 mb-4">
          <div class="p-5 bg-white rounded shadow-sm h-100">
            <h4>Our Values</h4>
            <p>Innovation, transparency, empowerment, and collaboration guide everything we do at EmpHub.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</main>

<!-- Footer Section -->
<footer class="text-white mt-5 " style="background-color:#000B18;">
  <div class="container py-5">
    <div class="row">
      
        <div class="col-md-3 mb-4">
  <h4>Contact Info</h4>
  <ul class="list-unstyled">
    <li><i class="fas fa-map-marker-alt me-2"></i> New Delhi, India</li>
    <li><i class="fas fa-phone me-2"></i> +91 9086319942</li>
    <li><i class="fas fa-envelope me-2"></i> support@emphub.com</li>
  </ul>
</div>

      <div class="col-md-3 mb-4">
        <h4>Features</h4>
        <ul >
          <li><a href="#">Employee Database</a></li>
          <li><a href="#">Attendance Tracking</a></li>
          <li><a href="#">Payroll Management</a></li>
          <li><a href="#">Performance Reviews</a></li>
        </ul>
      </div>

      <div class="col-md-3 mb-4">
         <h4>Support</h4>
          <ul>
          <li><a href="#">Support</a></li>
          <li><a href="#">System Requirements</a></li>
          <li><a href="#">Register Activation Key</a></li>
          <li><a href="#">Site feedback</a></li>
         </ul>
       
      </div>

      <div class="col-md-3 mb-4">
        <h4>Stay Updated</h4>
        <form class="d-flex mb-3">
          <input type="email" class="form-control me-2" placeholder="Your email">
          <button class="btn btn-light" type="submit">Subscribe</button>
        </form>
        
        <h4>Get Social</h4>
        <div>
          <a href="https://www.facebook.com/sai4ull" class="text-white me-3"><i class="fab fa-facebook-f"></i></a>
          <a href="#" class="text-white me-3"><i class="fab fa-twitter"></i></a>
          <a href="#" class="text-white me-3"><i class="fab fa-instagram"></i></a>
          <a href="#" class="text-white"><i class="fab fa-youtube"></i></a>
        </div>
      </div>
      
    </div>
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://kit.fontawesome.com/yourcode.js" crossorigin="anonymous"></script> <!-- Add FontAwesome -->
</body>
</html>
