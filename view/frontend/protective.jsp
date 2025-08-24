<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.ProtectiveFood, dao.ProtectiveFoodDAO" %>

<!DOCTYPE html>
<html lang="my">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Protective Foods Results</title>
  <style>body {
      font-family: "Segoe UI", sans-serif;
      background: #f5f7fa;
      margin: 0;
      padding: 0;
    }
    header {
      background: #4caf50;
      color: white;
      text-align: center;
      padding: 20px;
      font-size: 24px;
      font-weight: bold;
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
  <header>
    💪 Protective Foods Results Page
  </header>
<%
    // DAO မှ DB ထဲက BodyBuilding Food List ရယူ
    ProtectiveFoodDAO foodDao = new ProtectiveFoodDAO();
    List<ProtectiveFood> pFoods = foodDao.get(); 
    // သင့် DAO ထဲမှာ getAllBodyBuildingFoods() ဆိုတဲ့ method မရှိရင် getPaginated() သုံးလို့ရ
%>
  <div class="container">
    <% for(ProtectiveFood food : pFoods) { %>
      <div class="food-card">
        <img src="<%= food.getImage_path() != null ? request.getContextPath() + "/" + food.getImage_path() : "https://via.placeholder.com/150" %>" 
             alt="<%= food.getName() %>" class="food-img">
        <div class="food-details">
          <h2><%= food.getName() %></h2>
          <div class="food-info">
            <div>Calories: <%= food.getCalories() %> g</div>
            <div>Fiber: <%= food.getFiber() %> g</div>
            <div>Sugar: <%= food.getSugar() %> g</div>
            <div>Vitamin: <%= food.getVitamin() %> </div>
            <div>Minerals: <%= food.getMinerals() %> </div>
          </div>
          <p class="description"><%= food.getDescription() %></p>
        </div>
      </div>
    <% } %>
  </div>

  <button class="corner-btn" onclick="location.href='allProtectiveFoods.jsp'">See More Foods</button>
</body>
</html>
