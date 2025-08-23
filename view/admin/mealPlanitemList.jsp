
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page import="java.util.*, model.*,dao.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Preference List</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f8f9fc;
}

.sidebar {
	height: 100vh;
	background-color: #4e73df;
	color: white;
}

.sidebar a {
	color: white;
	text-decoration: none;
	display: block;
	padding: 10px;
}

.sidebar a:hover {
	background-color: #2e59d9;
}

.content {
	padding: 30px;
}

.card {
	border: none;
	box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, .15);
}

table th, table td {
	vertical-align: middle;
}
</style>
</head>
<body>
	<div class="container-fluid">
		<div class="row">
			<!-- Sidebar -->
			<nav class="col-md-2 d-none d-md-block sidebar py-4">
				<div class="text-center mb-4">
					<h5>SB ADMIN 2</h5>
				</div>
				<a href="#">📊 Users</a> <a href="#">📦 Diseases</a> <a href="#">🧩
					Preferences</a> <a href="#">🛠 Meal Plans</a> <a href="#">📚
					Recommendations</a>
				<hr style="border-top: 1px solid rgba(255, 255, 255, 0.3)">
				<a href="#">📄 Energy Foods</a> <a href="#">📈 Body Building
					Foods</a> <a href="#">📋 Protective Foods</a> <a href="#">📁 Meal
					Plan Items</a> <a href="#">👤 Intake Logs</a> <a href="#">📚
					Results</a>
			</nav>

			<!-- Main Content -->
			<main class="col-md-10 ms-sm-auto col-lg-10 content">
				<div class="d-flex justify-content-between align-items-center mb-4">
					<h2>Preference List</h2>
				</div>

				<div class="card p-4 mt-4">
					<div class="d-flex justify-content-between align-items-center mb-3">
						<h5 class="mb-0">All Meal Plan Items</h5>
						<a
							href="${pageContext.request.contextPath}/MealPlanItemController?action=list"
							class="btn btn-primary">Back</a>
					</div>


					<%
					DiseaseDAO ddao = new DiseaseDAO();

					EnergyFoodDAO edao = new EnergyFoodDAO();

					BodyBuildingFoodDAO bdao = new BodyBuildingFoodDAO();

					ProtectiveFoodDAO pdao = new ProtectiveFoodDAO();
					%>
					<!-- Table -->
					<div class="table-responsive">
						<table class="table table-bordered table-striped">
							<thead class="table-light">
								<tr>
									<th>No</th>
									<th>Disease Name</th>
									<th>Energy Food</th>
									<th>Body Building Food</th>
									<th>Protective Food</th>
									<th>Note</th>
									<th>Meal Time</th>
									<th>Action</th>

								</tr>
							</thead>
							<tbody>


								<%
								mealPlanItemDAO mdao = new mealPlanItemDAO();
								ArrayList<mealPlanItem> list = mdao.get();
								for (int i = 0; i < list.size(); i++) {
									mealPlanItem mealplanitem = list.get(i);
									Disease d = ddao.getDisease(mealplanitem.getDisease_id() + "");
									EnergyFood e = edao.getEnergyFood(mealplanitem.getEnergyFood_id() + "");
									BodyBuildingFood b = bdao.getBodyBuildingFood(mealplanitem.getBodyBuildingFood_id() + "");
									ProtectiveFood p = pdao.getProtectiveFood(mealplanitem.getProtectiveFood_id() + "");
								%>
								
								<tr>
									<td><%=i + 1%></td>
									<td><%=d.getName()%></td>
									<td><%=e.getName()%></td>
									<td><%=b.getName()%></td>
									<td><%=p.getName()%></td>
									<td><%=mealplanitem.getNote()%></td>
									<td><%=mealplanitem.getMeal_time()%></td>
									<td>
									<a href="<%=request.getContextPath()%>/MealPlanItemController?action=EDIT&id=<%=mealplanitem.getId() %>"	class="btn btn-sm btn-primary">Edit</a> <a
										href="<%=request.getContextPath()%>/MealPlanItemController?action=DELETE&id=<%=mealplanitem.getId() %>"
										class="btn btn-sm btn-danger"
										onclick="return confirm('Are you sure you want to delete this record?');">
											Delete </a>
									<%-- <a
										href="<%=request.getContextPath()%>/MealPlanItemController?action=EDIT&id=<%=mealplanitem.getId()%>
            &diseasename=<%=d.getName()%>&energy=<%=e.getName()%>
            &body=<%=b.getName()%>
            &protect=<%=p.getName()%>&note=<%=mealplanitem.getNote()%>
            &mealtime=<%=mealplanitem.getMeal_time()%>"
										class="btn btn-sm btn-primary">Edit</a> <a
										href="<%=request.getContextPath()%>/MealPlanItemController?action=DELETE&id=<%=mealplanitem.getId()%>"
										class="btn btn-sm btn-danger"
										onclick="return confirm('Are you sure you want to delete this record?');">
											Delete </a> --%></td>
								</tr>
								<%
								}
								%>

							</tbody>
						</table>
					</div>
				</div>
			</main>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
