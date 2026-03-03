<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*" %>
<%
    String rn=request.getParameter("RollNo");
    out.println(rn);
   try{
	   Connection con=ConnectionProvider.getCon();
	   Statement st=con.createStatement();
	   st.executeUpdate("delete from student where RollNo='"+rn+"' ");
	   response.sendRedirect("adminHome.jsp");
   }
   catch(Exception e)
   {
	   System.out.println(e);
   }
%>