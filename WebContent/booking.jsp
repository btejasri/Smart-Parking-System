<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Book Slot</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<header>
    <h1>🚘 Book Parking Slot</h1>
    <nav>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="login.jsp">Logout</a>
    </nav>
</header>

<section class="hero">
    <h2>Select Your Slot</h2>

    <div class="cards">
        <div class="card">
            <h3>Slot A1</h3>
            <p style="color:green;">Available</p>
        </div>
        <div class="card">
            <h3>Slot A2</h3>
            <p style="color:red;">Booked</p>
        </div>
        <div class="card">
            <h3>Slot B1</h3>
            <p style="color:green;">Available</p>
        </div>
    </div>
</section>

<section class="hero">
    <h2>Booking Details</h2>

    <div class="login-box">
        <form>
            <input type="text" placeholder="Vehicle Number" required>
            <input type="time" required>
            <input type="time" required>

            <button type="submit">Confirm Booking</button>
        </form>
    </div>
</section>

<footer>
    <p>Parking Timer starts after booking</p>
</footer>

</body>
</html>
