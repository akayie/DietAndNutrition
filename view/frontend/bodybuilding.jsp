<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.BodyBuildingFood, dao.BodyBuildingFoodDAO" %>

<!DOCTYPE html>
<html lang="my">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Body Building Foods Results</title>
  <style>body {
      font-family: "Segoe UI", sans-serif;
      background: #f5f7fa;
      margin: 0;
      padding: 0;
    }
    /* Navbar */
    header nav {
      display: flex;
      justify-content: space-between;
      align-items: center;
      max-width: 1200px;
      margin: 0 auto;
      padding: 0 30px;
      background: linear-gradient(to right, #4CAF50, #8BC34A);
      color: white;
      position: sticky;
      top: 0;
      z-index: 100;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }

    .logo {
      font-size: 1.8rem;
      font-weight: 700;
      color: white;
    }

    .nav-links {
      display: flex;
      list-style: none;
      gap: 25px;
      align-items: center;
    }

    .nav-links a {
      color: white;
      text-decoration: none;
      font-weight: 500;
      font-size: 1rem;
      padding: 6px 12px;
      transition: color 0.3s, background 0.3s;
      border-radius: 5px;
    }

    .nav-links a:hover {
      color: #e8f5e9;
      background-color: rgba(255, 255, 255, 0.1);
    }

    .dropdown {
      position: relative;
    }

    .dropdown-content {
      display: none;
      position: absolute;
      top: 100%;
      left: 0;
      background-color: white;
      min-width: 180px;
      box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
      border-radius: 6px;
      padding: 5px 0;
      z-index: 1000;
    }

    .dropdown-content li {
      list-style: none;
    }

    .dropdown-content a {
      display: block;
      padding: 10px 15px;
      color: #333;
      font-weight: 400;
      transition: background 0.3s, color 0.3s;
    }

    .dropdown-content a:hover {
      background-color: #f1f8e9;
      color: #10B981;
    }

    .dropdown:hover .dropdown-content {
      display: block;
    }

    /* Page Header */
    .page-header {
      font-size: 3rem;
      font-weight: 700;
      color: var(--dark);
      text-align: center;
      margin: 2rem 0;
      position: relative;
    }

    .page-header::after {
      content: '';
      position: absolute;
      bottom: -10px;
      left: 50%;
      transform: translateX(-50%);
      width: 120px;
      height: 4px;
      background: linear-gradient(90deg, var(--primary), var(--secondary), var(--tertiary));
      border-radius: 2px;
    }

    .container {
      width: 90%;
      max-width: 1000px;
      margin: 20px auto;
    }
    .food-card {
      background: white;
      border-radius: 12px;
      padding: 20px;
      margin-bottom: 20px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      display: flex;
      gap: 20px;
      align-items: center;
      flex-wrap: wrap;
    }
    .food-img {
      width: 150px;
      height: 150px;
      object-fit: cover;
      border-radius: 12px;
      flex-shrink: 0;
    }
    .food-details {
      flex: 1;
    }
    .food-details h2 {
      margin: 0;
      font-size: 20px;
      color: #333;
    }
    .food-info {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 15px;
      margin: 10px 0;
    }
    .food-info div {
      background: #f0f0f0;
      padding: 10px;
      border-radius: 8px;
      text-align: center;
      font-size: 14px;
    }
    .description {
      color: #555;
      font-size: 14px;
      line-height: 1.5;
    }
     /* ခလုတ်ကို အောက် ညာထောင့်မှာ fix လုပ်ထား */
    .corner-btn {
      position: fixed;
      bottom: 20px;   /* အောက်ကနေ 20px */
      right: 20px;    /* ညာဘက်ကနေ 20px */
      background: #4caf50;
      color: white;
      padding: 14px 28px;
      border: none;
      border-radius: 30px; /* အဝိုင်းနားလေး */
      font-size: 16px;
      cursor: pointer;
      box-shadow: 0 4px 8px rgba(0,0,0,0.2);
      transition: 0.3s;
    }
    .corner-btn:hover {
      background: #43a047;
    }
  </style>
</head>
<body>
 <!-- Header -->
    <header>
        <nav>
            <div class="logo">NutriGuide</div>
            <ul class="nav-links">
                <li><a href="#">Home</a></li>
                <li><a href="mealplan.jsp">Meal Plan</a>
</li>
                <li><a href="result.jsp">Food Result</a></li>
                <li>
                    <a href="#">Food▼</a>
                    <div class="dropdown-content">
                        <a href="energyfood.jsp">Energy Foods</a>
                        <a href="bodybuilding.jsp">Body Building Foods</a>
                        <a href="protective.jsp">Protective Foods</a>
                    </div>
                </li>
                <li>
                    <a href="#">Account ▼</a>
                    <div class="dropdown-content">
                        <a href="userLogin.jsp">Login</a>
                        <a href="user.jsp">Register</a>
                    </div>
                </li>
            </ul>
        </nav>
    </header>
  <div>
    💪 Body Building Foods Results Page
  </div>
<%
    // DAO မှ DB ထဲက BodyBuilding Food List ရယူ
    BodyBuildingFoodDAO foodDao = new BodyBuildingFoodDAO();
    List<BodyBuildingFood> bbFoods = foodDao.get(); 
    // သင့် DAO ထဲမှာ getAllBodyBuildingFoods() ဆိုတဲ့ method မရှိရင် getPaginated() သုံးလို့ရ
%>
  <div class="container">
    <% for(BodyBuildingFood food : bbFoods) { %>
      <div class="food-card">
        <img src="<%= food.getImage_path() != null ? request.getContextPath() + "/" + food.getImage_path() : "https://via.placeholder.com/150" %>" 
             alt="<%= food.getName() %>" class="food-img">
        <div class="food-details">
          <h2><%= food.getName() %></h2>
          <div class="food-info">
            <div>Calories: <%= food.getCalories() %></div>
            <div>Protein: <%= food.getProtein() %> g</div>
          </div>
          <p class="description"><%= food.getDescription() %></p>
        </div>
      </div>
    <% } %>
  </div>

  <button class="corner-btn" onclick="location.href='allBodyBuildingFoods.jsp'">See More Foods</button>
</body>
</html>
