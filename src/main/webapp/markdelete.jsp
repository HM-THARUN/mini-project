<!DOCTYPE html>
<html>
<head>
    <title>Delete Marks</title>

    <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Round" rel="stylesheet">

    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;

            /* Consistent Dark Radial Background */
            background: radial-gradient(circle at top left, #1e293b, #0f172a);
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
        }

        .form-container {

            /* Consistent Glassmorphism */
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);

            padding: 40px;
            border-radius: 28px;

            border: 1px solid rgba(255, 255, 255, 0.1);

            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);

            width: 320px;
            text-align: center;

            transition: transform 0.3s ease;
        }

        .form-container:hover {
            transform: translateY(-5px);
        }

        .form-container h2 {
            margin-top: 0;
            margin-bottom: 25px;
            color: #f8fafc;
            font-size: 24px;
            font-weight: 700;
            letter-spacing: -0.5px;
        }

        .input-group {
            text-align: left;
            margin-bottom: 25px;
        }

        label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #94a3b8;
            margin-bottom: 8px;
            margin-left: 4px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        input[name="id"] {
            width: 100%;
            padding: 12px 16px;

            background: rgba(255, 255, 255, 0.05);

            border: 1px solid rgba(255, 255, 255, 0.1);

            border-radius: 12px;

            color: white;
            font-size: 16px;

            box-sizing: border-box;

            transition: all 0.3s ease;

            text-align: center;
        }

        input[name="id"]:focus {
            outline: none;

            background: rgba(255, 255, 255, 0.08);

            border-color: #ef4444;

            box-shadow: 0 0 0 4px rgba(239, 68, 68, 0.15);
        }

        input[type="submit"] {
            width: 100%;
            padding: 14px;

            background: linear-gradient(45deg, #ef4444, #b91c1c);

            border: none;
            border-radius: 14px;

            color: white;

            font-size: 16px;
            font-weight: 700;

            cursor: pointer;

            transition: all 0.3s ease;

            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.2);
        }

        input[type="submit"]:hover {
            transform: scale(1.02);

            box-shadow: 0 6px 20px rgba(239, 68, 68, 0.3);

            filter: brightness(1.1);
        }

        input[type="submit"]:active {
            transform: scale(0.98);
        }

        /* Back to Home Button */
        .home-btn{
            display:block;
            margin-top:20px;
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

    <h2>Delete Record</h2>

    <form action="DeleteMarkServlet" method="post">

        <div class="input-group">
            <label>Student ID</label>

            <input name="id"
                   placeholder="Enter ID"
                   required>
        </div>

        <input type="submit" value="Delete">

    </form>

    <!-- Back to Home Button -->
    <a href="index.jsp" class="home-btn">Back to Home</a>

</div>

</body>
</html>