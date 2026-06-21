📌 EmpHub – Employee Management System
EmpHub is a web-based Employee Management System built using Spring MVC architecture. It helps organizations efficiently manage employee records, attendance, and project details through a clean and user-friendly interface.

🚀 Overview
EmpHub is designed to simplify HR operations by providing a centralized platform where administrators can:

Register and manage employees
Track attendance records
Assign and monitor projects
Maintain structured employee data
The application follows the MVC (Model-View-Controller) design pattern to ensure scalability, maintainability, and separation of concerns.

🏗️ Architecture
The project is built using Spring MVC, which separates the application into:

Model – Handles data and business logic
View – JSP pages for UI
Controller – Manages request handling and navigation
🛠️ Tech Stack
Backend: Spring MVC (Java)
Frontend: HTML, CSS, Bootstrap, JSP
IDE: Eclipse
Server: Apache Tomcat
Database: MySQL (or your DB)
Build Tool: Maven (if used)
📂 Project Modules
👤 Employee Module
Add Employee (Add_Emp)

View Employee (Get_Emp)

Store employee details like:

Name
Email
Phone
Designation
Address
Technology
Experience
📋 Attendance Module
Mark attendance
View attendance records (Get_Attendance)
📁 Project Module
Add project details
Assign projects to employees
View project data (Get_Project)
🔐 Authentication
Login system for secure access
Logout functionality
Session-based authentication (Spring MVC)
🖥️ User Interface
Clean navigation bar:

Add Employee
Get Employee
Attendance
Project
Logout
Responsive Employee Registration Form

Simple and intuitive layout for ease of use

⚙️ Setup Instructions
1️⃣ Clone the Repository
git clone https://github.com/your-username/emphub.git
2️⃣ Import into Eclipse
Open Eclipse
Go to File → Import → Existing Maven Project (or Dynamic Web Project)
Select project folder
3️⃣ Configure Server
Add Apache Tomcat Server in Eclipse
Deploy the project on server
4️⃣ Database Setup
Create database (e.g., emphub_db)

Update DB credentials in:

application.properties or XML config
5️⃣ Run the Project
Start Tomcat Server
Open browser:
http://localhost:8080/EmpHub
📸 Features Highlight
Employee Registration Form
Attendance Tracking System
Project Management Section
Secure Login System
