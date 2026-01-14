<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login | That's My Spot</title>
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
            min-height: 100vh;
            background:
                linear-gradient(rgba(5,10,25,0.85), rgba(5,10,25,0.85)),
                url("images/bg.jpg") center/cover no-repeat;
            display: flex;
            flex-direction: column;
        }

        /* ===== HEADER ===== */
        header {
            padding: 20px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: #fff;
        }

        header h1 {
            font-size: 22px;
            font-weight: 600;
            letter-spacing: 0.5px;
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

        /* ===== LOGIN CARD ===== */
        .login-wrapper {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-card {
            width: 420px;
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(14px);
            border-radius: 18px;
            padding: 40px;
            box-shadow: 0 25px 60px rgba(0,0,0,0.45);
            color: white;
        }

        .login-card h2 {
            font-size: 28px;
            margin-bottom: 8px;
            text-align: center;
        }

        .login-card p {
            text-align: center;
            color: #cbd5e1;
            margin-bottom: 30px;
            font-size: 14px;
        }

        .login-card input,
        .login-card select {
            width: 100%;
            padding: 14px;
            border-radius: 10px;
            border: none;
            outline: none;
            margin-bottom: 15px;
            background: rgba(255,255,255,0.95);
            font-size: 14px;
        }

        .login-card input:focus,
        .login-card select:focus {
            box-shadow: 0 0 0 2px rgba(34,197,94,0.4);
        }

        .login-card button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #22c55e, #16a34a);
            border: none;
            border-radius: 30px;
            color: white;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 10px;
            box-shadow: 0 12px 30px rgba(34,197,94,0.4);
            transition: transform 0.2s ease;
        }

        .login-card button:hover {
            transform: scale(1.03);
        }

        .note {
            margin-top: 15px;
            font-size: 12px;
            text-align: center;
            color: #9ca3af;
        }
    </style>
</head>

<body>

<header>
    <h1>That's My Spot</h1>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="login.jsp">Login</a>
    </nav>
</header>

<div class="login-wrapper">
    <div class="login-card">
        <h2>Welcome Back</h2>
        <p>Login to manage your parking space</p>

        <form onsubmit="handleLogin(); return false;">

            <!-- 🔥 UPGRADED: Email instead of Vehicle Number -->
            <input type="email" placeholder="Email Address" required>

            <input type="password" placeholder="Password" required>

            <select required>
                <option value="">Select Role</option>
                <option>User</option>
                <option>Admin</option>
            </select>

            <button type="submit">Login</button>
        </form>

        <div class="note">
            Demo login • Backend integration in next milestone
        </div>
    </div>
</div>

<script>
function handleLogin() {
    window.location.href = "dashboard.jsp";
}
</script>

</body>
</html>
