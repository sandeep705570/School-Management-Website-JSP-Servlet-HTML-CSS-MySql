<%@page import="Project.ConnectionProvider"%>
<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Student Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #008080; /* Teal background from image */
            font-family: Arial, sans-serif;
        }
        .navbar-custom {
            background-color: #1a1a1a;
            padding: 0;
        }
        .nav-link {
            color: white !important;
            padding: 15px 20px !important;
            border-right: 1px solid #333;
        }
        .nav-link.active-red {
            background-color: #e74c3c; /* Red highlight */
        }
        .header-title {
            text-align: center;
            font-size: 3rem;
            color: #333;
            margin: 20px 0;
            font-weight: bold;
        }
        .form-container {
            background-color: rgba(255, 255, 255, 0.9);
            border-radius: 5px;
            padding: 0;
            max-width: 800px;
            margin: 20px auto;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }
        .form-header {
            padding: 15px;
            border-bottom: 1px solid #ddd;
            color: #777;
            font-size: 1.2rem;
        }
        .form-body {
            padding: 30px 60px;
        }
        .form-group {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }
        .form-group label {
            flex: 0 0 30%;
            text-align: right;
            margin-right: 20px;
            color: #555;
        }
        .form-group .form-control {
            flex: 1;
        }
        .btn-save {
            background-color: #3498db;
            color: white;
            padding: 8px 25px;
            border: none;
            border-radius: 4px;
        }
    </style>
</head>
<body>

 <%
              String rn=request.getParameter("RollNo");
             try{
            	 Connection con=ConnectionProvider.getCon();
            	 Statement st=con.createStatement();
            	 ResultSet rs=st.executeQuery("select * from student where RollNo='"+rn+"'");
            	 while(rs.next())
            	 {
            %>

    <div class="header-title">School Management</div>

  
       
    <div class="container">
        <div class="form-container">
            <div class="form-header">Edit Students Form</div>
            <div class="form-body">
            
           
            
                <form action="EditAction.jsp" method="post" >
                    <div class="form-group">
                        <label>Roll Number</label>
                        <input style="background-color:lightgray" type="text" value="<%=rs.getString(3) %>"  name="RollNo"  class="form-control" readonly>
                    </div>
                    <div class="form-group">
                        <label>Branch Name</label>
                        <input type="text" value="<%=rs.getString(2) %>" name="BranchName" class="form-control" placeholder="Enter Branch Name" required>
                    </div>
                    <div class="form-group">
                        <label>Course Name</label>
                        <input type="text" value="<%=rs.getString(1) %>" Name="CourseName" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Name</label>
                        <input type="text" value="<%=rs.getString(4) %>" name="Name" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Father Name</label>
                        <input type="text" value="<%=rs.getString(5) %>" name="FatherName" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Gender</label>
                        <input type="text" name="Gender" value="<%=rs.getString(6) %>" class="form-control" required>
                    </div>
                    <div class="text-center mt-4">
                        <button type="submit" class="btn-save">Save</button>
                    </div>
                    
                </form>
              
            </div>
        </div>
    </div>
  <%
            	 }
             }
             catch(Exception e)
             {
            	 System.out.println(e);
             }
                %>
</body>
</html>