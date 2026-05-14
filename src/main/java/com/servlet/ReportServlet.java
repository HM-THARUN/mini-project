package com.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.dao.MarkDAO;
import com.model.StudentMark;

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {

    // HANDLE GET REQUESTS - When accessed directly via URL or link
    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {
        
        System.out.println("🔵 ReportServlet - doGet called - Redirecting to report form");
        
        // Redirect to the report form page
        resp.sendRedirect("report.jsp");
    }

    // HANDLE POST REQUESTS - When form is submitted
    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            String type = req.getParameter("type");
            System.out.println("🟢 ReportServlet - doPost called with type: " + type);

            MarkDAO dao = new MarkDAO();

            List<StudentMark> list = null;
            String reportTitle = "";

            // REPORT 1 -> Marks Above
            if(type.equals("marks")) {

                int marks = Integer.parseInt(req.getParameter("marks"));
                System.out.println("Getting marks above: " + marks);
                list = dao.getMarksAbove(marks);
                reportTitle = "Students with marks above " + marks;
            }

            // REPORT 2 -> Subject Wise
            else if(type.equals("subject")) {

                String subject = req.getParameter("subject");
                System.out.println("Getting subject: " + subject);
                list = dao.getBySubject(subject);
                reportTitle = subject + " subject report";
            }

            // REPORT 3 -> Top Students
            else if(type.equals("top")) {

                int top = Integer.parseInt(req.getParameter("top"));
                System.out.println("Getting top: " + top + " students");
                list = dao.getTopN(top);
                reportTitle = "Top " + top + " students";
            }

            // Check if list is empty
            if(list == null || list.isEmpty()) {
                System.out.println("⚠️ No records found for this report");
                req.setAttribute("error", "No records found for this report!");
            }

            req.setAttribute("list", list);
            req.setAttribute("reportTitle", reportTitle);
            req.getRequestDispatcher("viewReport.jsp").forward(req, resp);

        } catch(NumberFormatException e) {
            e.printStackTrace();
            req.setAttribute("error", "Invalid number format. Please enter valid numbers.");
            req.getRequestDispatcher("report.jsp").forward(req, resp);
        } catch(Exception e) {
            e.printStackTrace();
            resp.getWriter().println("ERROR : " + e.getMessage());
        }
    }
}