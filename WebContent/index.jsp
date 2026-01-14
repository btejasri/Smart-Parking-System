<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>That's My Spot | Smart Parking</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background:
                linear-gradient(rgba(5,10,25,0.9), rgba(5,10,25,0.9)),
                url("images/bg.jpg") center/cover no-repeat;
            color: white;
        }

        /* HEADER */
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

        /* HERO */
        .hero {
            text-align: center;
            padding: 120px 20px 100px;
        }

        .hero h2 {
            font-size: 46px;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .hero p {
            font-size: 16px;
            color: #cbd5e1;
            max-width: 600px;
            margin: 0 auto 35px;
        }

        .hero a {
            display: inline-block;
            padding: 14px 40px;
            background: linear-gradient(135deg,#22c55e,#16a34a);
            color: white;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 600;
            box-shadow: 0 12px 30px rgba(34,197,94,0.4);
        }

        /* STATS */
        .stats {
            background: #f8fafc;
            color: #0f172a;
            padding: 80px 50px;
            text-align: center;
        }

        .stats h3 {
            font-size: 28px;
            margin-bottom: 40px;
        }

        .stat-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px,1fr));
            gap: 25px;
            max-width: 900px;
            margin: auto;
        }

        .stat-box {
            background: white;
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .stat-box h4 {
            font-size: 36px;
            margin-bottom: 6px;
        }

        .stat-box .emoji {
            font-size: 28px;
            margin-bottom: 8px;
        }

        .stat-box span {
            color: #64748b;
            font-size: 14px;
        }

        /* LOCATIONS */
        .locations {
            padding: 80px 50px;
        }

        .locations h3 {
            font-size: 28px;
            margin-bottom: 30px;
        }

        .location-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px,1fr));
            gap: 25px;
        }

        .location {
            background: rgba(255,255,255,0.08);
            border-radius: 18px;
            overflow: hidden;
            backdrop-filter: blur(12px);
        }

        .location img {
            width: 100%;
            height: 150px;
            object-fit: cover;
        }

        .location-content {
            padding: 18px;
        }

        .location-content h4 {
            margin-bottom: 6px;
        }

        .location-content span {
            font-size: 13px;
            color: #cbd5e1;
        }

        footer {
            text-align: center;
            padding: 25px;
            font-size: 13px;
            color: #9ca3af;
        }
    </style>
</head>

<body>

<header>
    <h1>That's My Spot</h1>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="login.jsp">Login</a>
    </nav>
</header>

<section class="hero">
    <h2>Smart Parking Spot Finder</h2>
    <p>Find, book, and manage parking slots in real time with a modern intelligent parking system.</p>
    <a href="login.jsp">Get Started</a>
</section>

<section class="stats">
    <h3>Why Choose That's My Spot?</h3>
    <div class="stat-grid">
        <div class="stat-box">
            <div class="emoji">🅿️</div>
            <h4>50</h4>
            <span>Total Slots</span>
        </div>
        <div class="stat-box">
            <div class="emoji">✅</div>
            <h4>32</h4>
            <span>Available</span>
        </div>
        <div class="stat-box">
            <div class="emoji">🚗</div>
            <h4>18</h4>
            <span>Booked</span>
        </div>
    </div>
</section>

<section class="locations">
    <h3>Popular Parking Locations</h3>
    <div class="location-grid">

        <div class="location">
            <img src="images/lot1.jpg" alt="Majestic Parking">
            <div class="location-content">
                <h4>Majestic</h4>
                <span>Near Bus & Metro Station</span>
            </div>
        </div>

        <div class="location">
            <img src="images/lot2.jpg" alt="Yeshwanthpur Parking">
            <div class="location-content">
                <h4>Yeshwanthpur</h4>
                <span>Railway & Mall Area</span>
            </div>
        </div>

        <div class="location">
            <img src="images/lot3.jpg" alt="Electronic City Parking">
            <div class="location-content">
                <h4>Electronic City</h4>
                <span>IT Park Zone</span>
            </div>
        </div>

        <div class="location">
            <img src="images/lot4.jpg" alt="Whitefield Parking">
            <div class="location-content">
                <h4>Whitefield</h4>
                <span>Tech Hub</span>
            </div>
        </div>

    </div>
</section>

<footer>
    © 2026 That's My Spot | Smart Parking System
</footer>

</body>
</html>
