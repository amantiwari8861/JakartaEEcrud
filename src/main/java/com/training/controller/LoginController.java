package com.training.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.training.dao.EmployeeDao;
import com.training.dao.impl.EmployeeDaoImpl;
import com.training.model.Employee;

@WebServlet("/loginController")
public class LoginController extends HttpServlet {
	private static final long serialVersionUID = 1L;
      
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		EmployeeDao dao=new EmployeeDaoImpl();
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		if (email!=null && password!=null) {
			Employee empByEmail = dao.getEmpByEmail(email);
			if (empByEmail == null) {
				request.setAttribute("errMsg", "account doesn't exist!");
				request.getRequestDispatcher("pages/login.jsp").forward(request, response);
			}
			System.out.println(password+" : "+empByEmail.getPassword());
			if(BCrypt.checkpw(password,empByEmail.getPassword()))
			{
				HttpSession session=request.getSession();
				session.setAttribute("principal", empByEmail);
				session.setAttribute("isLoggedIn", true);
				session.setMaxInactiveInterval(5*60);
				request.getRequestDispatcher("pages/admin/dashboard.jsp").forward(request, response);

			}
			else
			{
				request.setAttribute("errMsg", "invalid credentials!");
				request.getRequestDispatcher("pages/login.jsp").forward(request, response);
			}
		}
		
		
		
	
	}

}
