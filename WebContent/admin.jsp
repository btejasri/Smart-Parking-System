<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Panel | That's My Spot</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background:
                linear-gradient(rgba(5,10,25,0.95), rgba(5,10,25,0.95)),
                url("images/bg.jpg") center/cover no-repeat;
            color: white;
        }

        /* ===== HEADER ===== */
        header {
            padding: 20px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h1 {
            font-size: 22px;
            font-weight: 600;
        }

        header nav a {
            color: #cbd5e1;
            margin-left: 25px;
            text-decoration: none;
            font-size: 14px;
        }

        header nav a:hover {
            color: #22c55e;
        }

        .container {
            padding: 40px 60px;
        }

        h2 {
            margin-bottom: 6px;
        }

        .subtitle {
            color: #cbd5e1;
            font-size: 14px;
            margin-bottom: 30px;
        }

        /* ===== STATS ===== */
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px,1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-box {
            background: rgba(255,255,255,0.08);
            padding: 25px;
            border-radius: 16px;
            text-align: center;
            box-shadow: 0 15px 35px rgba(0,0,0,0.4);
        }

        .stat-box h3 {
            font-size: 30px;
            margin-bottom: 6px;
        }

        .stat-box span {
            font-size: 13px;
            color: #cbd5e1;
        }

        /* ===== SLOT GRID ===== */
        .slot-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(130px, 1fr));
            gap: 18px;
            margin-bottom: 40px;
        }

        .slot {
            padding: 22px;
            border-radius: 14px;
            text-align: center;
            font-weight: 600;
            box-shadow: 0 10px 25px rgba(0,0,0,0.35);
        }

        .available {
            background: linear-gradient(135deg,#22c55e,#16a34a);
        }

        .booked {
            background: linear-gradient(135deg,#ef4444,#b91c1c);
            opacity: 0.85;
        }

        .slot small {
            display: block;
            margin-top: 6px;
            font-weight: 400;
            opacity: 0.9;
        }

        /* ===== ADD SLOT ===== */
        .add-slot {
            max-width: 420px;
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(14px);
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 25px 60px rgba(0,0,0,0.45);
        }

        .add-slot input {
            width: 100%;
            padding: 14px;
            border-radius: 10px;
            border: none;
            margin-bottom: 15px;
            font-size: 14px;
        }

        .add-slot button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg,#22c55e,#16a34a);
            border: none;
            border-radius: 30px;
            color: white;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 12px 30px rgba(34,197,94,0.4);
        }

        .note {
            font-size: 12px;
            color: #9ca3af;
            margin-top: 12px;
            text-align: center;
        }
    </style>
</head>

<body>

<header>
    <h1>Admin Panel</h1>
    <nav>
        <a href="admin.jsp">Dashboard</a>
        <a href="reports.jsp">Reports</a>
        <a href="login.jsp">Logout</a>
    </nav>
</header>

<div class="container">

    <h2>📊 Parking Overview</h2>
    <div class="subtitle">Monitor slot usage and real-time availability</div>

    <!-- STATS -->
    <div class="stats">
        <div class="stat-box">
            <h3>12</h3>
            <span>Total Slots</span>
        </div>
        <div class="stat-box">
            <h3>7</h3>
            <span>Available</span>
        </div>
        <div class="stat-box">
            <h3>5</h3>
            <span>Booked</span>
        </div>
    </div>

    <!-- SLOT STATUS -->
    <h2>🅿 Slot Status</h2>
    <div class="slot-grid">
        <div class="slot available">A1<small>Free</small></div>
        <div class="slot booked">A2<small>Occupied</small></div>
        <div class="slot available">A3<small>Free</small></div>
        <div class="slot booked">B1<small>Occupied</small></div>
        <div class="slot available">B2<small>Free</small></div>
        <div class="slot booked">C1<small>Occupied</small></div>
        <div class="slot available">C2<small>Free</small></div>
    </div>

    <!-- ADD SLOT -->
    <h2>➕ Add New Slot</h2>
    <div class="add-slot">
        <input type="text" placeholder="Slot ID (e.g., D1)" required>
        <input type="text" placeholder="Location (Optional)">
        <button>Add Slot</button>
        <div class="note">
            Demo only • Database integration in next milestone
        </div>
    </div>

</div>

</body>
</html>
