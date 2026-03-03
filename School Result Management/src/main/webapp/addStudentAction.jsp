<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*" %>

<%  
    String course=request.getParameter("courseName");
    String branch=request.getParameter("BranchName");
    String rollNo=request.getParameter("RollNo");
    String name=request.getParameter("Name");
    String father=request.getParameter("FatherName");
    String gender=request.getParameter("Gender");
    
    String sql="insert into student values('"+course+"','"+branch+"','"+rollNo+"','"+name+"','"+father+"','"+gender+"')";
    
    try{
    	Connection con=ConnectionProvider.getCon();
    	Statement st=con.createStatement();
    	 st.executeUpdate(sql);
    	 response.sendRedirect("adminHome.jsp?msg=done");
    }
    catch(Exception e)
    {
    	System.out.println(e);
    	response.sendRedirect("adminHome.jsp?msg=wrong");
    }
%>