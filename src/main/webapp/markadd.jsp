<!DOCTYPE html>
<html>
<head>
    <title>Add Marks</title>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Round" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: radial-gradient(circle at top left, #1e293b, #0f172a);
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
        }
        .form-container {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            padding: 40px;
            border-radius: 28px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            width: 380px;
        }
        .form-container h2 {
            text-align: center;
            margin-top: 0;
            margin-bottom: 25px;
            color: #f8fafc;
            font-size: 24px;
            font-weight: 700;
        }
        
        /* Next ID Display Box */
        .next-id-box {
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            border-radius: 16px;
            padding: 15px 20px;
            margin-bottom: 30px;
            text-align: center;
            box-shadow: 0 10px 20px -5px rgba(59, 130, 246, 0.3);
        }
        .next-id-label {
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-weight: 600;
            color: rgba(255, 255, 255, 0.8);
            display: block;
            margin-bottom: 5px;
        }
        .next-id-value {
            font-size: 32px;
            font-weight: 800;
            color: white;
            display: block;
            line-height: 1;
            font-family: 'Courier New', monospace;
        }
        .next-id-info {
            font-size: 11px;
            color: rgba(255, 255, 255, 0.7);
            display: block;
            margin-top: 5px;
        }
        
        label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #94a3b8;
            margin-bottom: 6px;
            margin-left: 4px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        input[type="text"],
        input[type="number"],
        input[type="date"],
        select {
            width: 100%;
            padding: 12px 16px;
            margin-bottom: 20px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            color: white;
            font-size: 15px;
            box-sizing: border-box;
            transition: all 0.3s ease;
            appearance: none;
            cursor: pointer;
        }
        input:focus,
        select:focus {
            outline: none;
            border-color: #3b82f6;
            box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.15);
        }
        option {
            background: #0f172a;
            color: white;
        }
        ::-webkit-calendar-picker-indicator {
            filter: invert(1);
            cursor: pointer;
        }
        input[type="submit"] {
            width: 100%;
            padding: 14px;
            margin-top: 10px;
            background: linear-gradient(45deg, #10b981, #059669);
            border: none;
            border-radius: 14px;
            color: white;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }
        input[type="submit"]:hover {
            transform: scale(1.02);
            background: linear-gradient(45deg, #059669, #047857);
        }
        .success-msg {
            color: #22c55e;
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            font-weight: 600;
            padding: 10px;
            background: rgba(34, 197, 94, 0.1);
            border-radius: 10px;
            border-left: 3px solid #22c55e;
        }
        .error-msg {
            color: #ef4444;
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            font-weight: 600;
            padding: 10px;
            background: rgba(239, 68, 68, 0.1);
            border-radius: 10px;
            border-left: 3px solid #ef4444;
        }
        .display-btn {
            display: block;
            text-align: center;
            margin-top: 15px;
            padding: 12px;
            background: linear-gradient(45deg, #8b5cf6, #7c3aed);
            border-radius: 14px;
            color: white;
            text-decoration: none;
            font-size: 16px;
            font-weight: 700;
            transition: 0.3s;
        }
        .display-btn:hover {
            transform: scale(1.02);
            filter: brightness(1.1);
        }
        .home-btn {
            display: block;
            text-align: center;
            margin-top: 20px;
            padding: 12px;
            background: linear-gradient(45deg, #3b82f6, #2563eb);
            border-radius: 14px;
            color: white;
            text-decoration: none;
            font-size: 16px;
            font-weight: 700;
            transition: 0.3s;
        }
        .home-btn:hover {
            transform: scale(1.02);
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Add Student Marks</h2>
    
    <!-- Next Auto-increment ID Display -->
    <div class="next-id-box">
        <span class="next-id-label">Next Student ID</span>
        <span class="next-id-value">
            <%= request.getAttribute("nextId") != null ? request.getAttribute("nextId") : "Auto" %>
        </span>
        <span class="next-id-info">Auto-incremented after each record</span>
    </div>
    
    <form action="addMark" method="post">
        
        <label>Student Name *</label>
        <input type="text"
               name="name"
               placeholder="Enter student name"
               required>

        <label>Subject *</label>
        <select name="subject" required>
            <option value="">Select Subject</option>
            <option value="Java">Java</option>
            <option value="Python">Python</option>
            <option value="DBMS">DBMS</option>
            <option value="ADA">ADA</option>
            <option value="MC">MC</option>
            <option value="OS">OS</option>
        </select>

        <label>Marks (0-100) *</label>
        <input type="number"
               name="marks"
               min="0"
               max="100"
               placeholder="Enter score"
               required>

        <label>Exam Date *</label>
        <input type="date"
               name="date"
               required>

        <input type="submit" value=" Add Record">
    </form>

    <%
        String msg = (String)request.getAttribute("msg");
        String error = (String)request.getAttribute("error");
        
        if(msg != null){
    %>
        <p class="success-msg">
            <%= msg %>
        </p>
        <a href="DisplayMarkServlet" class="display-btn">
            View All Records
        </a>
    <%
        }
        
        if(error != null){
    %>
        <p class="error-msg">
            <%= error %>
        </p>
    <%
        }
    %>

    <a href="index.jsp" class="home-btn">
         Back to Home
    </a>
</div>

</body>
</html>