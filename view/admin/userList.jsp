<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.*, model.*,dao.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Category List</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background-color: #f8f9fc; }
    .sidebar {
      height: 100vh;
      background-color: #4e73df;
      color: white;
    }
    .sidebar a {
      color: white;
      text-decoration: none;
      display: block;
      padding: 10px;
    }
    .sidebar a:hover { background-color: #2e59d9; }
    .content { padding: 30px; }
    .card { border: none; box-shadow: 0 0.15rem 1.75rem 0 rgba(58,59,69,.15); }
    table th, table td { vertical-align: middle; }
  </style>
</head>
<body>
<div class="container-fluid">
  <div class="row">
    <!-- Sidebar -->
    <nav class="col-md-2 d-none d-md-block sidebar py-4">
      <div class="text-center mb-4">
         <h5> ADMIN </h5>
        </div>
        <a href="#">📊 Users</a>
        <a href="#">📦 Diseases</a>
        <a href="#">🧩 Preferences</a>
        <a href="#">🛠 Meal Plans</a>
        <a href="#">📚 Recommendations</a>
        <hr style="border-top: 1px solid rgba(255,255,255,0.3)">
        <a href="#">📄 Energy Foods</a>
        <a href="#">📈 Body Building Foods</a>
        <a href="#">📋 Protective Foods</a>
        <a href="#">📁 Meal Plan Items</a>
        <a href="#">👤 Intake Logs</a>
        <a href="#">📚 Results</a>
      </nav>

    <!-- Main Content -->
    <main class="col-md-10 ms-sm-auto col-lg-10 content">
      <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Category List</h2>
      </div>

      <div class="card p-4 mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h5 class="mb-0">All Users</h5>
          <a href="/frontend/userLogin.jsp" class="btn btn-primary">Add Category</a>
        </div>

        <!-- Table -->
        <div class="table-responsive">
          <table class="table table-bordered table-striped">
            <thead class="table-light">
              <tr>
                <th>No</th>
                <th>Name</th>
                <th>Email</th>
                <th>Password</th>
                <th>Age</th>
                <th>Gender</th>
                <th>Height</th>
                <th>Weight</th>
                <th>Goals</th>
                <th>Preference</th>
                <th>Disease</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="user" items="${userList}" varStatus="status">
    <tr>
		<td>${status.index+1}</td>
        <td>${user.name}</td>
        <td>${user.email}</td>
        <td>${user.password}</td>
        <td>${user.age}</td>
        <td>${user.gender}</td>
        <td>${user.height}</td>
        <td>${user.weight}</td>
         <td>${user.goals}</td>
        <td>${user.preference}</td>
        	
        <td>${disease_name}</td>
        
        
        <td>
            <a href="${pageContext.request.contextPath}/UserController?action=EDIT&id=${user.id}" 
               class="btn btn-sm btn-primary">Edit</a>
            <a href="${pageContext.request.contextPath}/UserController?action=DELETE&id=${user.id}" 
               class="btn btn-sm btn-danger" onclick="return confirm('Are you sure?')">Delete</a>
        </td>
    </tr>
</c:forEach>

            </tbody>
          </table>
          
        </div>
      </div>
    </main>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
