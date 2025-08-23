<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.*, model.*,dao.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Create Meal Plan Item</title>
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
	padding: 10px;
	display: block;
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
</style>
</head>
<body>
	<div class="container-fluid">
		<div class="row">
			<!-- Sidebar -->
			<nav class="col-md-2 d-none d-md-block sidebar py-4">
				<div class="text-center mb-4">
					<h5>ADMIN</h5>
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
				<div class="card p-4 mt-4">
					<div class="d-flex justify-content-between mb-3">
						<h5>Create New Meal Plan</h5>
						<a
							href="${pageContext.request.contextPath}/MealPlanItemController?action=list"
							class="btn btn-primary">Back</a>
					</div>

					<form action="${pageContext.request.contextPath}/MealPlanItemController?action=save" method="GET">
						<input type="hidden" name="action" value="save"> <input
							type="hidden" name="id" value="${mealItems.mpId}">



						<!-- Disease <option value="">Select Disease</option>-->
						<div class="mb-3">
							<%
							DiseaseDAO dao = new DiseaseDAO();
							ArrayList<Disease> diseaseList = dao.get();
							%>
							<label for="diseaseid" class="form-label">Disease</label> <select
								name="diseaseid" required class="form-select">
							<option value="${mealItems.dId }">${mealItems.diseaseName }</option>
								<%
								for (Disease dis : diseaseList) {
								%>
								<option value="<%=dis.getId()%>"><%=dis.getName()%></option>
								<%
								}
								%>
							</select>
						</div>

						<!-- Energy Food -->
						<div class="mb-3">
							<%
							EnergyFoodDAO edao = new EnergyFoodDAO();
							ArrayList<EnergyFood> energyFoodList = edao.get();
							%>
							<label for="energyFood_id" class="form-label">Energy Food</label>
							<select id="energyFood_id" name="energyFood_id" required
								class="form-select">
								<option value="${mealItems.eId }">${mealItems.energyFoodName }</option>
								<%
								for (EnergyFood ene : energyFoodList) {
								%>
								<option value="<%=ene.getId()%>"><%=ene.getName()%></option>
								<%
								}
								%>
							</select>
						</div>

						<!-- Body Building Food -->
						<div class="mb-3">
							<%
							BodyBuildingFoodDAO bdao = new BodyBuildingFoodDAO();
							ArrayList<BodyBuildingFood> bodyBuildingFoodList = bdao.get();
							%>
							<label for="bodyBuildingFood_id" class="form-label">Body
								Building Food</label> <select id="bodyBuildingFood_id"
								name="bodyBuildingFood_id" required class="form-select">
								<option value="${mealItems.bId }">${mealItems.bodyFoodName }</option>
								<%
								for (BodyBuildingFood b : bodyBuildingFoodList) {
								%>
								<option value="<%=b.getId()%>"><%=b.getName()%></option>
								<%
								}
								%>
							</select>
						</div>

						<!-- Protective Food -->
						<div class="mb-3">
							<%
							ProtectiveFoodDAO pdao = new ProtectiveFoodDAO();
							ArrayList<ProtectiveFood> protectiveFoodList = pdao.get();
							%>
							<label for="protectiveFood_id" class="form-label">Protective
								Food</label> <select id="protectiveFood_id" name="protectiveFood_id"
								required class="form-select">
								<option value="${mealItems.pId }">${mealItems.protectiveFoodName }</option>
								<%
								for (ProtectiveFood p : protectiveFoodList) {
								%>
								<option value="<%=p.getId()%>"><%=p.getName()%></option>
								<%
								}
								%>
							</select>
						</div>
						<!-- Meal Time and Note -->
						<div class="row g-3 mt-2">
							<!-- Meal Time -->
							<div class="col-md-4">
								<label for="meal_time" class="form-label">Meal Time</label> <select
									id="meal_time" name="meal_time" class="form-select">
									<option value="${mealItems.mealTime }">${mealItems.mealTime }</option>
									<option value="breakfast">Breakfast</option>
									<option value="lunch">Lunch</option>
									<option value="dinner">Dinner</option>
								</select>
							</div>

							<!-- Note -->
							<div class="col-md-8">
								<label for="note" class="form-label">Note</label>
								<textarea id="note" name="note" class="form-control" rows="2"
									placeholder="Optional note...">${mealItems.note }</textarea>
							</div>
						</div>


						<!-- Submit -->
						<div class="mt-4">
							<button type="submit" class="btn btn-primary">Save</button>
						</div>
					</form>

				</div>
			</main>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
