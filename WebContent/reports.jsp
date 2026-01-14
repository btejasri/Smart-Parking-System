<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Reports | That's My Spot</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background:
                linear-gradient(rgba(5,10,25,0.95), rgba(5,10,25,0.95)),
                url("images/bg.jpg") center/cover no-repeat;
            color: white;
        }

        header {
            padding: 20px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h1 { font-size: 22px; }

        header nav a {
            color: #cbd5e1;
            margin-left: 25px;
            text-decoration: none;
            font-size: 14px;
        }

        header nav a:hover { color: #22c55e; }

        .container { padding: 40px 60px; }

        .subtitle {
            color: #cbd5e1;
            font-size: 14px;
            margin-bottom: 30px;
        }

        /* FILTERS */
        .filters {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }

        .filters input, .filters select {
            padding: 12px;
            border-radius: 10px;
            border: none;
        }

        .filters button {
            padding: 12px 26px;
            border-radius: 25px;
            border: none;
            background: linear-gradient(135deg,#22c55e,#16a34a);
            color: white;
            font-weight: 600;
            cursor: pointer;
        }

        /* SLOT AVAILABILITY */
        .slots {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 40px;
        }

        .slot {
            width: 160px;
            padding: 20px;
            border-radius: 16px;
            text-align: center;
            font-size: 18px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.4);
        }

        .free {
            background: linear-gradient(135deg,#22c55e,#16a34a);
        }

        .occupied {
            background: linear-gradient(135deg,#ef4444,#b91c1c);
        }

        /* STATS */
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
        }

        .stat-box h3 {
            font-size: 30px;
            margin-bottom: 6px;
        }

        .stat-box span {
            font-size: 14px;
            color: #cbd5e1;
        }

        .graph-box {
            background: rgba(255,255,255,0.08);
            padding: 25px;
            border-radius: 18px;
            margin-bottom: 40px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: rgba(255,255,255,0.08);
            border-radius: 16px;
            overflow: hidden;
        }

        th, td {
            padding: 16px;
            text-align: center;
        }

        th {
            background: rgba(255,255,255,0.12);
            color: #22c55e;
        }

        tr:not(:last-child) td {
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .export {
            margin-top: 30px;
            text-align: right;
        }

        .export button {
            padding: 12px 26px;
            border-radius: 25px;
            border: none;
            background: linear-gradient(135deg,#3b82f6,#2563eb);
            color: white;
            font-weight: 600;
            cursor: pointer;
        }
    </style>
</head>

<body>

<header>
    <h1>📊 Reports</h1>
    <nav>
        <a href="admin.jsp">Dashboard</a>
        <a href="reports.jsp">Reports</a>
        <a href="login.jsp">Logout</a>
    </nav>
</header>

<div class="container">

    <h2>Monthly Usage Reports</h2>
    <div class="subtitle">Parking analytics & insights</div>

    <!-- FILTERS -->
    <div class="filters">
        <input type="date">
        <input type="date">
        <select>
            <option>All Slots</option>
            <option>A1</option>
            <option>A2</option>
            <option>B1</option>
            <option>B2</option>
            <option>C1</option>
        </select>
        <select>
            <option>User</option>
            <option>Admin</option>
        </select>
        <button>Apply Filter</button>
    </div>

    <!-- 🚗 SLOT AVAILABILITY -->
    <h3>🚗 Parking Slot Availability</h3>
    <div class="slots">
        <div class="slot free">A1<br>🚗 Free</div>
        <div class="slot free">A2<br>🚙 Free</div>
        <div class="slot occupied">A3<br>🚕 Occupied</div>
        <div class="slot free">B1<br>🚓 Free</div>
        <div class="slot occupied">B2<br>🚘 Occupied</div>
        <div class="slot free">C1<br>🚖 Free</div>
    </div>

    <!-- 📊 STATS -->
    <div class="stats">
        <div class="stat-box">
            <h3>42</h3>
            <span>🚗 Total Bookings</span>
        </div>
        <div class="stat-box">
            <h3>10AM – 1PM</h3>
            <span>⏰ Peak Hours</span>
        </div>
        <div class="stat-box">
            <h3>2.6 hrs</h3>
            <span>⌛ Avg Duration</span>
        </div>
        <div class="stat-box">
            <h3>₹ 5,460</h3>
            <span>💰 Revenue Generated</span>
        </div>
    </div>

    <!-- 📊 SLOT ANALYTICS -->
    <div class="graph-box">
        <h3>📊 Slot Analytics (Bookings per Slot)</h3>
        <canvas id="slotChart" height="120"></canvas>
    </div>

    <!-- EXISTING GRAPH -->
    <div class="graph-box">
        <h3>📈 User vs Admin Slot Bookings</h3>
        <canvas id="bookingChart" height="120"></canvas>
    </div>

    <!-- TABLE -->
    <table>
        <tr>
            <th>Slot ID</th>
            <th>User Type</th>
            <th>Date</th>
            <th>Start</th>
            <th>End</th>
            <th>Duration</th>
        </tr>
        <tr>
            <td>A1</td>
            <td>User</td>
            <td>14-01-2026</td>
            <td>10:00</td>
            <td>12:00</td>
            <td>2 hrs</td>
        </tr>
        <tr>
            <td>B1</td>
            <td>Admin</td>
            <td>15-01-2026</td>
            <td>11:00</td>
            <td>13:30</td>
            <td>2.5 hrs</td>
        </tr>
    </table>

    <div class="export">
        <button onclick="exportCSV()">⬇ Export CSV</button>
    </div>

</div>

<script>
function exportCSV() {
    alert("CSV exported successfully");
}

/* Slot analytics */
new Chart(document.getElementById('slotChart'), {
    type: 'bar',
    data: {
        labels: ['A1','A2','A3','B1','B2','C1'],
        datasets: [{
            label: 'Bookings',
            data: [12,9,15,8,11,6],
            backgroundColor: '#22c55e'
        }]
    },
    options: {
        scales: {
            y: { beginAtZero: true, ticks: { color: 'white' } },
            x: { ticks: { color: 'white' } }
        },
        plugins: {
            legend: { labels: { color: 'white' } }
        }
    }
});

/* Existing graph */
new Chart(document.getElementById('bookingChart'), {
    type: 'bar',
    data: {
        labels: ['A1','A2','B1','B2','C1'],
        datasets: [
            { label: 'User', data: [8,6,5,7,4], backgroundColor: '#22c55e' },
            { label: 'Admin', data: [3,4,2,1,2], backgroundColor: '#ef4444' }
        ]
    },
    options: {
        scales: {
            y: { beginAtZero: true, ticks: { color: 'white' } },
            x: { ticks: { color: 'white' } }
        },
        plugins: {
            legend: { labels: { color: 'white' } }
        }
    }
});
</script>

</body>
</html>
