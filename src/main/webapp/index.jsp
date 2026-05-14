<!DOCTYPE html>
<html>
<head>
<title>Mark Management System</title>
<link href="https://fonts.googleapis.com/icon?family=Material+Icons+Round" rel="stylesheet">
<style>
    body {
        margin: 0;
        height: 100vh;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        background: radial-gradient(circle at top left, #1e293b, #0f172a);
        font-family: 'Inter', system-ui, sans-serif;
    }
    h2 {
        color: #f8fafc;
        font-size: 2.5rem;
        margin-bottom: 30px;
        letter-spacing: -1px;
    }
    .container {
        background: rgba(255, 255, 255, 0.03);
        backdrop-filter: blur(20px);
        padding: 40px;
        border-radius: 30px;
        border: 1px solid rgba(255, 255, 255, 0.1);
        box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        width: 320px;
    }
    a {
        display: flex;
        align-items: center;
        margin-bottom: 15px;
        padding: 16px 24px;
        text-decoration: none;
        color: #fff;
        border-radius: 18px;
        font-weight: 600;
        transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        background: rgba(255, 255, 255, 0.05);
    }
    a:hover {
        transform: translateX(10px) scale(1.02);
        background: rgba(255, 255, 255, 0.15);
    }
    .add { border-left: 5px solid #10b981; }
    .update { border-left: 5px solid #f59e0b; }
    .delete { border-left: 5px solid #ef4444; }
    .display { border-left: 5px solid #3b82f6; }
    .report { border-left: 5px solid #8b5cf6; }
    
    .material-icons-round {
        margin-right: 15px;
        font-size: 22px;
        opacity: 0.9;
    }
</style>
</head>
<body>

<h2>Mark Management System</h2>

<div class="container">
    <a href="markadd.jsp" class="add">
        <span class="material-icons-round">add_chart</span> Add
    </a>
    <a href="markupdate.jsp" class="update">
        <span class="material-icons-round">auto_fix_high</span> Update
    </a>
    <a href="markdelete.jsp" class="delete">
        <span class="material-icons-round">backspace</span> Delete
    </a>
    <a href="DisplayMarksServlet" class="display">
        <span class="material-icons-round">analytics</span> Display
    </a>
    <a href="ReportServlet" class="report">
        <span class="material-icons-round">auto_graph</span> Reports
    </a>
</div>

</body>
</html>