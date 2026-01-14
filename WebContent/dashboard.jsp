<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<title>User Dashboard | That's My Spot</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
/* (UNCHANGED STYLES – SAME AS YOUR CODE) */
body{
margin:0;
font-family:'Poppins',sans-serif;
background:linear-gradient(rgba(5,10,25,.92),rgba(5,10,25,.92)),url("images/bg.jpg") center/cover no-repeat;
color:white;
}
header{padding:20px 50px;display:flex;justify-content:space-between;align-items:center;}
header h1{font-size:22px}
header a{color:#cbd5e1;margin-left:25px;text-decoration:none;font-size:14px;}
header a:hover{color:#22c55e}
.container{padding:40px 60px}
.section{margin-bottom:60px}
.subtitle{color:#cbd5e1;font-size:14px;margin-bottom:25px;}
.slot-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(140px,1fr));gap:18px;}
.slot{padding:22px;border-radius:16px;text-align:center;font-weight:600;font-size:18px;box-shadow:0 12px 28px rgba(0,0,0,.45);transition:.3s;}
.available{background:linear-gradient(135deg,#22c55e,#16a34a);}
.booked{background:linear-gradient(135deg,#ef4444,#b91c1c);}
.report-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:22px;}
.report-box{background:rgba(255,255,255,.08);padding:28px;border-radius:18px;text-align:center;}
.graph-box{background:rgba(255,255,255,.08);padding:25px;border-radius:18px;margin-top:40px;}
</style>
</head>

<body>

<header>
<h1>That's My Spot</h1>
<nav>
<a href="index.jsp">Home</a>
<a href="login.jsp">Logout</a>
</nav>
</header>

<div class="container">

<!-- DASHBOARD STATS (CONNECTED TO SERVLET) -->
<div class="section">
<h2>📊 Monthly Usage Overview</h2>
<div class="subtitle">Parking analytics & insights</div>

<div class="report-grid">

<!-- 🔴 CHANGED -->
<div class="report-box">
<h3>${totalBookings}</h3>
<span>🚗 Total Bookings</span>
</div>

<!-- Static (Allowed) -->
<div class="report-box">
<h3>10AM – 1PM</h3>
<span>⏰ Peak Hours</span>
</div>

<!-- Static -->
<div class="report-box">
<h3>2.6 hrs</h3>
<span>⌛ Avg Duration</span>
</div>

<!-- 🔴 CHANGED (simple derived value demo) -->
<div class="report-box">
<h3>₹ ${totalBookings * 130}</h3>
<span>💰 Revenue Generated</span>
</div>

</div>

<!-- SLOT ANALYTICS GRAPH -->
<div class="graph-box">
<h3>📊 Slot Analytics</h3>
<canvas id="slotChart" height="120"></canvas>
</div>

</div>

<script>
/* CHART (Demo values allowed for milestone) */
new Chart(document.getElementById("slotChart"),{
type:"bar",
data:{
labels:["Available","Occupied"],
datasets:[{
label:"Slots",
data:[${availableSlots}, ${occupiedSlots}],
backgroundColor:["#22c55e","#ef4444"]
}]
},
options:{
scales:{y:{beginAtZero:true}}
}
});
</script>

</body>
</html>
