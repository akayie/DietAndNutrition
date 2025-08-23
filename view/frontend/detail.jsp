<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="my">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>အစားအသောက် ရလဒ်များ</title>

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Lobster&family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

  <style>
    :root {
      --primary: #F59E0B;
      --secondary: #10B981;
      --tertiary: #3B82F6;
      --dark: #1F2937;
      --light: #F9FAFB;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    body {
      background: linear-gradient(135deg, rgba(255,255,255,0.9) 0%, rgba(240,248,240,0.9) 100%);
      color: #2c3e50;
      line-height: 1.6;
    }

    /* Navbar */
    header {
      background: linear-gradient(to right, #4CAF50, #8BC34A);
      color: white;
      padding: 15px 0;
      position: sticky;
      top: 0;
      z-index: 100;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    nav {
      display: flex;
      justify-content: space-between;
      align-items: center;
      max-width: 1200px;
      margin: 0 auto;
      padding: 0 20px;
    }

    .logo {
      font-size: 1.8rem;
      font-weight: 700;
      color: white;
    }

    .nav-links {
      display: flex;
      list-style: none;
    }

    .nav-links li {
      position: relative;
      margin-left: 25px;
    }

    .nav-links a {
      color: white;
      text-decoration: none;
      font-weight: 500;
      transition: color 0.3s;
    }

    .nav-links a:hover { color: #e8f5e9; }

    .dropdown-content {
      display: none;
      position: absolute;
      top: 100%;
      left: 0;
      background-color: white;
      min-width: 160px;
      box-shadow: 0 8px 16px rgba(0,0,0,0.1);
      z-index: 1;
      border-radius: 5px;
      overflow: hidden;
    }

    .dropdown-content a {
      color: #333;
      padding: 8px 12px;
      text-decoration: none;
      display: block;
      font-weight: normal;
      transition: background 0.3s;
    }

    .dropdown-content a:hover {
      background-color: #f1f8e9;
      color: #4CAF50;
    }

    .nav-links li:hover .dropdown-content {
      display: block;
    }

    /* Page Header */
    .page-header {
      font-family: 'Lobster', cursive;
      font-size: 2.8rem;
      font-weight: 700;
      text-align: center;
      margin: 2rem 0;
      position: relative;
      color: var(--primary);
      text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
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

    /* Container & Cards */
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
      transition: transform 0.3s, box-shadow 0.3s;
    }

    .food-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 8px 16px rgba(0,0,0,0.15);
    }

    .food-img {
      width: 150px;
      height: 150px;
      object-fit: cover;
      border-radius: 12px;
      flex-shrink: 0;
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

    /* Fixed Button */
    .corner-btn {
      position: fixed;
      bottom: 20px;
      right: 20px;
      background: #4caf50;
      color: white;
      padding: 14px 28px;
      border: none;
      border-radius: 30px;
      font-size: 16px;
      cursor: pointer;
      box-shadow: 0 4px 8px rgba(0,0,0,0.2);
      transition: 0.3s;
    }

    .corner-btn:hover { background: #43a047; }

    /* Responsive */
    @media (max-width: 768px) {
      .food-card { flex-direction: column; align-items: center; }
      .food-img { width: 120px; height: 120px; }
    }

  </style>
</head>
<body>

  <!-- Navbar -->
  <header>
    <nav>
      <div class="logo">NutriGuide</div>
      <ul class="nav-links">
        <li><a href="index.jsp">Home</a></li>
        <li><a href="m.jsp">MealPlanItem</a></li>
        <li><a href="result1.jsp">Food Result</a></li>
        <li class="dropdown">
          <a href="#">Food ▼</a>
          <div class="dropdown-content">
            <a href="#">Energy Foods</a>
            <a href="#">Body Building Foods</a>
            <a href="#">Protective Foods</a>
          </div>
        </li>
        <li class="dropdown">
          <a href="#">Account ▼</a>
          <div class="dropdown-content">
            <a href="login1.jsp">Login</a>
            <a href="login1.jsp">Register</a>
          </div>
        </li>
      </ul>
    </nav>
  </header>

  <!-- Page Header -->
  <div class="page-header">📜 Food Details</div>

  <!-- Food Cards -->
  <div class="container">

    <div class="food-card">
      <img src="rice.webp" alt="Rice" class="food-img">
      <div class="food-details">
        <h2>Rice</h2>
        <div class="food-info">
          <div>Calories: 130</div>
          <div>Protein: 2.7g</div>
          <div>Carbs: 28g</div>
          <div>Fat: 0.3g</div>
        </div>
        <p class="description">
          Rice is a primary source of energy for the body and one of the most commonly consumed foods.
        </p>
      </div>
    </div>

    <div class="food-card">
      <img src="chicken.jpg" alt="Chicken" class="food-img">
      <div class="food-details">
        <h2>Chicken</h2>
        <div class="food-info">
          <div>Calories: 239</div>
          <div>Protein: 27g</div>
          <div>Carbs: 0g</div>
          <div>Fat: 14g</div>
        </div>
        <p class="description">
          Chicken is a low-fat, high-quality protein, especially in lean cuts.
        </p>
      </div>
    </div>

    <div class="food-card">
      <img src="beas.jpg" alt="Green Beans" class="food-img">
      <div class="food-details">
        <h2>Green Beans</h2>
        <div class="food-info">
          <div>Calories: 31</div>
          <div>Protein: 1.8g</div>
          <div>Carbs: 7g</div>
          <div>Fat: 0.1g</div>
        </div>
        <p class="description">
          Green beans are highly nutritious, rich in vitamins, iron, and other nutrients.
        </p>
      </div>
    </div>

  </div>

  <!-- Fixed Button -->
  <button class="corner-btn">See More Foods</button>

</body>
</html>
