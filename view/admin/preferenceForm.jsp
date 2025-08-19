<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Create Preference</title>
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
            <h5>Create New Preference</h5>
            <a href="${pageContext.request.contextPath}/PreferenceController?action=list" class="btn btn-primary">Back</a>
          </div>

          <form action="${pageContext.request.contextPath}/PreferenceController" method="POST">
            <input type="hidden" name="id" value="${preference.id}">
            
            <div class="mb-3">
              <label for="preferenceName" class="form-label">Name</label>
              <input type="text" name="name" id="preferenceName" class="form-control" 
                     placeholder="Eg: Loss Weight" value="${preference.name}">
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
