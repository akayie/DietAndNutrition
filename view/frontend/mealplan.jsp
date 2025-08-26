<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.*, dao.*" %>

<!DOCTYPE html>
<html lang="my">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Meal Plan</title>
    <link href="https://fonts.googleapis.com/css2?family=Padauk&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Padauk', 'Myanmar Text', sans-serif;
            background: #f8f9fa;
            margin: 0;
            padding: 0;
        }
        .container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin: 40px auto;
            flex-wrap: wrap;
        }
        .card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            width: 300px;
            text-align: center;
            box-shadow: 0 8px 20px rgba(46,139,87,0.15);
            display: none;
        }
        .card h3 {
            color: #2E8B57;
            margin-bottom: 10px;
        }
        .card p {
            color: #666;
            margin-bottom: 10px;
        }
        .card a, .taken-btn {
            display: inline-block;
            padding: 10px 15px;
            margin: 5px;
            border-radius: 5px;
            text-decoration: none;
            color: white;
            font-weight: bold;
            cursor: pointer;
        }
        .card a {
            background-color: #2E8B57;
        }
        .card a:hover {
            background-color: #3CB371;
        }
        .taken-btn {
            background-color: #FF9800;
        }
        .taken-btn.taken {
            background-color: #9E9E9E;
            cursor: default;
            opacity: 0.7;
        }
        .back-btn {
            background-color: #2E8B57;
            color: white;
            border: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: bold;
            margin: 20px;
            cursor: pointer;
        }
        .back-btn:hover {
            background-color: #3CB371;
        }
        .section-title {
            text-align: center;
            font-size: 2em;
            color: #2E8B57;
            margin-top: 30px;
        }
    </style>
</head>
<body>

<%
    users user = (users) session.getAttribute("User");
Integer diseaseId = (Integer) session.getAttribute("diseaseId");
System.out.println("IDD"+session.getAttribute("diseaseId"));
    if (user == null || diseaseId == null) {
        out.println("Please login first.");
        return;
    }
%>
    <%
    // Meal Map
    Map<String, ArrayList<mealPlanItem>> mealMap = new HashMap<>();
    mealMap.put("breakfast", new ArrayList<>());
    mealMap.put("lunch", new ArrayList<>());
    mealMap.put("dinner", new ArrayList<>());

    mealPlanItemDAO mdao = new mealPlanItemDAO();
    ArrayList<mealPlanItem> list = mdao.getByDisease(diseaseId);

    for (mealPlanItem meal : list) {
        String time = meal.getMeal_time().toLowerCase();
        if (mealMap.containsKey(time)) {
            mealMap.get(time).add(meal);
        }
    }
%>


<h2 class="section-title">Meal Plan</h2>
<div class="container">
<%
    String[] meals = {"breakfast", "lunch", "dinner"};
    for (String mealType : meals) {
%>
<form action="${pageContext.request.contextPath}/DietController" method="post">
    <div class="<%= mealType %>-container">
    <%
        for (mealPlanItem meal : mealMap.get(mealType)) {
        	EnergyFoodDAO edao = new EnergyFoodDAO();
            BodyBuildingFoodDAO bdao = new BodyBuildingFoodDAO();
            ProtectiveFoodDAO pdao = new ProtectiveFoodDAO();
            EnergyFood e = edao.getEnergyFood(String.valueOf(meal.getEnergyFood_id()));
            BodyBuildingFood b = bdao.getBodyBuildingFood(String.valueOf(meal.getBodyBuildingFood_id()));
            ProtectiveFood p = pdao.getProtectiveFood(String.valueOf(meal.getProtectiveFood_id()));
            %>
            
        <div class="card" data-id="<%= meal.getId() %>">
            <h3><%= mealType.substring(0, 1).toUpperCase() + mealType.substring(1) %></h3>
            <p>Energy: <%= e.getName() %></p>
            <p>Body Building: <%= b.getName() %></p>
            <p>Protective: <%= p.getName() %></p>
            <div><button type="submit" name="status" value="eat" class="taken-btn">Taken</button>
            
                <button type="submit" name="status" value="skip" class="taken-btn">skip</button>
            </div>
          <!-- <a href="viewMeal.jsp?type=<%= mealType %>&id=<%= meal.getId() %>">View Details</a> -->
            
        </div>
    <%
        }
    %>
    </div>
    </form>
<%
    }
%>
</div>

<button class="back-btn" onclick="history.back()">Back</button>


</body>

<script>
document.addEventListener("DOMContentLoaded", function() {
    const mealTypes = ["breakfast", "lunch", "dinner"];

    mealTypes.forEach(type => {
        const container = document.querySelector("." + type + "-container");
        const cards = container.querySelectorAll(".card");
        let index = 0;
        if (cards.length > 0) cards[index].style.display = "block";

        cards.forEach((card, i) => {
            const btn = card.querySelector(".taken-btn");
            btn.addEventListener("click", () => {
                const mealItemId = card.dataset.id;

                fetch("logIntake", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "mealType=" + encodeURIComponent(type) + "&mealItemId=" + encodeURIComponent(mealItemId)
                })
                .then(res => res.text())
                .then(resText => {
                    if (resText === "success") {
                        console.log("Progress saved");
                    } else {
                        console.error("Failed to save progress");
                    }
                });

                btn.classList.add("taken");
                btn.disabled = true;
                btn.textContent = "Taken ✓";

                index++;
                if (index < cards.length) {
                    cards[index].style.display = "block";
                } else {
                    container.innerHTML = "<p style='text-align:center;color:#666;'>No more items for " + type + ".</p>";
                }

                card.style.display = "none";
            });
        });
    });
});
</script>
</html>