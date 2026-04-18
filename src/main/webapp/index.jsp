<!DOCTYPE html>
<html>
<head><title>Add Student</title></head>
<body>
    <h2>Online Course Management</h2>
    <form action="save_action.jsp" method="post">
        Name: <input type="text" name="name" required/><br/><br/>
        Course: 
        <select name="course">
            <option value="Java Full Stack">Java Full Stack</option>
            <option value="Blockchain Technology">Blockchain Technology</option>
            <option value="Artificial Intelligence">Artificial Intelligence</option>
            <option value="Cloud Computing">Cloud Computing</option>
        </select><br/><br/>
        Email: <input type="email" name="email" required/><br/><br/>
        Fees: <input type="number" name="fees" required/><br/><br/>
        <input type="submit" value="Register Student"/>
    </form>
    <br/><a href="view.jsp">View Registered Students</a>
</body>
</html>