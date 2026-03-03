<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*" %>

<%
   String rn=request.getParameter("RollNo");
   String cname=request.getParameter("CourseName");
   String bname=request.getParameter("BranchName");
   String name=request.getParameter("Name");
   String fname=request.getParameter("FatherName");
   String gender=request.getParameter("Gender");
   


   try{
	   Connection con=ConnectionProvider.getCon();
	   Statement st=con.createStatement();
	   int i=st.executeUpdate("update student set CourseName='"+cname+"',BranchName='"+bname+"',Name='"+name+"',FatherName='"+fname+"',Gender='"+gender+"' where RollNo='"+rn+"' ");
		   response.sendRedirect("adminHome.jsp");
	
   }
   catch(Exception e)
   {
	   System.out.println(e);
	   response.sendRedirect("adminHome.jsp");
   }
%>