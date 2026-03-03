<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*" %>

<% 
  String user=request.getParameter("username");
  String password=request.getParameter("password");
  
  if("admin".equals(user) && "admin".equals(password))
  {
	  response.sendRedirect("adminHome.jsp");
  }
  else
  {
	  response.sendRedirect("errorAdminLogin.html");
  }
  
  
%>