package com.training.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;

import com.training.dao.EmployeeDao;
import com.training.dao.impl.EmployeeDaoImpl;
import com.training.model.Employee;

@WebServlet("/RegisterController")
public class RegisterController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Read parameters from form
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));

        char gender = request.getParameter("gender").charAt(0);
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        long mobileNo=Long.parseLong(request.getParameter("mobileNo"));
        boolean isFulltime = request.getParameter("isFulltime") != null;

        float performanceScore = Float.parseFloat(request.getParameter("performanceScore"));
        double salary = Double.parseDouble(request.getParameter("salary"));

        LocalDate dob = LocalDate.parse(request.getParameter("dob"));
        LocalDateTime joinedAt = LocalDateTime.parse(request.getParameter("joinedAt"));

        // 2. Create Employee object using constructor
        Employee emp = new Employee(
                0L,
                name,
                age,
                gender,
                email,
                password,
                mobileNo,
                isFulltime,
                performanceScore,
                salary,
                dob,
                joinedAt
        );

        // 3. (For testing) Print to console
        System.out.println(emp);
        EmployeeDao dao=new EmployeeDaoImpl();
        long empId = dao.addEmployee(emp);
        if(empId>0)
        {
        	request.setAttribute("successMsg", "Employee Added Succesfully!");
        }
        else
        {
        	request.setAttribute("errorMsg", "unable to Add Employee!");
        }
        request.getRequestDispatcher("pages/register.jsp").forward(request, response);
    }
}
