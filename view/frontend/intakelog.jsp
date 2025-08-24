<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.*, dao.*" %>

<%
users currentUser = (users) session.getAttribute("currentUser");
if(currentUser == null) {
    response.sendRedirect("userLogin.jsp");
    return;
}
int userId = currentUser.getId();

intakeLogDAO logDAO = new intakeLogDAO();
mealPlanItemDAO mdao = new mealPlanItemDAO();

int totalBreakfast = mdao.getCountByType("breakfast", currentUser.getDisease_id());
int totalLunch = mdao.getCountByType("lunch", currentUser.getDisease_id());
int totalDinner = mdao.getCountByType("dinner", currentUser.getDisease_id());

int takenBreakfast = logDAO.getTakenMeals(userId, "breakfast").size();
int takenLunch = logDAO.getTakenMeals(userId, "lunch").size();
int takenDinner = logDAO.getTakenMeals(userId, "dinner").size();

int breakfastPercent = totalBreakfast > 0 ? (takenBreakfast * 100 / totalBreakfast) : 0;
int lunchPercent = totalLunch > 0 ? (takenLunch * 100 / totalLunch) : 0;
int dinnerPercent = totalDinner > 0 ? (takenDinner * 100 / totalDinner) : 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Day 1 Intake Progress</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        .progress-label {
            font-weight: bold;
            margin-bottom: 8px;
        }
        .progress-container {
            max-width: 600px;
            margin: 30px auto;
        }
    </style>
</head>
<body class="p-4">
    <h2 class="text-center">Day 1 Intake Progress</h2>

    <div class="progress-container">
        <div class="progress-label">🍳 Breakfast: <%=breakfastPercent%>%</div>
        <div class="progress">
            <div class="progress-bar bg-info" role="progressbar" style="width: <%=breakfastPercent%>%;">
                <%=breakfastPercent%>%
            </div>
        </div>

        <div class="progress-label mt-4">🍛 Lunch: <%=lunchPercent%>%</div>
        <div class="progress">
            <div class="progress-bar bg-warning" role="progressbar" style="width: <%=lunchPercent%>%;">
                <%=lunchPercent%>%
            </div>
        </div>

        <div class="progress-label mt-4">🍲 Dinner: <%=dinnerPercent%>%</div>
        <div class="progress">
            <div class="progress-bar bg-success" role="progressbar" style="width: <%=dinnerPercent%>%;">
                <%=dinnerPercent%>%
            </div>
        </div>
    </div>

</body>
</html>
