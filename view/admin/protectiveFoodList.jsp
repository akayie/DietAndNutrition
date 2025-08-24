<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
        <a href="userList.jsp">📊 Users</a>
        <a href="diseaseList.jsp">📦 Diseases</a>
        <a href="energyFoodList.jsp">📄 Energy Foods</a>
        <hr style="border-top: 1px solid rgba(255,255,255,0.3)">
        <a href="bodybuildingFoodList.jsp">📈 Body Building Foods</a>
        <a href="protectiveFoodList.jsp">📋 Protective Foods</a>
        <a href="mealPlanitemList.jsp">🛠  Meal Plan Items</a>
       
      </nav>

    <!-- Main Content -->
    <main class="col-md-10 ms-sm-auto col-lg-10 content">
      <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Category List</h2>
      </div>

      <div class="card p-4 mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h5 class="mb-0">All Protective Foods</h5>
          <a href="protectiveFoodForm.jsp" class="btn btn-primary">Add Category</a>
        </div>

        <!-- Table -->
        <div class="table-responsive">
          <table class="table table-bordered table-striped">
            <thead class="table-light">
              <tr>
                <th>No</th>
                <th>Name</th>
                <th>Image</th>
                <th>Calories</th>
                <th>Fiber</th>
                <th>Sugar</th>
                <th>Vitamin</th>
                <th>Minerals</th>
                <th>Description</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="food" items="${protectiveFoodList}" varStatus="status">
    <tr>
		<td>${status.index+1}</td>
        <td>${food.name}</td>
        <td>
            <img src="${pageContext.request.contextPath}/${food.image_path}" 
                 alt="${food.name}" width="60">
        </td>
        <td>${food.calories}</td>
        <td>${food.fiber}</td>
        <td>${food.sugar}</td>
        <td>${food.vitamin}</td>
        <td>${food.minerals}</td>
        <td>${food.description}</td>
        <td>
            <a href="${pageContext.request.contextPath}/ProtectivefoodController?action=EDIT&id=${food.id}" 
               class="btn btn-sm btn-primary">Edit</a>
            <a href="${pageContext.request.contextPath}/ProtectivefoodController?action=DELETE&id=${food.id}" 
               class="btn btn-sm btn-danger" onclick="return confirm('Are you sure?')">Delete</a>
        </td>
    </tr>
</c:forEach>

            </tbody>
          </table>
      <nav aria-label="Page navigation">
  <ul class="pagination">
    <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
      <a class="page-link" href="${pageContext.request.contextPath}/ProtectivefoodController?action=LIST&page=${currentPage-1}">Previous</a>
    </li>

    <c:forEach begin="1" end="${noOfPages}" var="i">
      <li class="page-item ${i == currentPage ? 'active' : ''}">
        <a class="page-link" href="${pageContext.request.contextPath}/ProtectivefoodController?action=LIST&page=${i}">${i}</a>
      </li>
    </c:forEach>

    <li class="page-item ${currentPage == noOfPages ? 'disabled' : ''}">
      <a class="page-link" href="${pageContext.request.contextPath}/ProtectivefoodController?action=LIST&page=${currentPage+1}">Next</a>
    </li>
  </ul>
</nav>

          
        </div>
      </div>
    </main>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
