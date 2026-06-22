<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Employee" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee List</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, sans-serif;
        }

        body{
            background:#f4f6f9;
            padding:40px;
        }

        .container{
            max-width:1000px;
            margin:auto;
            background:white;
            padding:30px;
            border-radius:10px;
            box-shadow:0 4px 15px rgba(0,0,0,0.1);
        }

        h2{
            text-align:center;
            color:#333;
            margin-bottom:25px;
        }

        .add-btn{
            display:inline-block;
            padding:10px 15px;
            background:#1976d2;
            color:white;
            text-decoration:none;
            border-radius:5px;
            margin-bottom:20px;
        }

        .add-btn:hover{
            background:#1565c0;
        }

        table{
            width:100%;
            border-collapse:collapse;
        }

        th{
            background:#1976d2;
            color:white;
            padding:12px;
            text-align:left;
        }

        td{
            padding:12px;
            border-bottom:1px solid #ddd;
        }

        tr:nth-child(even){
            background:#f8f9fa;
        }

        tr:hover{
            background:#eef5ff;
        }

        .edit-btn{
            color:#1976d2;
            text-decoration:none;
            font-weight:bold;
            margin-right:10px;
        }

        .delete-btn{
            color:#d32f2f;
            text-decoration:none;
            font-weight:bold;
        }

        .edit-btn:hover,
        .delete-btn:hover{
            text-decoration:underline;
        }

        .no-data{
            text-align:center;
            padding:20px;
            color:#666;
        }
    </style>
</head>
<body>

<div class="container">

    <h2>Employee List</h2>

    <a href="addEmployee.jsp" class="add-btn">
        + Add Employee
    </a>

    <table>

        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Department</th>
            <th>Actions</th>
        </tr>

        <%
            List<Employee> employees =
                    (List<Employee>) request.getAttribute("employees");

            if (employees != null && !employees.isEmpty()) {

                for (Employee e : employees) {
        %>

        <tr>
            <td><%= e.getId() %></td>
            <td><%= e.getName() %></td>
            <td><%= e.getEmail() %></td>
            <td><%= e.getDepartment() %></td>

            <td>
                <a class="edit-btn"
                   href="editEmployee?id=<%= e.getId() %>">
                    Edit
                </a>

                <a class="delete-btn"
                   href="deleteEmployee?id=<%= e.getId() %>"
                   onclick="return confirm('Are you sure you want to delete this employee?')">
                    Delete
                </a>
            </td>
        </tr>

        <%
                }
            } else {
        %>

        <tr>
            <td colspan="5" class="no-data">
                No Employees Found
            </td>
        </tr>

        <%
            }
        %>

    </table>

</div>

</body>
</html>