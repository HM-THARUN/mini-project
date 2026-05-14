<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.model.StudentMark" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Report Results</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    padding: 20px;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
    background: white;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 20px 60px rgba(0,0,0,0.3);
}

h1 {
    color: #333;
    margin-bottom: 10px;
}

h2 {
    color: #667eea;
    margin-bottom: 20px;
    padding-bottom: 10px;
    border-bottom: 2px solid #667eea;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

th {
    background: #667eea;
    color: white;
    padding: 12px;
    text-align: left;
}

td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
}

tr:hover {
    background: #f5f5f5;
}

.no-data {
    text-align: center;
    padding: 40px;
    color: #666;
    font-size: 18px;
}

.back-btn {
    display: inline-block;
    margin-top: 20px;
    padding: 10px 20px;
    background: #667eea;
    color: white;
    text-decoration: none;
    border-radius: 5px;
    transition: 0.3s;
}

.back-btn:hover {
    background: #764ba2;
}

.error {
    color: red;
    text-align: center;
    padding: 20px;
    font-size: 18px;
}
</style>

</head>
<body>

<div class="container">
    <h1>📊 Report Results</h1>
    
    <%
        String reportTitle = (String)request.getAttribute("reportTitle");
        if(reportTitle != null && !reportTitle.isEmpty()) {
    %>
        <h2><%= reportTitle %></h2>
    <%
        }
    %>
    
    <%
        String error = (String)request.getAttribute("error");
        List<StudentMark> list = (List<StudentMark>)request.getAttribute("list");
        
        if(error != null) {
    %>
        <div class="error">
            ⚠️ <%= error %>
        </div>
    <%
        } else if(list != null && !list.isEmpty()) {
    %>
        <table>
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Student Name</th>
                    <th>Subject</th>
                    <th>Marks</th>
                    <th>Exam Date</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for(StudentMark s : list) {
                %>
                    <tr>
                        <td><%= s.getStudentID() %></td>
                        <td><%= s.getStudentName() %></td>
                        <td><%= s.getSubject() %></td>
                        <td><%= s.getMarks() %></td>
                        <td><%= s.getExamDate() %></td>
                    </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    <%
        } else if(list != null && list.isEmpty()) {
    %>
        <div class="no-data">
            😕 No records found matching your criteria.
        </div>
    <%
        }
    %>
    
    <a href="report.jsp" class="back-btn">← Back to Reports</a>
    <a href="index.jsp" class="back-btn" style="margin-left: 10px; background: #48bb78;">🏠 Home</a>
</div>

</body>
</html>