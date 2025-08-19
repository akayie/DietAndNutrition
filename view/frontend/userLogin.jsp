<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.*, model.*" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NutriTrack | Diet & Nutrition Companion</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
         @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');

        .card {
            background: #7ed0f3;
            padding: 40px;
            border-radius: 20px;
            width: 380px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            font-size: 26px;
            font-weight: bold;
            color: #001f3f;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-size: 14px;
            color: #222;
        }

        input,
        select {
            width: 100%;
            border: none;
            border-bottom: 2px solid #333;
            background: transparent;
            padding: 10px;
            margin-bottom: 18px;
            font-size: 14px;
        }

        .options {
            display: flex;
            justify-content: space-between;
            font-size: 13px;
            margin-bottom: 20px;
        }

        .options label {
            display: flex;
            align-items: center;
        }

        .options a {
            text-decoration: none;
            color: #001f3f;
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

        .hidden {
            display: none;
        }

        :root {
            --primary-green: #38b2ac;
            --secondary-green: #48bb78;
            --light-green: #c6f6d5;
            --dark-green: #2c7a7b;
        }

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
        }

        .form-container:hover {
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
        }

        .form-tab {
            transition: all 0.3s ease;
        }

        .form-tab.active {
            background-color: var(--primary-green);
            color: white;
        }

        .nutri-icon {
            width: 120px;
            margin: 0 auto;
        }

        input:focus {
            border-color: var(--primary-green) !important;
            box-shadow: 0 0 0 1px var(--primary-green) !important;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(56, 178, 172, 0.4);
        }

        .nutrition-facts {
            background-color: rgba(56, 178, 172, 0.1);
            border-left: 4px solid var(--primary-green);
        }

        #fruit-animation {
            position: absolute;
            pointer-events: none;
        }
    </style>
</head>

<body class="min-h-screen flex items-center justify-center p-4">
    <div id="fruit-animation"></div>

    <div class="form-container w-full max-w-xl mx-auto p-8 relative z-10">
        <!-- Logo and Title -->
        <div class="text-center mb-8">
            <div class="nutri-icon mb-4">
                <img src="${pageContext.request.contextPath}/logoLogin.png"
                     alt="Nutrition app logo" class="mx-auto w-24" />
            </div>
            <h1 class="text-3xl font-bold text-gray-800">NutriTrack</h1>
            <p class="text-gray-600 mt-2">Your Personalized Diet & Nutrition Companion</p>
        </div>

        <!-- Login Form -->
       
        <form id="loginForm" action="${pageContext.request.contextPath}/UserController" method="post" class="space-y-6">
            <div class="px-5">
                <label for="login-email" class="block text-sm font-medium text-gray-700 mb-1">Email Address</label>
                <input type="email" id="login-email" name="email" required placeholder="your@email.com"
                       class="w-full px-4 py-2 border-b-2 border-gray-400 focus:outline-none">
            </div>

            <div class="px-5">
                <label for="login-password" class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                <input type="password" id="login-password" name="password" required placeholder="••••••••"
                       class="w-full px-4 py-2 border-b-2 border-gray-400 focus:outline-none">
            </div>

            <div class="flex items-center justify-between px-5">
                <div class="flex items-center">
                    <input id="remember-me" type="checkbox" name="remember" class="mr-2">
                    <label for="remember-me">Remember me</label>
                </div>
                <a href="#" class="text-green-600 hover:text-green-700">Forgot password?</a>
            </div>

            <button type="submit" class="btn-primary w-full py-3 rounded-lg text-white font-semibold">
                Login
            </button>

            <div class="switch">
                Don't have an account? <a href="javascript:void(0);" onclick="showRegister()">Register</a>
            </div>
        </form>

        <!-- Register Form -->
        <form id="registerForm" action="${pageContext.request.contextPath}/UserController" method="post" class="space-y-6 hidden">
            <div class="grid grid-cols-2 gap-4">
                <div class="px-3">
                    <label for="userName" class="block text-sm font-medium text-gray-700 mb-1">User Name</label>
                    <input type="text" id="userName" name="username" required placeholder="Your name..."
                           class="w-full px-4 py-1 rounded-lg border border-gray-300">
                </div>
                <div class="px-3">
                    <label for="role" class="block text-sm font-medium text-gray-700 mb-1">Role</label>
                    <input type="text" id="role" name="role" required placeholder="admin"
                           class="w-full px-4 py-1 rounded-lg border border-gray-300">
                </div>
            </div>

            <div class="grid grid-cols-2 gap-4">
                <div class="px-3">
                    <label for="register-email" class="block text-sm font-medium text-gray-700 mb-1">Email Address</label>
                    <input type="email" id="register-email" name="email" required placeholder="your@email.com"
                           class="w-full px-4 py-1 rounded-lg border border-gray-300">
                </div>
                <div class="px-3">
                    <label for="register-password" class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                    <input type="password" id="register-password" name="password" required placeholder="••••••••"
                           class="w-full px-4 py-1 rounded-lg border border-gray-300">
                </div>
            </div>

            <div class="grid grid-cols-2 gap-4">
                <div class="px-3">
                    <label for="age" class="block text-sm font-medium text-gray-700 mb-1">Age:</label>
                    <input type="number" id="age" name="age" required
                           class="w-full px-4 py-1 rounded-lg border border-gray-300">
                </div>
                <div class="px-3">
                    <label for="gender" class="block text-sm font-medium text-gray-700 mb-1">Gender:</label>
                    <select id="gender" name="gender" required
                            class="w-full px-4 py-1 rounded-lg border border-gray-300">
                        <option value="">Select Gender</option>
                        <option value="male">Male</option>
                        <option value="female">Female</option>
                    </select>
                </div>
            </div>

            <div class="grid grid-cols-2 gap-4">
                <div class="px-3">
                    <label for="height">Height:</label>
                    <input type="number" id="height" name="height" required
                           class="w-full px-4 py-1 rounded-lg border border-gray-300">
                </div>
                <div class="px-3">
                    <label for="weight">Weight</label>
                    <input type="number" id="weight" name="weight" required
                           class="w-full px-4 py-1 rounded-lg border border-gray-300">
                </div>
            </div>

            <div class="grid grid-cols-2 gap-4">
                <div class="px-3">
                    <label for="preference" class="block text-sm font-medium text-gray-700 mb-1">Preference:</label>
                    <select id="preference" name="preference" required
                            class="w-full px-4 py-1 rounded-lg border border-gray-300">
                        <option value="">Select Preference</option>
                        <option value="loseweight">Lose Weight</option>
                        <option value="gainweight">Gain Weight</option>
                    </select>
                </div>
                
                <div class="px-3">
                      <label for="disease">Disease:</label>
        <select id="disease" name="disease" required>
            <option value="">Select Disease</option>
            <c:forEach var="u" items="${userList}">
                <option value="${u.id}"><c:out value="${u.name}"/></option>
            </c:forEach>
        </select>
                </div>
            </div>

            <button type="submit" class="btn-primary w-full py-3 rounded-lg text-white font-semibold">
                Register
            </button>

            <div class="switch">
                Already have an account? <a href="javascript:void(0);" onclick="showLogin()">Login</a>
            </div>
        </form>
    </div>

    <!-- Background Image -->
    <div class="fixed -z-10 inset-0 overflow-hidden">
        <img src="${pageContext.request.contextPath}/loginbg.png"
             alt="Background" class="w-full h-full object-cover" />
    </div>

    <script>

    document.addEventListener('DOMContentLoaded', function () {
       const loginTab = document.getElementById('login-tab');
       const registerTab = document.getElementById('register-tab');
       const loginForm = document.getElementById('login-form');
       const registerForm = document.getElementById('register-form');

       // Switch between login and register forms
       loginTab.addEventListener('click', function () {
           loginTab.classList.add('active');
           registerTab.classList.remove('active');
           loginForm.classList.remove('hidden');
           registerForm.classList.add('hidden');
       });

       registerTab.addEventListener('click', function () {
           registerTab.classList.add('active');
           loginTab.classList.remove('active');
           registerForm.classList.remove('hidden');
           loginForm.classList.add('hidden');
       });

       // Form validation
       loginForm.addEventListener('submit', function (e) {
           e.preventDefault();
           const email = document.getElementById('login-email').value;
           const password = document.getElementById('login-password').value;

           if (!email || !password) {
               alert('Please fill in all fields');
               return;
           }

           console.log('Login submitted:', { email, password });
           alert('Successfully logged in! Redirecting...');
           // Here you would typically send the data to your server
       });

       registerForm.addEventListener('submit', function (e) {
           e.preventDefault();
           const firstName = document.getElementById('first-name').value;
           const lastName = document.getElementById('last-name').value;
           const email = document.getElementById('register-email').value;
           const password = document.getElementById('register-password').value;
           const confirmPassword = document.getElementById('confirm-password').value;
           const termsChecked = document.getElementById('terms').checked;

           if (!firstName || !lastName || !email || !password || !confirmPassword) {
               alert('Please fill in all fields');
               return;
           }

           if (password !== confirmPassword) {
               alert('Passwords do not match');
               return;
           }

           if (password.length < 8) {
               alert('Password must be at least 8 characters long');
               return;
           }

           if (!termsChecked) {
               alert('You must agree to the Terms of Service and Privacy Policy');
               return;
           }

           console.log('Register submitted:', { firstName, lastName, email, password });
           alert('Account created successfully! Redirecting...');
           // Here you would typically send the data to your server
       });

       // Create floating fruits animation
       const fruitAnimation = document.getElementById('fruit-animation');
       const fruits = ['🥑', '🍎', '🍊', '🥦', '🍓'];

       function createFruit() {
           const fruit = document.createElement('div');
           fruit.textContent = fruits[Math.floor(Math.random() * fruits.length)];
           fruit.style.position = 'absolute';
           fruit.style.fontSize = Math.random() * 20 + 10 + 'px';
           fruit.style.left = Math.random() * window.innerWidth + 'px';
           fruit.style.top = window.innerHeight + 'px';
           fruit.style.opacity = Math.random() * 0.5 + 0.3;
           fruit.style.animation = `floatUp ${Math.random() * 10 + 5}s linear forwards`;

           fruitAnimation.appendChild(fruit);

           setTimeout(() => {
               fruit.remove();
           }, 15000);
       }

       // Add keyframes for fruit animation
       const style = document.createElement('style');
       style.textContent = `
           @keyframes floatUp {
               0% {
                   transform: translateY(0) rotate(0deg);
                   opacity: 0.3;
               }
               100% {
                   transform: translateY(-100vh) rotate(360deg);
                   opacity: 0;
               }
           }
       `;
       document.head.appendChild(style);

       // Create fruits periodically
       setInterval(createFruit, 1000);
   });



        function showRegister() {
            document.getElementById('loginForm').classList.add('hidden');
            document.getElementById('registerForm').classList.remove('hidden');
        }
        function showLogin() {
            document.getElementById('registerForm').classList.add('hidden');
            document.getElementById('loginForm').classList.remove('hidden');
        }
    </script>
</body>
</html>
