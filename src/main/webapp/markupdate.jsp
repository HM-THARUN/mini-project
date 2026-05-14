<!DOCTYPE html>
<html>
<head>
    <title>Update Marks</title>

    <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Round" rel="stylesheet">

    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;

            display: flex;
            justify-content: center;
            align-items: center;

            /* Consistent Dark Background */
            background: radial-gradient(circle at top left, #1e293b, #0f172a);

            font-family: 'Inter', system-ui, -apple-system, sans-serif;
        }

        .form-container {

            /* Glassmorphism */
            background: rgba(255, 255, 255, 0.03);

            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);

            padding: 35px 40px;

            border-radius: 28px;

            border: 1px solid rgba(255, 255, 255, 0.1);

            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);

            width: 340px;

            transition: transform 0.3s ease;
        }

        .form-container:hover {
            transform: translateY(-5px);
        }

        .form-container h2 {
            text-align: center;

            margin-top: 0;
            margin-bottom: 25px;

            color: #f8fafc;

            font-size: 24px;
            font-weight: 700;

            letter-spacing: -0.5px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;

            font-size: 12px;
            font-weight: 600;

            color: #94a3b8;

            margin-bottom: 5px;
            margin-left: 4px;

            text-transform: uppercase;

            letter-spacing: 0.5px;
        }

        input[type="text"],
        input[type="date"] {

            width: 100%;

            padding: 10px 14px;

            background: rgba(255, 255, 255, 0.05);

            border: 1px solid rgba(255, 255, 255, 0.1);

            border-radius: 12px;

            color: white;

            font-size: 15px;

            box-sizing: border-box;

            transition: all 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="date"]:focus {

            outline: none;

            background: rgba(255, 255, 255, 0.08);

            border-color: #f59e0b;

            box-shadow: 0 0 0 4px rgba(245, 158, 11, 0.15);
        }

        ::-webkit-calendar-picker-indicator {
            filter: invert(1);
            cursor: pointer;
        }

        input[type="submit"] {

            width: 100%;

            padding: 14px;

            margin-top: 10px;

            background: linear-gradient(45deg, #f59e0b, #d97706);

            border: none;

            border-radius: 14px;

            color: #1e293b;

            font-size: 16px;
            font-weight: 700;

            cursor: pointer;

            transition: all 0.3s ease;

            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.2);
        }

        input[type="submit"]:hover {

            transform: scale(1.02);

            box-shadow: 0 6px 20px rgba(245, 158, 11, 0.3);

            filter: brightness(1.1);
        }

        input[type="submit"]:active {
            transform: scale(0.98);
        }

        /* Back to Home Button */
        .home-btn{

            display:block;

            margin-top:20px;

            text-align:center;

            padding:14px;

            background: linear-gradient(45deg, #3b82f6, #2563eb);

            border-radius:14px;

            color:white;

            text-decoration:none;

            font-size:16px;
            font-weight:700;

            transition:0.3s;
        }

        .home-btn:hover{

            transform:scale(1.02);

            filter:brightness(1.1);
        }

    </style>
</head>

<body>

<div class="form-container">

    <h2>Update Student Marks</h2>

    <form action="UpdateMarkServlet" method="post">

        <div class="form-group">
            <label>ID</label>

            <input type="text"
                   name="id"
                   placeholder="Enter record ID"
                   required>
        </div>

        <div class="form-group">
            <label>Name</label>

            <input type="text"
                   name="name"
                   placeholder="Full name">
        </div>

        <div class="form-group">
            <label>Subject</label>

            <input type="text"
                   name="subject"
                   placeholder="Subject name">
        </div>

        <div class="form-group">
            <label>Marks</label>

            <input type="text"
                   name="marks"
                   placeholder="Updated marks">
        </div>

        <div class="form-group">
            <label>Date</label>

            <input type="date"
                   name="date">
        </div>

        <input type="submit" value="Update Record">

    </form>

    <!-- Back to Home Button -->
    <a href="index.jsp" class="home-btn">Back to Home</a>

</div>

</body>
</html>