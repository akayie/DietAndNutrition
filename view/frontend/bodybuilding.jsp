<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="my">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>NutriGuide Foods</title>
  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Myanmar:wght@400;700&display=swap" rel="stylesheet">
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
      font-family: 'Noto Sans Myanmar', sans-serif;
    }

    body {
      background: linear-gradient(135deg, #F3F4F6 0%, #E5E7EB 100%);
      min-height: 100vh;
      color: #2c3e50;
      line-height: 1.6;
    }

    /* Navbar */
    header {
      background: linear-gradient(to right, #4CAF50, #8BC34A);
      position: sticky;
      top: 0;
      z-index: 100;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }

    nav {
      display: flex;
      justify-content: space-between;
      align-items: center;
      max-width: 1200px;
      margin: 0 auto;
      padding: 15px 30px;
      color: white;
    }

    .logo {
      font-size: 1.8rem;
      font-weight: 700;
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

    /* Food Cards */
    .container {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      gap: 2rem;
      width: 100%;
      max-width: 1200px;
      margin: 0 auto 3rem auto;
      padding: 0 20px;
    }

    .card {
      background: white;
      border-radius: 1rem;
      padding: 2rem;
      box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
      width: 320px;
      min-height: 420px;
      transition: transform 0.5s ease, box-shadow 0.5s ease;
      transform-style: preserve-3d;
      position: relative;
      cursor: pointer;
      overflow: hidden;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      align-items: center;
      text-align: center;
    }

    .card h2 {
      color: var(--dark);
      margin-bottom: 1rem;
      font-size: 1.5rem;
    }

    .card p {
      color: #4B5563;
      line-height: 1.6;
      font-size: 1rem;
      margin-bottom: 1.5rem;
    }

    .card:hover {
      transform: translateY(-10px) rotateY(5deg) rotateX(5deg);
      box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
    }

    .food-image {
      width: 150px;
      height: 150px;
      margin: 0 auto 1.5rem;
      border-radius: 50%;
      display: flex;
      justify-content: center;
      align-items: center;
      position: relative;
      transform: translateZ(20px);
      background-color: #F3F4F6;
    }

    .food-image svg {
      position: relative;
      z-index: 2;
      width: 80px;
      height: 80px;
      color: var(--primary);
    }

    .btn {
      padding: 0.6rem 1.2rem;
      background: var(--dark);
      color: white;
      font-size: 0.9rem;
      border: none;
      border-radius: 50px;
      cursor: pointer;
      transition: 0.3s;
      margin-top: auto;
    }

    .btn:hover {
      background: var(--primary);
    }

    /* Responsive */
    @media (max-width: 768px) {
      .container {
        flex-direction: column;
        align-items: center;
      }

      .card {
        width: 100%;
        max-width: 400px;
      }

      .page-header {
        font-size: 2.2rem;
      }

      .nav-links {
        flex-direction: column;
        gap: 15px;
      }
    }

    .back-btn {
      position: fixed;
      bottom: 20px;
      right: 20px;
      background: var(--dark);
      color: white;
      padding: 0.7rem 1.2rem;
      border: none;
      border-radius: 50px;
      cursor: pointer;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
      transition: 0.3s;
      z-index: 1000;
    }

    .back-btn:hover {
      background: var(--primary);
    }
  </style>
</head>

<body>
  <header>
    <nav>
      <div class="logo">NutriGuide</div>
      <ul class="nav-links">
        <li><a href="index1.jsp">Home</a></li>
        <li><a href="m.jsp">MealPlanItem</a></li>
        <li><a href="result1.jsp">Food Result</a></li>
        <li class="dropdown">
          <a href="#">Food ▼</a>
          <ul class="dropdown-content">
            <li><a href="energy.jsp">Energy Foods</a></li>
            <li><a href="bodybuilding.jsp">Body Building Foods</a></li>
            <li><a href="protective.jsp">Protective Foods</a></li>
          </ul>
        </li>
        <li class="dropdown">
          <a href="#">Account ▼</a>
          <ul class="dropdown-content">
            <li><a href="login1.jsp">Login</a></li>
            <li><a href="login1.jsp">Register</a></li>
          </ul>
        </li>
      </ul>
    </nav>
  </header>

  <div class="page-header">Foods</div>

  <div class="container">
    <!-- Energy Foods -->
    <div class="card">
      <div>
        <div class="food-image">
          <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
              d="M13 10V3L4 14h7v7l9-11h-7z" />
          </svg>
        </div>
        <h2>Energy Foods</h2>
        <p>Foods contain carbohydrates and provide the body with adequate nutrition and energy. For example – bread,
          fish, and fruits.</p>
      </div>
      <button class="btn" onclick="location.href='energy.jsp'">See more</button>
    </div>

    <!-- Body Building Foods -->
    <div class="card">
      <div>
        <div class="food-image">
          <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 8h16M4 16h16" />
          </svg>
        </div>
        <h2>Body Building Foods</h2>
        <p>To build muscle, one should consume foods rich in essential nutrients, proteins, and vitamins. For example – eggs, fish, and various types of beans.</p>
      </div>
      <button class="btn" onclick="location.href='bodybuilding.jsp'">See more</button>
    </div>

    <!-- Protective Foods -->
    <div class="card">
      <div>
        <div class="food-image">
          <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
              d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
          </svg>
        </div>
        <h2>Protective Foods</h2>
        <p>Foods that keep the body healthy and help prevent diseases include fruits, vegetables, and low-fat foods.</p>
      </div>
      <button class="btn" onclick="location.href='protective.jsp'">See more</button>
    </div>
  </div>

  <button class="back-btn" onclick="history.back()">Back</button>

  <script>
    // Card 3D effect
    document.querySelectorAll('.card').forEach(card => {
      card.addEventListener('mousemove', (e) => {
        const { left, top, width, height } = card.getBoundingClientRect();
        const x = (e.clientX - left) / width - 0.5;
        const y = (e.clientY - top) / height - 0.5;

        card.style.transform = `translateY(-10px) rotateX(${y * 10}deg) rotateY(${x * 10}deg)`;
      });

      card.addEventListener('mouseleave', () => {
        card.style.transform = '';
      });
    });
  </script>
</body>

</html>
