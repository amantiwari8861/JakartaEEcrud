<%@page import="java.util.List"%>
<%@page import="com.training.dao.impl.EmployeeDaoImpl"%>
<%@page import="com.training.dao.EmployeeDao"%>
<%@page import="com.training.model.Employee"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%
    	Boolean isLoggedIn=(Boolean)session.getAttribute("isLoggedIn");
    	if(isLoggedIn==null || !isLoggedIn )
    	{
    		request.setAttribute("errMsg", "Kindly log in first!");
    		request.getRequestDispatcher("pages/login.jsp").forward(request, response);
    	}
    	Employee loggedInEmp=(Employee)session.getAttribute("principal");
    	EmployeeDao dao=new EmployeeDaoImpl();
    	String[] columns=dao.getAllColumns();
    	List<Employee> employees=dao.getAllEmployees();
    %>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Home</title>
    <jsp:include page="/components/allcdns.jsp"></jsp:include>
    <link rel="stylesheet" href="https://cdn.datatables.net/2.3.7/css/dataTables.bootstrap5.css">
  </head>
  <body>
      <jsp:include page="/components/navbar.jsp"></jsp:include>
      <jsp:include page="/components/alert.jsp"></jsp:include>
  		
  		<h1>welcome <%=loggedInEmp.getName() %></h1>
  		
  		
  		<div class="container overflow-x-auto">
  			<table id="empTable" class="table table-striped">
  			<thead>
  			<tr>
  			<%
  				for(String col:columns)
  				{
  					if(col.equals("password"))
  						continue;
  			%>
  				<th><%=col %></th>
  			<%} %>
  			<th>Actions</th>
  			</tr>
  			</thead>
  			<tbody>
<%
    for (Employee emp : employees) {
%>
    <tr>
        <td><%= emp.getId()%></td>
        <td><%= emp.getName() %></td>
        <td><%= emp.getAge() %></td>
        <td><%= emp.getGender() %></td>
        <td><%= emp.getEmail() %></td>
        <td><%= emp.getMobileNo() %></td>
        <td><%= emp.isFulltime()%></td>
        <td><%= emp.getPerformanceScore() %></td>
        <td><%= emp.getSalary() %></td>
        <td><%= emp.getDob() %></td>
        <td><%= emp.getJoinedAt() %></td>
        <td class='d-flex'>
  				<button class='btn btn-primary'>edit</button>
  				<a href='DeleteController?id=<%=emp.getId()%>'><button class='btn btn-danger ms-2'>delete</button></a>
  		</td>
    </tr>
<%
    }
%>
</tbody>

  			</table>
  		</div>
  		
  		
  
      <jsp:include page="/components/footer.jsp"></jsp:include>
      <jsp:include page="/components/allscripts.jsp"></jsp:include>
      
      <script src="https://cdn.datatables.net/2.3.7/js/dataTables.js"></script>
      <script src="https://cdn.datatables.net/2.3.7/js/dataTables.bootstrap5.js"></script>
      <script>
      new DataTable("#empTable");
      </script>
        
  </body>
</html>