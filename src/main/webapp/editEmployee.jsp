<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.model.Employee" %>

<%
    Employee employee =
            (Employee) request.getAttribute("employee");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Update Employee</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, sans-serif;
        }

        body{
            background:#f4f6f9;
            display:flex;
            justify-content:center;
            align-items:center;
            min-height:100vh;
        }

        .container{
            width:400px;
            background:white;
            padding:30px;
            border-radius:10px;
            box-shadow:0 4px 15px rgba(0,0,0,0.1);
        }

        h2{
            text-align:center;
            margin-bottom:25px;
            color:#333;
        }

        label{
            display:block;
            margin-bottom:6px;
            font-weight:bold;
            color:#555;
        }

        input{
            width:100%;
            padding:10px;
            margin-bottom:18px;
            border:1px solid #ccc;
            border-radius:5px;
            font-size:14px;
        }

        input:focus{
            outline:none;
            border-color:#1976d2;
        }

        button{
            width:100%;
            padding:12px;
            border:none;
            border-radius:5px;
            background:#1976d2;
            color:white;
            font-size:15px;
            cursor:pointer;
        }

        button:hover{
            background:#1565c0;
        }

        .back-link{
            text-align:center;
            margin-top:15px;
        }

        .back-link a{
            text-decoration:none;
            color:#1976d2;
            font-weight:bold;
        }

        .back-link a:hover{
            text-decoration:underline;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Update Employee</h2>

    <form action="updateEmployee" method="post">

        <input
                type="hidden"
                name="id"
                value="<%= employee.getId() %>">

        <label>Name</label>
        <input
                type="text"
                name="name"
                value="<%= employee.getName() %>"
                required>

        <label>Email</label>
        <input
                type="email"
                name="email"
                value="<%= employee.getEmail() %>"
                required>

        <label>Department</label>
        <input
                type="text"
                name="department"
                value="<%= employee.getDepartment() %>"
                required>

        <button type="submit">
            Update Employee
        </button>

    </form>

    <div class="back-link">
        <a href="employees">Back to Employee List</a>
    </div>

</div>

</body>
</html>