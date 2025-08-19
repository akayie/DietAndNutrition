<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Create Food</title>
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
      padding: 10px;
      display: block;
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
        <div class="card p-4 mt-4">
          <div class="d-flex justify-content-between mb-3">
            <h5>Create New Food</h5>
            <a href="${pageContext.request.contextPath}/ProtectivefoodController?action=list" class="btn btn-primary">Back</a>
          </div>

          <form action="${pageContext.request.contextPath}/ProtectivefoodController" method="POST" enctype="multipart/form-data">
            <input type="hidden" name="id" value="${food.id}">

            <div class="mb-3">
              <label class="form-label">Name</label>
              <input type="text" name="name" class="form-control" placeholder="Eg: Rice" value="${food.name}" required>
            </div>

            <div class="row">
              <div class="col-md-3 mb-3">
                <label class="form-label">Calories</label>
                <input type="number" step="0.01" name="calories" class="form-control" placeholder="Eg: 130.00" value="${food.calories}">
              </div>
              <div class="col-md-3 mb-3">
                <label class="form-label">Fiber (g)</label>
                <input type="number" step="0.01" name="fiber" class="form-control" placeholder="Eg: 2.50" value="${food.fiber}">
              </div>
              <div class="col-md-3 mb-3">
                <label class="form-label">Sugar (g)</label>
                <input type="number" step="0.01" name="sugar" class="form-control" placeholder="Eg: 28.00" value="${food.sugar}">
              </div>
              <div class="col-md-3 mb-3">
                <label class="form-label">Vitamin </label>
                <input type="text" step="0.01" name="vitamin" class="form-control" placeholder="Eg: A, C, K" value="${food.vitamin}">
              </div>
              <div class="col-md-3 mb-3">
                <label class="form-label">Minerals </label>
                <input type="text" step="0.01" name="minerals" class="form-control" placeholder="Eg: Iron, Calcium, Magnesium" value="${food.minerals}">
              </div>
              
            </div>

            <div class="mb-3">
              <label class="form-label">Description</label>
              <textarea name="description" class="form-control" rows="3" placeholder="Enter description...">${food.description}</textarea>
            </div>

            <div class="mb-3">
              <label class="form-label">Upload Image</label>
              <input type="file" name="image" class="form-control" accept="image/*" >
              <input type="hidden" name="oldImage" value="${food.image_path }">
              <img src="${food.image_path}" width="20%" height="20%">
            </div>

            <button type="submit" class="btn btn-primary">Save</button>
          </form>
        </div>
      </main>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
