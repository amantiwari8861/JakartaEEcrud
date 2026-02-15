<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Employee Registration</title>
<jsp:include page="/components/allcdns.jsp"></jsp:include>
<style>
*{
	margin:0px;
	padding:0px;
	box-sizing:border-box;
}
body {
	min-height: 100vh;
	background: linear-gradient(135deg, #89f7fe, #66a6ff);
	overflow-x:hidden;
}

.card {
	border-radius: 18px;
	box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
}

.card-header {
	background: #0d6efd;
	color: white;
	text-align: center;
	font-size: 1.6rem;
	font-weight: 600;
	border-radius: 18px 18px 0 0;
}

.btn-custom {
	background: linear-gradient(to right, #0d6efd, #6610f2);
	color: white;
	border: none;
}

.btn-custom:hover {
	opacity: 0.9;
}
</style>
</head>

<body>

	<jsp:include page="/components/navbar.jsp"></jsp:include>
	<div class="d-flex justify-content-center align-items-center mt-3">
		<div class="row justify-content-center">
			<div class="col-lg-8 col-md-10">

				<div class="card">
					<div class="card-header">Employee Registration</div>

					<div class="card-body p-4">
						<jsp:include page="/components/alert.jsp"></jsp:include>
						<form action="<%=request.getContextPath()%>/RegisterController" method="post">

							<div class="row g-3">

								

								<div class="col-md-6">
									<label class="form-label">Full Name</label> <input type="text"
										name="name" class="form-control" placeholder="Enter name"
										required>
								</div>
								<div class="col-md-6">
									<label class="form-label">Email</label> <input type="email"
										name="email" class="form-control" placeholder="Enter email"
										required>
								</div>
								<div class="col-md-6">
									<label class="form-label">Password</label> <input type="password"
										name="password" class="form-control" placeholder="Enter password"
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

								<div class="col-md-6">
									<label class="form-label">Joined At</label> <input
										type="datetime-local" name="joinedAt" class="form-control"
										required>
								</div>

							</div>

							<div class="d-grid mt-4">
								<button type="submit" class="btn btn-custom btn-lg">
									Register Employee</button>
							</div>

						</form>
					</div>
				</div>

			</div>
		</div>
	</div>
	<jsp:include page="/components/allscripts.jsp"></jsp:include>
</body>
</html>
