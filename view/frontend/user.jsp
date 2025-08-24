<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.*, model.*,dao.*" %>

<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>NutriTrack | Register</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Poppins', sans-serif;
      background-color: #1ccd51;
      color: #1a202c;
    }

    .form-container {
      background: linear-gradient(to right, #ebf4ed, #54b6e7);
      backdrop-filter: blur(10px);
      border-radius: 20px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
      max-width: 700px;
      padding: 2.5rem;
      width: 100%;
    }

    input:focus,
    select:focus {
      outline: none;
      border-color: #38b2ac;
      box-shadow: 0 0 0 2px rgba(56, 178, 172, 0.3);
    }

    .form-title {
      color: #001f3f;
    }

    button {
      background: #001f3f;
      transition: background 0.3s ease;
    }

    button:hover {
      background: #003366;
    }
  </style>
</head>

<body class="min-h-screen flex items-center justify-center p-4">

  <div class="form-container">
    <div class="text-center mb-8">
      <img src="${pageContext.request.contextPath}/logoLogin.png" alt="Logo" class="mx-auto w-20 mb-4" />
      <h1 class="text-3xl font-bold form-title">NutriTrack</h1>
      <p class="text-gray-700 mt-2">Create Your Account</p>
    </div>

    <form id="registerForm" action="${pageContext.request.contextPath}/UserController" method="post" class="space-y-6">

      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label for="name" class="block text-sm font-medium">User Name</label>
          <input type="text" id="name" name="name" required placeholder="Your name..." value="${user.name}" class="mt-1 px-4 py-2 border rounded-md w-full">
        </div>
        <div>
          <label for="email" class="block text-sm font-medium">Email Address</label>
          <input type="email" id="email" name="email" required placeholder="you@example.com" value="${user.email}" class="mt-1 px-4 py-2 border rounded-md w-full">
        </div>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label for="password" class="block text-sm font-medium">Password</label>
          <input type="password" id="password" name="password" required placeholder="••••••••" value="${user.password}" class="mt-1 px-4 py-2 border rounded-md w-full">
        </div>
        <div>
          <label for="age" class="block text-sm font-medium">Age</label>
          <input type="number" id="age" name="age" required value="${user.age}" class="mt-1 px-4 py-2 border rounded-md w-full">
        </div>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label for="gender" class="block text-sm font-medium">Gender</label>
          <select id="gender" name="gender" required class="mt-1 px-4 py-2 border rounded-md w-full">
            <option value="">Select Gender</option>
            <option value="male" ${user.gender == 'male' ? 'selected' : ''}>Male</option>
            <option value="female" ${user.gender == 'female' ? 'selected' : ''}>Female</option>
          </select>
        </div>
       
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label for="height" class="block text-sm font-medium">Height (cm)</label>
          <input type="number" id="height" name="height" required value="${user.height}" class="mt-1 px-4 py-2 border rounded-md w-full">
        </div>
        <div>
          <label for="weight" class="block text-sm font-medium">Weight (kg)</label>
          <input type="number" id="weight" name="weight" required value="${user.weight}" class="mt-1 px-4 py-2 border rounded-md w-full">
        </div>
      </div>

        <div>
          <label for="disease_id" class="block text-sm font-medium">Disease</label>
          <%
            DiseaseDAO dao = new DiseaseDAO();
					ArrayList<Disease> diseaseList = dao.get();
          %>
          <select id="disease_id" name="disease_id" required class="mt-1 px-4 py-2 border rounded-md w-full">
            <option value="">Select Disease</option>
            <%
              for (Disease dis : diseaseList) {
            %>
<option value="<%= dis.getId() %>"><%= dis.getName() %></option>
            <%
              }
            %>
          </select>
        </div>
      

     <!-- Submit Button -->
<div class="flex justify-center">
  <button type="submit" class="mt-6 py-3 px-8 rounded-lg font-semibold text-white bg-blue-600 hover:bg-blue-700 shadow-md transition duration-300">
    Register
  </button>
</div>

<!-- Switch to Login -->
<div class="text-center mt-6 text-sm">
  Already have an account?
  <a href="login.jsp" class="text-blue-700 font-semibold hover:underline">
    Login
  </a>
</div>

    </form>
  </div>

  <div class="fixed -z-10 inset-0 overflow-hidden">
    <img src="${pageContext.request.contextPath}/loginbg.png" alt="Background" class="w-full h-full object-cover" />
  </div>
</body>
</html>
