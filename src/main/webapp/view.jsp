<%@page import="com.dao.StudentDao,com.bean.Student,java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student List - Course Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #f4f4f4; }
        tr:nth-child(even) { background-color: #f9f9f9; }
        .btn-add { background-color: #4CAF50; color: white; padding: 10px 15px; text-decoration: none; border-radius: 4px; }
        .action-links a { text-decoration: none; padding: 5px 10px; border-radius: 3px; }
        .edit-link { color: #fff; background-color: #2196F3; }
        .delete-link { color: #fff; background-color: #f44336; margin-left: 5px; }
    </style>
</head>
<body>

    <h2>Registered Students List</h2>
    
    <a href="index.jsp" class="btn-add">Add New Student</a>
    
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Student Name</th>
                <th>Course Name</th>
                <th>Email ID</th>
                <th>Fees</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
            // Fetching data from the Database through the DAO
            List<Student> list = StudentDao.getAllRecords();
            
            if(list != null && !list.isEmpty()) {
                for(Student stud : list) {
            %>
            <tr>
                <td><%=stud.getId()%></td>
                <td><%=stud.getName()%></td>
                <td><%=stud.getCourse()%></td>
                <td><%=stud.getEmail()%></td>
                <td><%=stud.getFees()%></td>
                <td class="action-links">
                    <a href="editform.jsp?id=<%=stud.getId()%>" class="edit-link">Edit</a>
                    
                    <a href="delete.jsp?id=<%=stud.getId()%>" 
                       class="delete-link" 
                       onclick="return confirm('Are you sure you want to delete this student?')">Delete</a>
                </td>
            </tr>
            <% 
                } 
            } else { 
            %>
            <tr>
                <td colspan="6" style="text-align:center;">No records found in the database.</td>
            </tr>
            <% } %>
        </tbody>
    </table>

</body>
</html>