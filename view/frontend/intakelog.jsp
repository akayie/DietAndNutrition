<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="my">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Intake Log History</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600;700&family=Lobster&display=swap" rel="stylesheet">
  
  <style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
	background: linear-gradient(135deg, rgba(255, 255, 255, 0.9) 0%,
		rgba(240, 248, 240, 0.9) 100%),
		url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="100" height="100" viewBox="0 0 100 100"><rect width="100" height="100" fill="%23f8f9fa"/><path d="M0 0L100 100" stroke="%23e9ecef" stroke-width="1"/><path d="M100 0L0 100" stroke="%23e9ecef" stroke-width="1"/></svg>');
	background-size: cover;
	background-attachment: fixed;
	color: #2c3e50;
	line-height: 1.6;
} /* Header Styles */
header {
	background: linear-gradient(to right, #4CAF50, #8BC34A);
	color: white;
	padding: 15px 0;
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

.nav-links a:hover {
	color: #e8f5e9;
}

.dropdown-content {
	display: none;
	position: absolute;
	background-color: white;
	min-width: 160px;
	box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
	z-index: 1;
	border-radius: 5px;
	overflow: hidden;
	padding: 10px;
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
    /* Timeline */
    .timeline {
      border-left: 4px solid var(--primary);
      max-width: 800px;
      margin: 0 auto 3rem auto;
      padding-left: 50px;
    }

    .log-entry {
      background: white;
      border-radius: 15px;
      padding: 20px 25px;
      margin-bottom: 20px;
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
      position: relative;
      transition: transform 0.3s, box-shadow 0.3s;
    }
    .log-entry:hover {
      transform: translateY(-5px);
      box-shadow: 0 8px 25px rgba(0,0,0,0.15);
    }
    .log-entry::before {
      content: '';
      position: absolute;
      left: -45px;
      top: 25px;
      width: 18px;
      height: 18px;
      background-color: var(--primary);
      border-radius: 50%;
      border: 3px solid white;
      box-shadow: 0 0 0 2px var(--primary);
    }

    .log-time { font-size: 14px; color: #666; margin-bottom: 5px; }
    .log-food { font-size: 18px; font-weight: 600; margin-bottom: 5px; color: #333; }
    .log-info { font-size: 14px; color: #555; }

    /* Add Button */
    .corner-btn {
      position: fixed;
      bottom: 25px;
      right: 25px;
      background: var(--primary);
      color: white;
      padding: 14px 28px;
      border: none;
      border-radius: 30px;
      font-size: 16px;
      cursor: pointer;
      box-shadow: 0 5px 15px rgba(0,0,0,0.2);
      animation: pulse 2s infinite alternate;
      transition: transform 0.2s;
      z-index: 100;
    }
    .corner-btn:hover { transform: scale(1.1); }

    @keyframes pulse {
      0% { background-color: var(--primary); }
      50% { background-color: var(--secondary); }
      100% { background-color: var(--primary); }
    }

    /* Responsive */
    @media (max-width: 768px) {
      .timeline { padding-left: 20px; }
      .log-entry::before { left: -30px; top: 20px; }
      .nav-links { flex-direction: column; gap: 10px; }
    }
    .page-header {
    font-family: 'Lobster', cursive; /* or 'Poppins', sans-serif */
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
    background: linear-gradient(90deg, var(--primary), var(--secondary), var(--accent));
    border-radius: 2px;
}
    
  </style>
</head>
<body>

  <!-- Navbar -->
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

  <!-- Page Title -->
  <div class="page-header">📜 Intake Log History</div>

  <!-- Timeline -->
  <div class="timeline">
    <div class="log-entry">
      <div class="log-time">08:30 AM - Breakfast</div>
      <div class="log-food">🍚 Rice + 🥚 Egg</div>
      <div class="log-info">Calories: 210 | Protein: 8g | Carbs: 38g | Fat: 5g</div>
    </div>

    <div class="log-entry">
      <div class="log-time">12:45 PM - Lunch</div>
      <div class="log-food">🍗 Chicken + 🥗 Green Beans</div>
      <div class="log-info">Calories: 270 | Protein: 29g | Carbs: 7g | Fat: 14g</div>
    </div>

    <div class="log-entry">
      <div class="log-time">04:15 PM - Snack</div>
      <div class="log-food">🍎 Apple</div>
      <div class="log-info">Calories: 95 | Protein: 0.5g | Carbs: 25g | Fat: 0.3g</div>
    </div>

    <div class="log-entry">
      <div class="log-time">07:30 PM - Dinner</div>
      <div class="log-food">🍝 Pasta + 🥦 Broccoli</div>
      <div class="log-info">Calories: 340 | Protein: 12g | Carbs: 58g | Fat: 8g</div>
    </div>
  </div>

  <!-- Add Button -->
  <button class="corner-btn">➕ Add New Log</button>

</body>
</html>
