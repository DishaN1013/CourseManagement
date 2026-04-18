<%@page import="com.dao.StudentDao"%>
<%
String sid = request.getParameter("id");
if(sid != null){
    int id = Integer.parseInt(sid);
    StudentDao.delete(id);
}
response.sendRedirect("view.jsp");
%>