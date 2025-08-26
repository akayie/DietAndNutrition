<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.*, dao.*" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NutriGuide – Food and Nutrition Advice</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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

    .card:nth-child(1)::before {
      background: var(--primary);
    }

    .card:nth-child(2)::before {
      background: var(--secondary);
    }

    .card:nth-child(3)::before {
      background: var(--tertiary);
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
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, rgba(255, 255, 255, 0.9) 0%, rgba(240, 248, 240, 0.9) 100%), 
                        url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="100" height="100" viewBox="0 0 100 100"><rect width="100" height="100" fill="%23f8f9fa"/><path d="M0 0L100 100" stroke="%23e9ecef" stroke-width="1"/><path d="M100 0L0 100" stroke="%23e9ecef" stroke-width="1"/></svg>');
            background-size: cover;
            background-attachment: fixed;
            color: #2c3e50;
            line-height: 1.6;
        }
        
        /* Header Styles */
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
            box-shadow: 0 8px 16px rgba(0,0,0,0.1);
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
        
        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), 
                        url('https://images.unsplash.com/photo-1490818387583-1baba5e638af?ixlib=rb-4.0.3&auto=format&fit=crop&w=1200&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            text-align: center;
            padding: 100px 20px;
        }
        
        .hero-content {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .hero h1 {
            font-size: 2.8rem;
            margin-bottom: 20px;
            font-weight: 700;
        }
        
        .hero p {
            font-size: 1.2rem;
            margin-bottom: 30px;
            opacity: 0.9;
        }
        
        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 30px;
            font-weight: 600;
            margin: 0 10px;
            transition: all 0.3s;
            border: 2px solid #4CAF50;
        }
        
        .btn:hover {
            background: transparent;
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        
        .btn-outline {
            background: transparent;
            border: 2px solid white;
        }
        
        .btn-outline:hover {
            background: white;
            color: #4CAF50;
        }
        
        /* Section Styles */
        .section {
            padding: 80px 20px;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 50px;
        }
        
        .section-title h2 {
            font-size: 2.2rem;
            color: #4CAF50;
            margin-bottom: 15px;
        }
        
        .section-title p {
            font-size: 1.1rem;
            color: #7f8c8d;
        }
        
        /* Feature Grid */
        .feature-grid, .food-grid, .testimonial-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
        }
        
        .feature-card, .food-card, .testimonial-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .feature-card:hover, .food-card:hover, .testimonial-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }
        
        .feature-image, .food-image {
            height: 200px;
            overflow: hidden;
        }
        
        .feature-image img, .food-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .feature-card:hover .feature-image img, 
        .food-card:hover .food-image img {
            transform: scale(1.1);
        }
        
        .feature-content, .food-content {
            padding: 20px;
        }
        
        .feature-content h3, .food-content h3 {
            font-size: 1.4rem;
            margin-bottom: 10px;
            color: #2c3e50;
        }
        
        .feature-content p, .food-content p {
            color: #7f8c8d;
            line-height: 1.6;
        }
        
        /* Testimonials */
        .testimonials {
            background: linear-gradient(135deg, rgba(76, 175, 80, 0.05) 0%, rgba(139, 195, 74, 0.05) 100%);
        }
        
        .testimonial-card {
            padding: 30px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            height: 100%;
        }
        
        .testimonial-text {
            font-style: italic;
            margin-bottom: 20px;
            color: #555;
            line-height: 1.6;
        }
        
        .testimonial-author {
            display: flex;
            align-items: center;
        }
        
        .author-image {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            overflow: hidden;
            margin-right: 15px;
        }
        
        .author-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .author-info h4 {
            color: #4CAF50;
            margin-bottom: 5px;
        }
        
        .author-info p {
            color: #7f8c8d;
            font-size: 0.9rem;
        }
        
        /* CTA Section */
        .cta {
            text-align: center;
            background: linear-gradient(135deg, #4CAF50 0%, #8BC34A 100%);
            color: white;
            border-radius: 15px;
            margin: 40px auto;
            padding: 60px 20px;
        }
        
        .cta .section-title h2 {
            color: white;
        }
        
        .cta .section-title p {
            color: rgba(255, 255, 255, 0.9);
        }
        
        .cta .btn {
            background: white;
            color: #4CAF50;
            margin-top: 20px;
        }
        
        .cta .btn:hover {
            background: transparent;
            color: white;
            border-color: white;
        }
        
        /* Footer */
        footer {
            background: #2c3e50;
            color: white;
            padding: 50px 20px 20px;
        }
        
        .footer-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .footer-column h3 {
            font-size: 1.3rem;
            margin-bottom: 20px;
            color: #8BC34A;
        }
        
        .footer-column p {
            margin-bottom: 20px;
            line-height: 1.6;
            opacity: 0.8;
        }
        
        .footer-links {
            list-style: none;
        }
        
        .footer-links li {
            margin-bottom: 10px;
        }
        
        .footer-links a {
            color: white;
            text-decoration: none;
            opacity: 0.8;
            transition: opacity 0.3s;
        }
        
        .footer-links a:hover {
            opacity: 1;
            color: #8BC34A;
        }
        
        .copyright {
            text-align: center;
            margin-top: 40px;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            opacity: 0.7;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }
            
            .hero h1 {
                font-size: 2.2rem;
            }
            
            .hero p {
                font-size: 1rem;
            }
            
            .btn {
                display: block;
                margin: 10px auto;
                width: 200px;
            }
            
            .section {
                padding: 60px 20px;
            }
        }    </style>
</head>

<body>
    <!-- Header -->
    <header>
        <nav>
            <div class="logo">NutriGuide</div>
            <ul class="nav-links">
                <li><a href="#">Home</a></li>
                <li><a href="view/frontend/mealplan.jsp">Meal Plan</a>
</li>
                <li><a href="view/frontend/result.jsp">Food Result</a></li>
                <li>
                    <a href="#">Food▼</a>
                    <div class="dropdown-content">
                        <a href="view/frontend/energyfood.jsp">Energy Foods</a>
                        <a href="view/frontend/bodybuilding.jsp">Body Building Foods</a>
                        <a href="view/frontend/protective.jsp">Protective Foods</a>
                    </div>
                </li>
                <li>
                    <a href="#">Account ▼</a>
                    <div class="dropdown-content">
                        <a href="view/frontend/userLogin.jsp">Login</a>
                        <a href="view/frontend/user.jsp">Register</a>
                    </div>
                </li>
            </ul>
        </nav>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>Healthy foods that are suitable for your health</h1>
            <p>NutriGuide provides nutrition advice tailored to your health condition and lifestyle for a balanced diet.</p>
            <div>
                <a href="#" class="btn">Free Trial</a>
                <a href="#" class="btn btn-outline">Learn More</a>
            </div>
        </div>
    </section><section class="section" id="features">
    <div class="section-title">
        <h2>Daily Meal Plans for Your Goals</h2>
        <p>Smart Eating, Made Simple</p>
    </div>
    <div class="feature-grid" style="display: flex; flex-wrap: wrap; gap: 20px;">
        <%
            mealPlanItemDAO mdao = new mealPlanItemDAO();
            DiseaseDAO ddao = new DiseaseDAO();
            EnergyFoodDAO edao = new EnergyFoodDAO();
            BodyBuildingFoodDAO bdao = new BodyBuildingFoodDAO();
            ProtectiveFoodDAO pdao = new ProtectiveFoodDAO();

            ArrayList<mealPlanItem> list = mdao.get();
            int count = 0;

            if (list != null && !list.isEmpty()) {
                for (mealPlanItem item : list) {
                    if (count >= 3) break;

                    Disease d = ddao.getDisease(String.valueOf(item.getDisease_id()));
                    EnergyFood e = edao.getEnergyFood(String.valueOf(item.getEnergyFood_id()));
                    BodyBuildingFood b = bdao.getBodyBuildingFood(String.valueOf(item.getBodyBuildingFood_id()));
                    ProtectiveFood p = pdao.getProtectiveFood(String.valueOf(item.getProtectiveFood_id()));
        %>
        <div class="feature-card" style="border: 1px solid #ddd; border-radius: 8px; width: 30%; box-shadow: 0 0 10px rgba(0,0,0,0.1);">
            <div class="feature-image">
                <img src=https://img.freepik.com/premium-photo/plate-with-paleo-diet-food-boiled-eggs-avocado-cucumber-nuts-cherry-strawberries-paleo-breakfast_2829-3702.jpg
                    alt="Meal Image" style="width: 100%; height: 200px; object-fit: cover;">
            </div>
            <div class="feature-content" style="padding: 15px;">
                <h4 style="color: #4e73df;"><%= d.getName() %> Meal Plan</h4>
                <p><strong>Energy Food:</strong> <%= e.getName() %></p>
                <p><strong>Body Building Food:</strong> <%= b.getName() %></p>
                <p><strong>Protective Food:</strong> <%= p.getName() %></p>
                <p><strong>Meal Time:</strong> <%= item.getMeal_time() %></p>
                <!-- <p><em><%= item.getNote() %></em></p> -->
            </div>
        </div>
        <%
                    count++;
                }
            }
        %>
    </div>
</section>

    <!-- Testimonials -->
<div class="container">
    <!-- Energy Foods -->
    <div class="card">
      <div>
        <div class="food-image">
          <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z" />
          </svg>
        </div>
        <h2>Energy Foods</h2>
        <p>Energy foods are nutrient-rich foods containing complex carbohydrates, protein, healthy fats, vitamins, and minerals that provide sustained energy and support various bodily functions, helping to combat fatigue.</p>
      </div>
      <button class="btn" onclick="location.href='view/frontend/energyfood.jsp'">See more</button>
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
        <p>To build muscle, one should consume foods rich in essential nutrients, proteins, and vitamins. For example –
          eggs, fish, and various types of beans.</p>
      </div>
      <button class="btn" onclick="location.href='view/frontend/bodybuilding.jsp'">See more</button>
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
      <button class="btn" onclick="location.href='view/frontend/protective.jsp'">See more</button>
    </div>
  </div>


    <!-- Footer -->
    <footer>
        <div class="footer-grid">
            <div class="footer-column">
                <h3>NutriGuide</h3>
                <p>The best nutrition advice for your health</p>
            </div>
            <div class="footer-column">
                <h3>Link</h3>
                <ul class="footer-links">
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="#features">Services</a></li>
                    <li><a href="#traditional">Traditional Food</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
            </div>
            <div class="footer-column">
                <h3>Contact us</h3>
                <ul class="footer-links">
                    <li><a href="tel:+959123456789">09123456789</a></li>
                    <li><a href="mailto:info@nutriguide.com">info@nutriguide.com</a></li>
                    <li>Monywa, Myanmar</li>
                </ul>
            </div>
        </div>
        <div class="copyright">
            <p>&copy; 2023 NutriGuide. All rights reserved.</p>
        </div>
    </footer>

    <script src="script.js"></script>
</body>

</html>  