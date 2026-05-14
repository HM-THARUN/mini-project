package com.servlet;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.Date;

import com.dao.MarkDAO;
import com.model.StudentMark;

@WebServlet("/addMark")
public class AddMarkServlet extends HttpServlet {

    // HANDLE GET REQUESTS - Display the form
    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {

        System.out.println("🔵 doGet method called - Loading form");
        
        MarkDAO dao = new MarkDAO();
        
        // Debug: Check table state
        dao.debugTableState();
        
        // Get the next auto-increment ID
        int nextId = dao.getNextAutoIncrementId();
        
        System.out.println("🔢 Next ID to display: " + nextId);
        
        req.setAttribute("nextId", nextId);
        
        RequestDispatcher rd = req.getRequestDispatcher("markadd.jsp");
        rd.forward(req, res);
    }

    // HANDLE POST REQUESTS - Insert record
    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws IOException, ServletException {

        System.out.println("🟢 doPost method called - Inserting record");
        
        try {

            // GET PARAMETERS
            String name = req.getParameter("name");
            String subject = req.getParameter("subject");
            String marksStr = req.getParameter("marks");
            String dateStr = req.getParameter("date");

            System.out.println("Name: " + name);
            System.out.println("Subject: " + subject);
            System.out.println("Marks: " + marksStr);
            System.out.println("Date: " + dateStr);

            // VALIDATION
            if(name == null || subject == null ||
               marksStr == null || dateStr == null ||
               name.trim().isEmpty() ||
               subject.trim().isEmpty() ||
               marksStr.trim().isEmpty() ||
               dateStr.trim().isEmpty()) {

                System.out.println("❌ Validation failed - Missing fields");
                req.setAttribute("error", "All fields are required!");
                
                MarkDAO dao = new MarkDAO();
                int nextId = dao.getNextAutoIncrementId();
                req.setAttribute("nextId", nextId);
                
                RequestDispatcher rd = req.getRequestDispatcher("markadd.jsp");
                rd.forward(req, res);
                return;
            }

            int marks = Integer.parseInt(marksStr);
            Date date = Date.valueOf(dateStr);

            // MARKS VALIDATION
            if(marks < 0 || marks > 100) {
                System.out.println("❌ Validation failed - Invalid marks: " + marks);
                req.setAttribute("error", "Marks must be between 0 and 100");
                
                MarkDAO dao = new MarkDAO();
                int nextId = dao.getNextAutoIncrementId();
                req.setAttribute("nextId", nextId);
                
                RequestDispatcher rd = req.getRequestDispatcher("markadd.jsp");
                rd.forward(req, res);
                return;
            }

            // CREATE OBJECT
            StudentMark s = new StudentMark();
            s.setStudentName(name);
            s.setSubject(subject);
            s.setMarks(marks);
            s.setExamDate(date);

            // DAO INSERT
            MarkDAO dao = new MarkDAO();
            boolean result = dao.insert(s);

            if(result) {
                // Get the generated ID that was just created
                int generatedId = s.getStudentID();
                
                System.out.println("✅ Record inserted successfully with ID: " + generatedId);
                
                // Get the NEXT ID for the next insertion
                int nextId = dao.getNextAutoIncrementId();
                
                System.out.println("🔢 Next ID for next record: " + nextId);
                
                req.setAttribute("msg", "✅ Record added successfully! Student ID: " + generatedId);
                req.setAttribute("nextId", nextId);
                
                RequestDispatcher rd = req.getRequestDispatcher("markadd.jsp");
                rd.forward(req, res);
            } else {
                System.out.println("❌ Insert failed");
                req.setAttribute("error", "Insert failed! Please try again.");
                
                MarkDAO dao2 = new MarkDAO();
                int nextId = dao2.getNextAutoIncrementId();
                req.setAttribute("nextId", nextId);
                
                RequestDispatcher rd = req.getRequestDispatcher("markadd.jsp");
                rd.forward(req, res);
            }

        } catch(NumberFormatException e) {
            System.out.println("❌ Number format exception: " + e.getMessage());
            req.setAttribute("error", "Marks must be a valid number!");
            
            try {
                MarkDAO dao = new MarkDAO();
                int nextId = dao.getNextAutoIncrementId();
                req.setAttribute("nextId", nextId);
            } catch(Exception ex) {
                ex.printStackTrace();
            }
            
            RequestDispatcher rd = req.getRequestDispatcher("markadd.jsp");
            rd.forward(req, res);
            
        } catch(Exception e) {
            System.out.println("❌ Exception: " + e.getMessage());
            e.printStackTrace();
            req.setAttribute("error", "ERROR: " + e.getMessage());
            
            try {
                MarkDAO dao = new MarkDAO();
                int nextId = dao.getNextAutoIncrementId();
                req.setAttribute("nextId", nextId);
            } catch(Exception ex) {
                ex.printStackTrace();
            }
            
            RequestDispatcher rd = req.getRequestDispatcher("markadd.jsp");
            rd.forward(req, res);
        }
    }
}