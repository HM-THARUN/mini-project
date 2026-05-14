package com.dao;

import java.sql.*;
import java.util.*;

import com.model.StudentMark;

public class MarkDAO {

    private String url = "jdbc:mysql://localhost:3306/MarkDB";
    private String user = "root";
    private String pass = "password";

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(url, user, pass);
    }

    // INSERT RECORD - WITH AUTO-GENERATED ID RETRIEVAL
    public boolean insert(StudentMark s) {

        boolean row = false;
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet generatedKeys = null;

        try {
            con = getConnection();

            // Note: studentID is NOT included in the insert (auto-increment)
            String query = "INSERT INTO studentmarks(studentName, subject, marks, examDate) VALUES (?, ?, ?, ?)";

            // IMPORTANT: Add Statement.RETURN_GENERATED_KEYS to get the auto-generated ID
            ps = con.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);

            ps.setString(1, s.getStudentName());
            ps.setString(2, s.getSubject());
            ps.setInt(3, s.getMarks());
            ps.setDate(4, s.getExamDate());

            int result = ps.executeUpdate();

            if (result > 0) {
                row = true;

                // Retrieve the auto-generated studentID
                generatedKeys = ps.getGeneratedKeys();
                if (generatedKeys.next()) {
                    int autoId = generatedKeys.getInt(1);
                    s.setStudentID(autoId);
                    System.out.println("✅ Auto-generated Student ID: " + autoId);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (generatedKeys != null) generatedKeys.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return row;
    }

    // GET NEXT AUTO_INCREMENT ID - RELIABLE VERSION
    public int getNextAutoIncrementId() {
        
        int nextId = 1;
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            con = getConnection();
            
            // Simply get MAX ID and add 1 - Most reliable method
            String query = "SELECT COALESCE(MAX(studentID), 0) + 1 as next_id FROM studentmarks";
            ps = con.prepareStatement(query);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                nextId = rs.getInt("next_id");
                System.out.println("🔢 Next ID to display: " + nextId);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return nextId;
    }

    // DISPLAY ALL RECORDS
    public List<StudentMark> getAllMarks() {

        List<StudentMark> list = new ArrayList<StudentMark>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = getConnection();

            String query = "SELECT * FROM studentmarks ORDER BY studentID";
            ps = con.prepareStatement(query);
            rs = ps.executeQuery();

            while (rs.next()) {
                StudentMark s = new StudentMark();
                s.setStudentID(rs.getInt("studentID"));
                s.setStudentName(rs.getString("studentName"));
                s.setSubject(rs.getString("subject"));
                s.setMarks(rs.getInt("marks"));
                s.setExamDate(rs.getDate("examDate"));
                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return list;
    }

    // DELETE RECORD BY ID
    public boolean delete(int id) {

        boolean row = false;
        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = getConnection();

            String query = "DELETE FROM studentmarks WHERE studentID=?";
            ps = con.prepareStatement(query);
            ps.setInt(1, id);

            int result = ps.executeUpdate();

            if (result > 0) {
                row = true;
                System.out.println("✅ Deleted Student ID: " + id);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return row;
    }

    // UPDATE RECORD
    public boolean update(StudentMark s) {

        boolean row = false;
        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = getConnection();

            String query = "UPDATE studentmarks SET studentName=?, subject=?, marks=?, examDate=? WHERE studentID=?";
            ps = con.prepareStatement(query);

            ps.setString(1, s.getStudentName());
            ps.setString(2, s.getSubject());
            ps.setInt(3, s.getMarks());
            ps.setDate(4, s.getExamDate());
            ps.setInt(5, s.getStudentID());

            int result = ps.executeUpdate();

            if (result > 0) {
                row = true;
                System.out.println("✅ Updated Student ID: " + s.getStudentID());
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return row;
    }

    // GET STUDENT BY ID
    public StudentMark getStudentById(int id) {

        StudentMark s = null;
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = getConnection();

            String query = "SELECT * FROM studentmarks WHERE studentID=?";
            ps = con.prepareStatement(query);
            ps.setInt(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                s = new StudentMark();
                s.setStudentID(rs.getInt("studentID"));
                s.setStudentName(rs.getString("studentName"));
                s.setSubject(rs.getString("subject"));
                s.setMarks(rs.getInt("marks"));
                s.setExamDate(rs.getDate("examDate"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return s;
    }

    // REPORT: MARKS ABOVE THRESHOLD
    public List<StudentMark> getMarksAbove(int marks) {

        List<StudentMark> list = new ArrayList<StudentMark>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = getConnection();

            String query = "SELECT * FROM studentmarks WHERE marks >= ? ORDER BY marks DESC";
            ps = con.prepareStatement(query);
            ps.setInt(1, marks);
            rs = ps.executeQuery();

            while (rs.next()) {
                StudentMark s = new StudentMark();
                s.setStudentID(rs.getInt("studentID"));
                s.setStudentName(rs.getString("studentName"));
                s.setSubject(rs.getString("subject"));
                s.setMarks(rs.getInt("marks"));
                s.setExamDate(rs.getDate("examDate"));
                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return list;
    }

    // REPORT: FILTER BY SUBJECT
    public List<StudentMark> getBySubject(String subject) {

        List<StudentMark> list = new ArrayList<StudentMark>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = getConnection();

            String query = "SELECT * FROM studentmarks WHERE subject=? ORDER BY marks DESC";
            ps = con.prepareStatement(query);
            ps.setString(1, subject);
            rs = ps.executeQuery();

            while (rs.next()) {
                StudentMark s = new StudentMark();
                s.setStudentID(rs.getInt("studentID"));
                s.setStudentName(rs.getString("studentName"));
                s.setSubject(rs.getString("subject"));
                s.setMarks(rs.getInt("marks"));
                s.setExamDate(rs.getDate("examDate"));
                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return list;
    }

    // REPORT: GET TOP N STUDENTS BY MARKS
    public List<StudentMark> getTopN(int top) {

        List<StudentMark> list = new ArrayList<StudentMark>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = getConnection();

            String query = "SELECT * FROM studentmarks ORDER BY marks DESC LIMIT ?";
            ps = con.prepareStatement(query);
            ps.setInt(1, top);
            rs = ps.executeQuery();

            while (rs.next()) {
                StudentMark s = new StudentMark();
                s.setStudentID(rs.getInt("studentID"));
                s.setStudentName(rs.getString("studentName"));
                s.setSubject(rs.getString("subject"));
                s.setMarks(rs.getInt("marks"));
                s.setExamDate(rs.getDate("examDate"));
                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return list;
    }

    // REPORT: GET AVERAGE MARKS
    public double getAverageMarks() {

        double avg = 0.0;
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = getConnection();

            String query = "SELECT AVG(marks) as average FROM studentmarks";
            ps = con.prepareStatement(query);
            rs = ps.executeQuery();

            if (rs.next()) {
                avg = rs.getDouble("average");
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return avg;
    }

    // REPORT: COUNT TOTAL RECORDS
    public int getTotalCount() {

        int count = 0;
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = getConnection();

            String query = "SELECT COUNT(*) as total FROM studentmarks";
            ps = con.prepareStatement(query);
            rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt("total");
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return count;
    }

    // SEARCH STUDENTS BY NAME
    public List<StudentMark> searchByName(String searchTerm) {

        List<StudentMark> list = new ArrayList<StudentMark>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = getConnection();

            String query = "SELECT * FROM studentmarks WHERE studentName LIKE ? ORDER BY studentName";
            ps = con.prepareStatement(query);
            ps.setString(1, "%" + searchTerm + "%");
            rs = ps.executeQuery();

            while (rs.next()) {
                StudentMark s = new StudentMark();
                s.setStudentID(rs.getInt("studentID"));
                s.setStudentName(rs.getString("studentName"));
                s.setSubject(rs.getString("subject"));
                s.setMarks(rs.getInt("marks"));
                s.setExamDate(rs.getDate("examDate"));
                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }

        return list;
    }

    // DEBUG METHOD - Check current table state
    public void debugTableState() {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            con = getConnection();
            
            // Count records
            ps = con.prepareStatement("SELECT COUNT(*) as count FROM studentmarks");
            rs = ps.executeQuery();
            if (rs.next()) {
                System.out.println("📊 Total records in table: " + rs.getInt("count"));
            }
            
            rs.close();
            ps.close();
            
            // Show all IDs
            ps = con.prepareStatement("SELECT studentID FROM studentmarks ORDER BY studentID");
            rs = ps.executeQuery();
            System.out.print("Existing IDs: ");
            while (rs.next()) {
                System.out.print(rs.getInt("studentID") + " ");
            }
            System.out.println();
            
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}