<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Parking Timer & Payment | That's My Spot</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="stylesheet" href="css/style.css">

    <style>
        body {
            background: #0f172a;
            color: white;
        }

        .timer-container {
            max-width: 500px;
            margin: 80px auto;
            background: #020617;
            padding: 40px;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 25px 50px rgba(0,0,0,0.6);
        }

        .timer-container h2 {
            margin-bottom: 10px;
        }

        .slot-id {
            color: #22c55e;
            font-size: 18px;
            margin-bottom: 25px;
        }

        .timer {
            font-size: 48px;
            margin: 20px 0;
            font-weight: bold;
        }

        .cost {
            font-size: 28px;
            margin: 20px 0;
            color: #22c55e;
        }

        .btn {
            width: 100%;
            padding: 14px;
            margin-top: 15px;
            border-radius: 30px;
            border: none;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
        }

        .start {
            background: #22c55e;
            color: black;
        }

        .stop {
            background: #ef4444;
            color: white;
        }

        .pay {
            background: #3b82f6;
            color: white;
        }
    </style>
</head>

<body>

<header class="top-header">
    <h2>That's My Spot</h2>
    <nav>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="index.jsp">Home</a>
    </nav>
</header>

<div class="timer-container">
    <h2>Parking Timer</h2>
    <div class="slot-id">Slot: B2</div>

    <div class="timer" id="timer">00:00</div>
    <div class="cost">₹ <span id="cost">0</span></div>

    <button class="btn start" onclick="startTimer()">Start Parking</button>
    <button class="btn stop" onclick="stopTimer()">Stop Parking</button>
    <button class="btn pay" onclick="makePayment()">Pay & Exit</button>
</div>

<script>
    let seconds = 0;
    let interval = null;
    const ratePerMinute = 10;

    function startTimer() {
        if (interval !== null) return;

        interval = setInterval(() => {
            seconds++;
            const mins = Math.floor(seconds / 60);
            const secs = seconds % 60;

            document.getElementById("timer").innerText =
                `${String(mins).padStart(2,'0')}:${String(secs).padStart(2,'0')}`;

            document.getElementById("cost").innerText =
                Math.ceil(mins * ratePerMinute);
        }, 1000);
    }

    function stopTimer() {
        clearInterval(interval);
        interval = null;
        alert("Parking stopped. Please proceed to payment.");
    }

    function makePayment() {
        if (seconds === 0) {
            alert("Start parking first!");
            return;
        }
        alert("Payment successful! Thank you for using That's My Spot 🚗");
        window.location.href = "index.jsp";
    }
</script>

</body>
</html>
