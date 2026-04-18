<%@page import="com.dao.StudentDao,com.bean.Student"%>
<!DOCTYPE html>
<html>
<head><title>Edit Student</title></head>
<body>
    <%
    String id=request.getParameter("id");
    Student s=StudentDao.getRecordById(Integer.parseInt(id));
    %>
    <h2>Edit Student Details</h2>
    <form action="update_action.jsp" method="post">
        <input type="hidden" name="id" value="<%=s.getId()%>"/>
        
        Name: <input type="text" name="name" value="<%=s.getName()%>"/><br/><br/>
        
        Course: 
        <select name="course">
            <option <%if(s.getCourse().equals("Java Full Stack")){%>selected<%}%>>Java Full Stack</option>
            <option <%if(s.getCourse().equals("Blockchain Technology")){%>selected<%}%>>Blockchain Technology</option>
            <option <%if(s.getCourse().equals("Artificial Intelligence")){%>selected<%}%>>Artificial Intelligence</option>
            <option <%if(s.getCourse().equals("Cloud Computing")){%>selected<%}%>>Cloud Computing</option>
        </select><br/><br/>
        
        Email: <input type="email" name="email" value="<%=s.getEmail()%>"/><br/><br/>
        Fees: <input type="number" name="fees" value="<%=s.getFees()%>"/><br/><br/>
        
        <input type="submit" value="Update Student"/>
    </form>
</body>
</html>