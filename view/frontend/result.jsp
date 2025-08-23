<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="my">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Nutrition Advice</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Myanmar:wght@400;500;700&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        /* Your existing CSS here */
        @import url('https://fonts.googleapis.com/css2?family=Noto+Sans+Myanmar:wght@400;500;700&display=swap');

        :root {
            --primary-color: #4CAF50;
            --secondary-color: #81C784;
            --background-color: #F1F8E9;
            --card-background: #FFFFFF;
            --text-color: #333333;
            --heading-color: #2E7D32;
            --border-radius: 12px;
            --box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            background: linear-gradient(135deg, #E8F5E9 0%, #C8E6C9 100%);
            font-family: 'Noto Sans Myanmar', sans-serif;
            color: var(--text-color);
            line-height: 1.6;
            position: relative;
            overflow-x: hidden;
        }

        body::before,
        body::after {
            content: '';
            position: absolute;
            border-radius: 50%;
            opacity: 0.15;
            z-index: 0;
        }

        body::before {
            width: 400px;
            height: 400px;
            background: #A5D6A7;
            top: -100px;
            left: -100px;
        }

        body::after {
            width: 600px;
            height: 600px;
            background: #81C784;
            bottom: -200px;
            right: -150px;
        }

        .container {
            position: relative;
            z-index: 1;
            max-width: 900px;
            margin: 30px auto;
            padding: 20px;
        }
/* Header Styles */
.headerBg {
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
.headerBg{
	background-color:green;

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
        header1 {
            text-align: center;
            margin-bottom: 40px;
            padding: 30px 20px;
            background: rgba(255, 255, 255, 0.85);
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
        }

        .btn {
            display: inline-block;
            padding: 12px 25px;
            background-color: #4CAF50;
            color: #fff;
            font-weight: 600;
            text-decoration: none;
            border-radius: 8px;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .btn:hover {
            background-color: #45A049;
            transform: translateY(-2px);
        }

        header h1 {
            color: var(--heading-color);
            font-size: 2.5rem;
            margin-bottom: 10px;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
        }

        .subtitle {
            font-size: 1.2rem;
            color: #555;
        }

        .card {
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: var(--border-radius);
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: var(--box-shadow);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            backdrop-filter: blur(8px);
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
        }

        h2 {
            color: var(--heading-color);
            margin-bottom: 20px;
            border-left: 5px solid var(--primary-color);
            padding-left: 10px;
        }

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 20px;
            text-align: center;
        }

        .summary-item h3 {
            font-size: 1rem;
            color: #666;
            font-weight: 500;
            margin-bottom: 10px;
        }

        .summary-item .value {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary-color);
        }

        .summary-item .unit {
            font-size: 1rem;
            color: #777;
        }

        .chart-container {
            position: relative;
            max-width: 350px;
            margin: 0 auto;
        }

        .meal-plan {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
        }

        .meal-item {
            background-color: #F9F9F9;
            border-radius: 8px;
            padding: 20px;
            border-left: 4px solid var(--secondary-color);
        }

        .meal-item h4 {
            font-size: 1.2rem;
            color: var(--heading-color);
            margin-bottom: 15px;
        }

        .meal-item ul {
            list-style-type: none;
            padding-left: 0;
        }

        .meal-item ul li {
            margin-bottom: 8px;
            padding-left: 1.2em;
            position: relative;
        }

        .meal-item ul li::before {
            content: '✓';
            position: absolute;
            left: 0;
            color: var(--primary-color);
            font-weight: bold;
        }

        .recommendations {
            list-style: none;
            padding-left: 0;
        }

        .recommendations li {
            padding: 8px 0;
            border-bottom: 1px solid #eee;
            padding-left: 1.5em;
            position: relative;
        }

        .recommendations li::before {
            content: attr(data-emoji);
            position: absolute;
            left: 0;
            font-size: 1.2rem;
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

        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }

            header h1 {
                font-size: 2rem;
            }

            .summary-grid {
                grid-template-columns: 1fr 1fr;
            }

            .meal-plan {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>
<header class="headerBg">
		<nav>
			<div class="logo">NutriGuide</div>
			<ul class="nav-links">
				<li><a href="index.jsp">Home</a></li>
				<li><a href="m.jsp">MealPlanItem</a></li>
				<li><a href="result1.jsp">Food Result</a></li>
				<li><a href="#">Food▼</a>
					<div class="dropdown-content">
						<a href="#">Energy Foods</a> <a href="#">Body Building Foods</a> <a
							href="#">Protective Foods</a>
					</div></li>
				<li><a href="#">Account ▼</a>
					<div class="dropdown-content">
						<a href="login1.jsp">Login</a> <a href="login1.jsp">Register</a>
					</div></li>
			</ul>
		</nav>
	</header>

<div class="container">
    <header class="header1">
        <h1>Nutrition Advice for You</h1>
        <p class="subtitle">Results calculated based on your personal information</p>
    </header>

    <main>
        <section class="card summary-grid">
            <div class="summary-item">
                <h3>Daily Calories</h3>
                <p class="value" id="calorie-goal">0</p>
                <span class="unit">kcal</span>
            </div>
            <div class="summary-item">
                <h3>Protein</h3>
                <p class="value" id="protein-goal">0</p>
                <span class="unit">g</span>
            </div>
            <div class="summary-item">
                <h3>Carbohydrates</h3>
                <p class="value" id="carbs-goal">0</p>
                <span class="unit">g</span>
            </div>
            <div class="summary-item">
                <h3>Fat</h3>
                <p class="value" id="fat-goal">0</p>
                <span class="unit">g</span>
            </div>
        </section>

        <section class="card">
            <h2>Macronutrient Distribution</h2>
            <div class="chart-container">
                <canvas id="macroChart"></canvas>
            </div>
        </section>

        <section class="card">
            <h2>Sample Daily Meals</h2>
            <div class="meal-plan">
                <div class="meal-item" id="breakfast">
                    <h4>🍳 Breakfast</h4>
                    <ul id="breakfast-list"></ul>
                </div>
                <div class="meal-item" id="lunch">
                    <h4>🍜 Lunch</h4>
                    <ul id="lunch-list"></ul>
                </div>
                <div class="meal-item" id="dinner">
                    <h4>🍲 Dinner</h4>
                    <ul id="dinner-list"></ul>
                </div>
                <div class="meal-item" id="snacks">
                    <h4>🍏 Snack</h4>
                    <ul id="snacks-list"></ul>
                </div>
            </div>
        </section>

        <section class="card">
            <h2>General Health Tips</h2>
            <ul class="recommendations">
                <li>💧 Drink about 8–10 glasses of water a day</li>
                <li>🍎 Consume a variety of fruits and vegetables daily</li>
                <li>🏃 Engage in at least 150 minutes of physical activity per week</li>
                <li>😴 Get 7–8 hours of sleep each night</li>
                <li>🍚 Limit foods that are high in fat, sugar, and processed ingredients</li>
            </ul>
        </section>
    </main>

    <a href="index1.jsp" class="btn">Back</a>

   </div> 
   </body>
   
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

</html>
<script>
    document.addEventListener('DOMContentLoaded', function () {

        const userData = {
            calories: 2200,
            protein: 150,
            carbs: 250,
            fat: 65,
            macros_percentage: {
                protein: 27,
                carbs: 45,
                fat: 28
            },
            mealPlan: {
                breakfast: ["2 boiled eggs", "1 bowl of yogurt", "1 banana"],
                lunch: ["1 bowl of rice", "grilled chicken breast", "mixed vegetable salad"],
                dinner: ["Fish curry", "1 bowl of brown rice", "stir-fried green vegetables"],
                snacks: ["1 cup of yogurt", "a small handful of walnuts"]
            }
        };

        // Populate Summary
        document.getElementById('calorie-goal').innerText = userData.calories;
        document.getElementById('protein-goal').innerText = userData.protein;
        document.getElementById('carbs-goal').innerText = userData.carbs;
        document.getElementById('fat-goal').innerText = userData.fat;

        // Populate Meal Plan
        function populateList(elementId, items) {
            const list = document.getElementById(elementId);
            items.forEach(item => {
                const li = document.createElement('li');
                li.textContent = item;
                list.appendChild(li);
            });
        }

        populateList('breakfast-list', userData.mealPlan.breakfast);
        populateList('lunch-list', userData.mealPlan.lunch);
        populateList('dinner-list', userData.mealPlan.dinner);
        populateList('snacks-list', userData.mealPlan.snacks);

        // Chart.js Macronutrient Chart
        const ctx = document.getElementById('macroChart').getContext('2d');
        const macroChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ['Protein', 'Carbohydrates', 'Fat'],
                datasets: [{
                    label: 'Macronutrient Distribution',
                    data: [
                        userData.macros_percentage.protein,
                        userData.macros_percentage.carbs,
                        userData.macros_percentage.fat
                    ],
                    backgroundColor: [
                        'rgba(75, 192, 192, 0.8)',
                        'rgba(255, 159, 64, 0.8)',
                        'rgba(255, 205, 86, 0.8)'
                    ],
                    borderColor: [
                        'rgba(75, 192, 192, 1)',
                        'rgba(255, 159, 64, 1)',
                        'rgba(255, 205, 86, 1)'
                    ],
                    borderWidth: 1,
                    hoverOffset: 10
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: true,
                plugins: {
                    legend: { position: 'top' },
                    tooltip: {
                        callbacks: {
                            label: function (context) {
                                return `${context.label}: ${context.parsed}%`;
                            }
                        }
                    }
                },
                cutout: '60%'
            }
        });
    });
</script>