<%@page import="java.util.List"%>
<%@page import="com.training.dao.impl.EmployeeDaoImpl"%>
<%@page import="com.training.dao.EmployeeDao"%>
<%@page import="com.training.model.Employee"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
    	Boolean isLoggedIn=(Boolean)session.getAttribute("isLoggedIn");
		System.out.println("is LoggedIn :"+isLoggedIn);
    	if(isLoggedIn==null || isLoggedIn==false)
    	{
    		System.out.println("is LoggedIn 2 :"+isLoggedIn);

    		request.setAttribute("errMsg", "Kindly log in first!");
    		request.getRequestDispatcher("/pages/login.jsp").forward(request, response);
    		return;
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
<link rel="stylesheet"
	href="https://cdn.datatables.net/2.3.7/css/dataTables.bootstrap5.css">
</head>
<body>
	<jsp:include page="/components/navbar.jsp"></jsp:include>

	<h1 class='text-center my-3'>
		welcome
		<%=loggedInEmp.getName() %></h1>


	<div class="container overflow-x-auto">
	<jsp:include page="/components/alert.jsp"></jsp:include>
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
					<td>
					<div class='d-flex'>
						<button class='btn btn-primary editBtn' data-bs-toggle="modal"
							data-bs-target="#editModal">edit</button> <a
						href='DeleteController?id=<%=emp.getId()%>'><button
								class='btn btn-danger ms-2'>delete</button></a>
								</div>
					</td>
				</tr>
				<%
    }
%>
			</tbody>

		</table>
	</div>


	<!-- Modal -->
	<div class="modal fade" id="editModal" data-bs-backdrop="static"
		data-bs-keyboard="false" tabindex="-1"
		aria-labelledby="staticBackdropLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">
				<form name="editForm" action="EditController" method="post">
					<div class="modal-header">
						<h1 class="modal-title fs-5" id="staticBackdropLabel">Edit Employee</h1>
						<button type="button" class="btn-close" data-bs-dismiss="modal"
							aria-label="Close"></button>
					</div>
					<div class="modal-body">
					<div class="row g-3">

								<div class="col-md-6">
									<label class="form-label">ID</label> 
									<input type="text" name="id" class="form-control" readonly disabled>
									<input type="hidden" id="uid" name="uid">
								</div>
								<div class="col-md-6">
									<label class="form-label">Full Name</label> <input type="text"
										name="name" class="form-control" placeholder="Enter name"
										required>
								</div>
								

								<div class="col-md-4">
									<label class="form-label">Age</label> <input type="number"
										name="age" class="form-control" required>
								</div>

								<div class="col-md-6">
									<label class="form-label">Mobile No</label> <input
										type="tel" name="mobileNo"
										class="form-control" required pattern="^[0-9]{10}">
								</div>
								<div class="col-md-4">
									<label class="form-label">Gender</label> <select name="gender"
										class="form-select" required>
										<option value="">Select</option>
										<option value="M">Male</option>
										<option value="F">Female</option>
										<option value="O">Other</option>
									</select>
								</div>

								<div class="col-md-6">
									<label class="form-label">Full Time</label>
									<div class="form-check mt-2">
										<input type="checkbox" name="isFulltime"
											class="form-check-input"> <label
											class="form-check-label">Yes</label>
									</div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Performance Score</label> <input
										type="number" step="0.1" name="performanceScore"
										class="form-control" placeholder="0 - 10" required>
								</div>

								<div class="col-md-6">
									<label class="form-label">Salary</label> <input type="number"
										step="0.01" name="salary" class="form-control"
										placeholder="Enter salary" required>
								</div>

								<div class="col-md-6">
									<label class="form-label">Date of Birth</label> <input
										type="date" name="dob" class="form-control" required>
								</div>

						

							</div>
					
					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-secondary"
							data-bs-dismiss="modal">Close</button>
						<button type="submit" class="btn btn-primary">save</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<jsp:include page="/components/footer.jsp"></jsp:include>
	<jsp:include page="/components/allscripts.jsp"></jsp:include>

	<script src="https://cdn.datatables.net/2.3.7/js/dataTables.js"></script>
	<script
		src="https://cdn.datatables.net/2.3.7/js/dataTables.bootstrap5.js"></script>
	<script>
      new DataTable("#empTable");
      $(document).ready(()=>{
    	  $("#empTable").on("click", ".editBtn", function () {

    		    const tr = $(this).closest("tr");
    		    const td = tr.find("td");

    		    document.editForm.id.value = td.eq(0).text().trim();
    		    document.editForm.uid.value = td.eq(0).text().trim();
    		    document.editForm.name.value = td.eq(1).text().trim();
    		    document.editForm.age.value = td.eq(2).text().trim();
    		    document.editForm.gender.value = td.eq(3).text().trim();
    		    document.editForm.mobileNo.value = td.eq(5).text().trim();
    		    document.editForm.performanceScore.value = td.eq(7).text().trim();
    		    document.editForm.salary.value = td.eq(8).text().trim();

    		    document.editForm.isFulltime.checked = 
    		        td.eq(6).text().trim() === "true";

    		    document.editForm.dob.value = 
    		        td.eq(9).text().trim().substring(0, 10);

    		});

      });
      
      
      </script>

</body>
</html>