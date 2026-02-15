package com.training.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.training.dao.EmployeeDao;
import com.training.dao.impl.EmployeeDaoImpl;

@WebServlet("/DeleteController")
public class DeleteController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id = request.getParameter("id");
		if(id==null)
		{
			request.setAttribute("errMsg", "id not present");
			return;
		}
		HttpSession session = request.getSession(false);
		if (session!=null) {
			Boolean isLoggedIn = (boolean)session.getAttribute("isLoggedIn");
			if(isLoggedIn!=null && isLoggedIn==true)
			{
				EmployeeDao dao=new EmployeeDaoImpl();
				boolean deleteStatus = dao.deleteEmployee(Integer.parseInt(id));
				if (deleteStatus) {
					request.setAttribute("successMsg", "Deleted Employee Having id "+id);
				}
				else
				{
					request.setAttribute("errMsg", "unable to Delete Employee Having id "+id);
				}
			}
			else
			{
				request.setAttribute("errMsg", "kindly login first!");
				request.getRequestDispatcher("pages/login.jsp").forward(request, response);
			}
		}
		else
		{
			request.setAttribute("errMsg", "kindly login first!");
			request.getRequestDispatcher("pages/login.jsp").forward(request, response);
		}
		request.getRequestDispatcher("pages/admin/dashboard.jsp").forward(request, response);
	}
}
