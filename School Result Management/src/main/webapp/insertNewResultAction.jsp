<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*" %>

<%
  String roll=request.getParameter("RollNo");
  String hindi=request.getParameter("Hindi");
  String english=request.getParameter("English");
  String math=request.getParameter("Math");
  String science=request.getParameter("Science");
  String sst=request.getParameter("SocialScience");
  String computer=request.getParameter("Computer");
  String gk=request.getParameter("General");
  
  try{
	  Connection con=ConnectionProvider.getCon();
	  Statement st=con.createStatement();
	  int i=st.executeUpdate("insert into result values('"+roll+"','"+hindi+"','"+english+"','"+math+"','"+science+"','"+sst+"','"+computer+"','"+gk+"')");
      response.sendRedirect("adminHome.jsp");
     
  }
  catch(Exception e)
  {
	  System.out.println(e);
  }
%>