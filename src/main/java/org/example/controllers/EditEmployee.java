package org.example.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.EmployeeDao;
import org.example.model.Employee;

import java.io.IOException;

@WebServlet("/editEmployee")
public class EditEmployee extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        EmployeeDao employeeDao = new EmployeeDao();
        int id = Integer.parseInt(req.getParameter("id"));
        Employee employee = employeeDao.getEmployeeById(id);
        req.setAttribute("employee",employee);
        req.getRequestDispatcher("/editEmployee.jsp")
                .forward(req,resp);
    }
}
