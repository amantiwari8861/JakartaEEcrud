package com.training.dao;

import java.util.List;

import com.training.model.Employee;

public interface EmployeeDao 
{
	long addEmployee(Employee employee);
	Employee updateEmployee(long id,Employee employee);
	boolean deleteEmployee(long id);
	Employee getEmpById(long id);
	Employee getEmpByEmail(String email);
	List<Employee> getAllEmployees();
	public String[] getAllColumns();
}
