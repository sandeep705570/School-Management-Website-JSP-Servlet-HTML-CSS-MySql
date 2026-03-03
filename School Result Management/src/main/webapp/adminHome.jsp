<%@include file="header.html"%>
<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<title>School Result Management</title>
<body>
&nbsp<h1 style="text-align:center;">School Result Management</h1>
<div class="w3-container">
  <div class="w3-bar w3-black">
    <button class="w3-bar-item w3-button tablink" onclick="openCity(event,'London')">admin@gmail.com</button>
    
    <button class="w3-bar-item w3-button tablink w3-red" onclick="openCity(event,'London')">Add New Student</button>
    <button class="w3-bar-item w3-button tablink" onclick="openCity(event,'Paris')">Insert New Result</button>
    <button class="w3-bar-item w3-button tablink" onclick="openCity(event,'Tokyo')">Registered Students</button>
     <button class="w3-bar-item w3-button tablink" onclick="openCity(event,'Tokyo1')">All Student Result</button>
     <a href="adminLogin.html" class="w3-bar-item w3-button tablink">Logout</a>
  </div>
  
  <div id="London" class="w3-container w3-border city">
  <br>
   <link href="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
<script src="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.min.js"></script>
<script src="//cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
<!------ Include the above in your HEAD tag ---------->

<!doctype html>
<html lang="en">
<head>
  
  <style>
    /* Default state for all links */
    a:link, a:visited {
       /* Red background for unvisited/visited links */
      color: white;              /* White text color */
      padding: 15px 25px;        /* Add padding to make the background visible and look like a button */
      text-align: center;
      text-decoration: none;     /* Remove default underline */
      display: inline-block;     /* Allows padding and margin properties */
    }

    /* State when the user mouses over the link */
    a:hover {
      background-color: #555;    /* Darker gray background on hover */
    }

    /* State the moment the link is clicked */
    a:active {
      background-color: #000;    /* Black background when active/clicked */
    }
  </style>
  
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <!-- Fonts -->
    <link rel="dns-prefetch" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css?family=Raleway:300,400,600" rel="stylesheet" type="text/css">



    <link rel="icon" href="Favicon.png">

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css">
</head>
<body>
<main class="my-form"></main>
    <div class="cotainer">
        <div class="row justify-content-center">
            <div class="col-md-8">
                    <div class="card">
                        <div class="card-header">Add New Students</div>
                        <div class="card-body">
                        
                       <%
                        String msg=request.getParameter("msg");
                       if("done".equals(msg))
                       {
                        %>
                        <h3>Student Added Successfully</h3>
                        <%} %>
                      <%  
                        if("wrong".equals(msg))
                        {
                        %>
                        <h3 style="align: center;" >Something Wrong: Please Try Again!</h3>
                        <%} %>
                            <form name="my-form" onsubmit="return validform()" action="addStudentAction.jsp" method="post">
                                <div class="form-group row">
                                    <label for="full_name" class="col-md-4 col-form-label text-md-right">Course Name</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="courseName" required>
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="email_address" class="col-md-4 col-form-label text-md-right">Branch Name</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="BranchName" required>
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="user_name" class="col-md-4 col-form-label text-md-right">Roll Number</label>
                                    <div class="col-md-6">
                                        <input type="text" class="form-control" name="RollNo">
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="phone_number" class="col-md-4 col-form-label text-md-right">Name</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="Name">
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="present_address" class="col-md-4 col-form-label text-md-right">Father Name</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="FatherName">
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="permanent_address" class="col-md-4 col-form-label text-md-right">Gender</label>
                                    <div class="col-md-6">
                                        <input type="text" class="form-control" name="Gender">
                                    </div>
                                </div>

                                    <div class="col-md-6 offset-md-4">
                                        <button type="submit" class="btn btn-primary">
                                        Save
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
            </div>
        </div>
    </div>
</main>

<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.3/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/js/bootstrap.min.js"></script>
</body>
  </div>

  <div id="Paris" class="w3-container w3-border city" style="display:none">
  <br>
  <link href="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
<script src="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.min.js"></script>
<script src="//cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
<!------ Include the above in your HEAD tag ---------->

<!doctype html>
<html lang="en">
<head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <!-- Fonts -->
    <link rel="dns-prefetch" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css?family=Raleway:300,400,600" rel="stylesheet" type="text/css">



    <link rel="icon" href="Favicon.png">

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css">

</head>
<body>



<main class="my-form">
    <div class="cotainer">
        <div class="row justify-content-center">
            <div class="col-md-8">
                    <div class="card">
                        <div class="card-header">Insert New Result</div>
                        <div class="card-body">
                            <form name="my-form" onsubmit="return validform()" action="insertNewResultAction.jsp" method="">
                                <div class="form-group row">
                                    <label for="full_name" class="col-md-4 col-form-label text-md-right">Roll Number</label>
                                    <div class="col-md-6">
                                        <input type="text"class="form-control" name="RollNo" required>
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="email_address" class="col-md-4 col-form-label text-md-right">Hindi</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="Hindi" required>
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="user_name" class="col-md-4 col-form-label text-md-right">English</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="English" required>
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="phone_number" class="col-md-4 col-form-label text-md-right">Mathematics</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="Math" required>
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="present_address" class="col-md-4 col-form-label text-md-right">Science</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="Science" required>
                                    </div>
                                </div>

                                <div class="form-group row">
                                    <label for="permanent_address" class="col-md-4 col-form-label text-md-right">Social Science</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="SocialScience" required>
                                    </div>
                                </div>
                                
                                 <div class="form-group row">
                                    <label for="permanent_address" class="col-md-4 col-form-label text-md-right">Computer</label>
                                    <div class="col-md-6">
                                        <input type="text"  class="form-control" name="Computer" required>
                                    </div>
                                </div>
                                
                                 <div class="form-group row">
                                    <label for="permanent_address" class="col-md-4 col-form-label text-md-right">General Knowledge</label>
                                    <div class="col-md-6">
                                        <input type="text" class="form-control" name="General" required>
                                    </div>
                                </div>
                                
                                    <div class="col-md-6 offset-md-4">
                                        <button type="submit" class="btn btn-primary">
                                       Save
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
            </div>
        </div>
        <br>
    </div>

</main>

<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.3/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/js/bootstrap.min.js"></script>
</body>
</html> 
  </div>

  <div id="Tokyo" class="w3-container w3-border city" style="display:none">
  
<section>
  <!--for demo wrap-->
  <div class="tbl-header">
    <table cellpadding="0" cellspacing="0" border="0" bgcolor="blue">
      <thead>
        <tr >
         <th style="font-size: 15px;">Course Name</th>
          <th style="font-size: 15px;">Branch Name</th>
          <th style="font-size: 15px;">Roll Number</th>
          <th style="font-size: 15px;">Name</th>
          <th style="font-size: 15px;">Father Name</th>
          <th style="font-size: 15px;">Gender</th>
          <th style="font-size: 15px;">Edit</th>
          <th style="font-size: 15px;">Delete</th>
        </tr>
      </thead>
    </table>
  </div>
  <div class="tbl-content">
    <table cellpadding="0" cellspacing="0" border="0" bgcolor="lightgray">
      <tbody>
        <tr>
        <%
          try{
        	  Connection con=ConnectionProvider.getCon();
        	  Statement st=con.createStatement();
        	  ResultSet rs=st.executeQuery(" select * from student");
               while(rs.next())
               {
        %>
          <td style="font-size: 15px; color:black;"><%=rs.getString(1) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(2) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(3) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(4) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(5) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(6) %></td>

          <td style="font-size: 15px;"><a href="EditForm.jsp?RollNo=<%=rs.getString("RollNo")%>" style="background-color:green;">Edit</a></td>
          <td style="font-size: 15px;"><a href="DeleteAction.jsp?RollNo=<%=rs.getString("RollNo")%> " style="background-color: #f44336;">Delete</a></td>
          
        </tr>
<%
               }
          }
        catch(Exception e)
        {
        	System.out.println(e);
        }
%>
      </tbody>
    </table>
  </div>
</section>
</div>
<div id="Tokyo1" class="w3-container w3-border city" style="display:none">
   
<section>
  <!--for demo wrap-->
  <div class="tbl-header">
    <table cellpadding="0" cellspacing="0" border="0" bgcolor="blue">
      <thead>
      <div></div>
        <tr>
          <th style="font-size: 15px">Roll Number</th>
          <th style="font-size: 15px">Hindi</th>
          <th style="font-size: 15px">English</th>
          <th style="font-size: 15px">Mathematics</th>
          <th style="font-size: 15px">Science</th>
          <th style="font-size: 15px">Social Science</th>
          <th style="font-size: 15px">Computer</th>
          <th style="font-size: 15px">General Knowledge</th>
        </tr>
      </thead>
    </table>
  </div>
  <div class="tbl-content">
    <table cellpadding="0" cellspacing="0" border="0" bgcolor="lightgray">
      <tbody>
        
        
        <%
           try{
        	   Connection con=ConnectionProvider.getCon();
        	   Statement st=con.createStatement();
               ResultSet rs=st.executeQuery("select * from result");
               while(rs.next())
               {
        %>
        <tr>
          <td style="font-size: 15px; color:black;"><%=rs.getString(1) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(2) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(3) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(4) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(5) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(6) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(7) %></td>
          <td style="font-size: 15px; color:black;"><%=rs.getString(8) %></td>
       <%
       }
       }
       catch(Exception e)
       {
    	   System.out.println(e);
       }
       %>
        </tr>
      </tbody>
    </table>
  </div>
</section>

</div>
    <hr class="new1">
  <center><h5>Note: Any errors occur then contact Sandeep Software Solution Team.
Designed & Developed by Sandeep Kannojiya</h5></center>
  <hr class="new1">
<center><h5>All Right Reserved @ Sandeep Software Solution :: 2025-2030</h5></center> 
  <hr class="new1">
<br>
</body>
</html>