<%@page import="com.dao.StudentDao,com.bean.Student"%>
<jsp:useBean id="s" class="com.bean.Student"></jsp:useBean>
<jsp:setProperty property="*" name="s"></jsp:setProperty>
<%
int i = StudentDao.save(s);
if(i>0){
    response.sendRedirect("view.jsp");
} else {
    out.print("Error: Could not save student.");
}
%>