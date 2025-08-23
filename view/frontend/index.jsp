<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NutriGuide – Food and Nutrition Advice</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
} /* Section Styles */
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

.feature-card:hover .feature-image img, .food-card:hover .food-image img
	{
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
} /* Testimonials */
.testimonials {
	background: linear-gradient(135deg, rgba(76, 175, 80, 0.05) 0%,
		rgba(139, 195, 74, 0.05) 100%);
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
} /* CTA Section */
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
} /* Footer */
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
} /* Responsive Design */
@media ( max-width : 768px) {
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
}
</style>
</head>

<body>
	<header>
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

	<!-- Hero Section -->
	<section class="hero">
		<div class="hero-content">
			<h1>Healthy foods that are suitable for your health</h1>
			<p>NutriGuide provides nutrition advice tailored to your health
				condition and lifestyle for a balanced diet.</p>
			<div>
				<a href="#" class="btn">Free Trial</a> <a href="#"
					class="btn btn-outline">Learn More</a>
			</div>
		</div>
	</section>

	<!-- Other sections like Services, Traditional Foods, Testimonials, CTA, Footer -->
	<!-- You can optionally make these reusable JSP includes -->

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
