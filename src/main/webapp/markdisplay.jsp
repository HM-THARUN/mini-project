<!DOCTYPE html>
<html>
<head>
    <title>Display Marks</title>

    <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Round" rel="stylesheet">

    <style>
        body {
            margin: 0;
            padding: 40px 20px;
            min-height: 100vh;

            /* Same consistent background as previous pages */
            background: radial-gradient(circle at top left, #1e293b, #0f172a);

            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            color: #f8fafc;
        }

        .table-container {

            /* Glassmorphism Effect */
            background: rgba(255, 255, 255, 0.03);

            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);

            padding: 35px;

            border-radius: 28px;

            border: 1px solid rgba(255, 255, 255, 0.1);

            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);

            max-width: 900px;
            margin: auto;
        }

        h2 {
            text-align: center;

            margin-top: 0;
            margin-bottom: 30px;

            font-size: 28px;
            font-weight: 700;

            letter-spacing: -0.5px;

            color: #f8fafc;
        }

        table {
            width: 100%;

            border-collapse: separate;
            border-spacing: 0;

            margin-top: 10px;

            border-radius: 16px;
            overflow: hidden;
        }

        th {

            background: rgba(59, 130, 246, 0.1);

            color: #60a5fa;

            padding: 16px;

            text-align: center;

            font-size: 14px;
            font-weight: 600;

            text-transform: uppercase;

            letter-spacing: 1px;

            border-bottom: 2px solid rgba(59, 130, 246, 0.3);
        }

        td {
            padding: 16px;

            text-align: center;

            color: #cbd5e1;

            border-bottom: 1px solid rgba(255, 255, 255, 0.05);

            font-size: 15px;
        }

        tr:last-child td {
            border-bottom: none;
        }

        tr:hover td {
            background: rgba(255, 255, 255, 0.05);

            color: #fff;

            transition: 0.2s ease;
        }

        tr:nth-child(even) td {
            background: rgba(255, 255, 255, 0.01);
        }

        .no-data {
            color: #f87171;

            font-weight: 600;

            padding: 40px;
        }

        /* Back to Home Button */
        .home-btn{
            display:inline-block;

            margin-bottom:25px;

            padding:12px 22px;

            background: linear-gradient(45deg, #3b82f6, #2563eb);

            border-radius:14px;

            color:white;

            text-decoration:none;

            font-size:16px;
            font-weight:700;

            transition:0.3s;
        }

        .home-btn:hover{
            transform:scale(1.03);

            filter:brightness(1.1);
        }

    </style>
</head>

<body>

<div class="table-container">

    <!-- Back to Home Button -->
    <a href="index.jsp" class="home-btn">Back to Home</a>

    <h2>Student Marks Report</h2>

    <%@ page import="java.util.*,com.model.*" %>

    <table>

        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Subject</th>
                <th>Marks</th>
                <th>Date</th>
            </tr>
        </thead>

        <tbody>

            <%
            List<StudentMark> list = (List<StudentMark>)request.getAttribute("list");

            if(list != null && !list.isEmpty()){
                for(StudentMark s : list){
            %>

            <tr>
                <td><%=s.getStudentID()%></td>
                <td><%=s.getStudentName()%></td>
                <td><%=s.getSubject()%></td>
                <td><%=s.getMarks()%></td>
                <td><%=s.getExamDate()%></td>
            </tr>

            <%
                }
            } else {
            %>

            <tr>
                <td colspan="5" class="no-data">

                    <span class="material-icons-round"
                          style="display:block;
                                 font-size:48px;
                                 margin-bottom:10px;
                                 opacity:0.5;">

                        find_in_page

                    </span>

                    No Data Found

                </td>
            </tr>

            <%
            }
            %>

        </tbody>

    </table>

</div>

</body>
</html>