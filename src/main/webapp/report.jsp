<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Generate Reports</title>

<link href="https://fonts.googleapis.com/icon?family=Material+Icons+Round" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{

    min-height:100vh;

    display:flex;
    justify-content:center;
    align-items:center;

    background:linear-gradient(135deg,#0f172a,#1e293b);

    padding:20px;
}

.container{

    width:420px;

    background:rgba(255,255,255,0.05);

    border:1px solid rgba(255,255,255,0.1);

    border-radius:25px;

    padding:35px;

    backdrop-filter:blur(12px);

    box-shadow:0 8px 32px rgba(0,0,0,0.3);
}

h1{

    text-align:center;

    color:white;

    margin-bottom:30px;

    font-size:32px;
}

.card{

    background:rgba(255,255,255,0.04);

    border:1px solid rgba(255,255,255,0.08);

    border-radius:18px;

    padding:20px;

    margin-bottom:20px;

    transition:0.3s;
}

.card:hover{

    transform:translateY(-4px);

    background:rgba(255,255,255,0.06);
}

.card h2{

    color:#60a5fa;

    margin-bottom:15px;

    font-size:22px;
}

.form-group{

    margin-bottom:15px;
}

label{

    display:block;

    color:#cbd5e1;

    margin-bottom:6px;

    font-size:14px;
}

input{

    width:100%;

    padding:12px;

    border:none;

    border-radius:10px;

    background:rgba(255,255,255,0.08);

    color:white;

    font-size:15px;
}

input:focus{

    outline:none;

    border:1px solid #3b82f6;
}

.btn{

    width:100%;

    padding:13px;

    border:none;

    border-radius:12px;

    font-size:16px;

    font-weight:bold;

    color:white;

    cursor:pointer;

    transition:0.3s;
}

.btn:hover{

    transform:scale(1.03);
}

.blue{
    background:#2563eb;
}

.green{
    background:#059669;
}

.orange{
    background:#ea580c;
}

.home-btn{

    display:block;

    text-align:center;

    margin-top:15px;

    padding:14px;

    background:#1d4ed8;

    color:white;

    text-decoration:none;

    border-radius:12px;

    font-weight:bold;
}

.home-btn:hover{

    background:#2563eb;
}

.error-msg {
    background: rgba(239, 68, 68, 0.2);
    border: 1px solid #ef4444;
    color: #ef4444;
    padding: 10px;
    border-radius: 10px;
    text-align: center;
    margin-bottom: 20px;
    font-size: 14px;
}

</style>

</head>

<body>

<div class="container">

    <h1>Generate Reports</h1>
    
    <%
        String error = (String)request.getAttribute("error");
        if(error != null && !error.isEmpty()) {
    %>
        <div class="error-msg">
            ⚠️ <%= error %>
        </div>
    <%
        }
    %>

    <!-- REPORT 1 -->
    <div class="card">

        <h2>Marks Above</h2>

        <form action="ReportServlet" method="post">

            <div class="form-group">

                <label>Enter Minimum Marks</label>

                <input type="number"
                       name="marks"
                       placeholder="e.g. 75"
                       required>

            </div>

            <input type="hidden"
                   name="type"
                   value="marks">

            <button class="btn blue">
                View Report
            </button>

        </form>

    </div>

    <!-- REPORT 2 -->
    <div class="card">

        <h2>Subject Wise Report</h2>

        <form action="ReportServlet" method="post">

            <div class="form-group">

                <label>Enter Subject</label>

                <input type="text"
                       name="subject"
                       placeholder="e.g. Java"
                       required>

            </div>

            <input type="hidden"
                   name="type"
                   value="subject">

            <button class="btn green">
                View Report
            </button>

        </form>

    </div>

    <!-- REPORT 3 -->
    <div class="card">

        <h2>Top N Students</h2>

        <form action="ReportServlet" method="post">

            <div class="form-group">

                <label>Enter Number</label>

                <input type="number"
                       name="top"
                       placeholder="e.g. 5"
                       required>

            </div>

            <input type="hidden"
                   name="type"
                   value="top">

            <button class="btn orange">
                View Report
            </button>

        </form>

    </div>

    <!-- HOME BUTTON -->

    <a href="index.jsp" class="home-btn">
        Back To Home
    </a>

</div>

</body>
</html>