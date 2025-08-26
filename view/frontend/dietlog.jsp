<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.*, dao.*" %>
<!--<%
    users user = (users) session.getAttribute("User");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>-->
<!DOCTYPE html>
<html lang="my">
<head>
    <meta charset="UTF-8">
    <title>Meal Plan</title>
    <style>
        body { font-family: 'Padauk', sans-serif; background:#f8f9fa; margin:0; padding:0; }
        .container { display:flex; flex-wrap:wrap; gap:15px; justify-content:center; margin-top:30px; }
        .card { display:none; background:white; border-radius:10px; padding:15px; width:250px; box-shadow:0 4px 10px rgba(0,0,0,0.1); }
        .card p { margin:5px 0; }
        .taken-btn, .skip-btn { margin:5px 5px 0 0; padding:6px 12px; cursor:pointer; border:none; border-radius:5px; font-weight:bold; }
        .taken-btn { background:#FF9800; color:white; }
        .skip-btn { background:#9E9E9E; color:white; }
        .taken { cursor:default; opacity:0.7; }
        #progressBar { width:0%; background:#2E8B57; color:white; text-align:center; padding:5px; border-radius:20px; transition: width 0.5s ease; }
        .section-title { text-align:center; font-size:2em; color:#2E8B57; margin-top:20px; }
    </style>
</head>
<body>

<h2 class="section-title">Meal Plan</h2>
<div style="width: 100%; background: #ddd; border-radius: 20px; margin: 20px 0;">
    <div id="progressBar" style="width:0%; background:#2E8B57; color:white; text-align:center; padding:5px; border-radius:20px;">0%</div>
</div>



<script>
fetch("logIntake", {
    method:"POST",
    headers:{"Content-Type":"application/x-www-form-urlencoded"},
    body:"mealItemId="+mealItemId+"&status="+status
})
.then(res=>res.json())
.then(data=>{
    if(data.status==="success"){
        let bar = document.getElementById("progressBar");
        bar.style.width = data.progress + "%";
        bar.textContent = data.progress + "%";
    }
});

</script>
</body>
</html>
