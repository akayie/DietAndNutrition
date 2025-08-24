<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page import="java.util.*, model.*, dao.*" %>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>NutriTrack | Login</title>
<script src="https://cdn.tailwindcss.com"></script>
<style>
/* (login-specific CSS or common CSS here, you can copy from original) */
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');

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
  overflow: hidden;
  transition: all 0.3s ease;
  max-width: 400px;
  margin: auto;
  padding: 2rem;
}

input[type="email"], input[type="password"] {
  width: 100%;
  padding: 10px;
  border-bottom: 2px solid #333;
  background: transparent;
  font-size: 14px;
  margin-bottom: 1rem;
  border: none;
  outline: none;
}

button {
  width: 100%;
  padding: 12px;
  background: #001f3f;
  color: white;
  font-size: 15px;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  margin-top: 5px;
}

button:hover {
  background: #003366;
}

.switch {
  text-align: center;
  margin-top: 20px;
  font-size: 14px;
}

.switch a {
  color: #001f3f;
  font-weight: bold;
  text-decoration: none;
  cursor: pointer;
}

</style>
</head>

<body class="min-h-screen flex items-center justify-center p-4">

  <div class="form-container">
    <div class="text-center mb-8">
      <img src="${pageContext.request.contextPath}/logoLogin.png" alt="Nutrition app logo" class="mx-auto w-24" />
      <h1 class="text-3xl font-bold text-gray-800 mt-4">NutriTrack</h1>
      <p class="text-gray-600 mt-2">Your Personalized Diet & Nutrition Companion</p>
    </div>

    <form id="loginForm" action="${pageContext.request.contextPath}/LoginController" method="post" class="space-y-6">

      <label for="login-email" class="block text-sm font-medium text-gray-700 mb-1">Email Address</label>
      <input type="email" id="login-email" name="email" required placeholder="your@email.com"
        value="${user.email}">

      <label for="login-password" class="block text-sm font-medium text-gray-700 mb-1">Password</label>
      <input type="password" id="login-password" name="password" required placeholder="••••••••"
        value="${user.password}">

      <div class="flex items-center justify-between mb-4">
        <label class="flex items-center">
          <input id="remember-me" type="checkbox" name="remember" class="mr-2" />
          Remember me
        </label>
        <a href="#" class="text-green-600 hover:text-green-700">Forgot password?</a>
      </div>

      <button type="submit">Login</button>

      <div class="switch">
        Don't have an account? <a href="user.jsp">Register</a>
      </div>
    </form>
  </div>

  <div class="fixed -z-10 inset-0 overflow-hidden">
    <img src="${pageContext.request.contextPath}/loginbg.png" alt="Background" class="w-full h-full object-cover" />
  </div>

  <script>
    document.getElementById('loginForm').addEventListener('submit', function(e) {
      // Optional: client side validation here
      // e.preventDefault();
      // Add your login submit logic here or leave for server side processing
    });
  </script>
</body>
</html>
