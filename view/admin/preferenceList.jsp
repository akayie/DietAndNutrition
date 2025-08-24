
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Preference List</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: #f8f9fc;
    }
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
    .sidebar a:hover {
      background-color: #2e59d9;
    }
    .content {
      padding: 30px;
    }
    .card {
      border: none;
      box-shadow: 0 0.15rem 1.75rem 0 rgba(58,59,69,.15);
    }
    table th, table td {
      vertical-align: middle;
    }
  </style>
</head>
<body>
  <div class="container-fluid">
    <div class="row">
      <!-- Sidebar -->
      <nav class="col-md-2 d-none d-md-block sidebar py-4">
        <div class="text-center mb-4">
          <h5>SB ADMIN 2</h5>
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
          <h2>Preference List</h2>
        </div>
       
        <div class="card p-4 mt-4">
          <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="mb-0">All Categories</h5>
            <a href="${pageContext.request.contextPath}/PreferenceController?action=list" class="btn btn-primary">Back</a>
          </div>

          <!-- Table -->
          <div class="table-responsive">
            <table class="table table-bordered table-striped">
              <thead class="table-light">
                <tr>
                  <th>Id</th>
                  <th>Name</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody>
              	<c:forEach var="preference" items="${preferenceList}" varStatus="status">
                  <tr>
                    <td>${status.index+1}</td>
					<td>${ preference.name}</td>
                    <td>
                    <a href="${pageContext.request.contextPath}/PreferenceController?action=EDIT&id=${preference.id}" 
   					class="btn btn-sm btn-primary">Edit</a>

				<a href="${pageContext.request.contextPath}/PreferenceController?action=DELETE&id=${preference.id}" 
				   class="btn btn-sm btn-danger" 
				   onclick="return confirm('Are you sure you want to delete this record?');">
				   Delete
				</a>
				</td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
            <!-- Pagination -->
<div class="mt-3">
  <nav aria-label="Page navigation">
    <ul class="pagination">
      <c:forEach begin="1" end="${noOfPages}" var="i">
        <c:choose>
          <c:when test="${i == currentPage}">
            <li class="page-item active">
              <a class="page-link" href="#">${i}</a>
            </li>
          </c:when>
          <c:otherwise>
            <li class="page-item">
              <a class="page-link" href="${pageContext.request.contextPath}/PreferenceController?action=LIST&page=${i}">${i}</a>
            </li>
          </c:otherwise>
        </c:choose>
      </c:forEach>
    </ul>
  </nav>
</div>
            
          </div>
        </div>
      </main>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
