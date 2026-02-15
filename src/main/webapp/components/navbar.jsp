<nav class="navbar navbar-expand-lg bg-body-tertiary"
	data-bs-theme='dark'>
	<div class="container-fluid">
		<a class="navbar-brand" href="<%=request.getContextPath()%>/index.jsp">eCom</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav me-auto mb-2 mb-lg-0">
				<li class="nav-item"><a class="nav-link active"
					aria-current="page" href="<%=request.getContextPath()%>/index.jsp">Home</a></li>
				<li class="nav-item"><a class="nav-link" href="<%=request.getContextPath()%>/pages/about.jsp">About</a></li>
				<li class="nav-item"><a class="nav-link" href="<%=request.getContextPath()%>/pages/contact.jsp">Contact Us</a></li>
				<li class="nav-item dropdown"><a
					class="nav-link dropdown-toggle" href="#" role="button"
					data-bs-toggle="dropdown" aria-expanded="false"> Services </a>
					<ul class="dropdown-menu">
						<li><a class="dropdown-item" href="#">Action</a></li>
						<li><a class="dropdown-item" href="#">Another action</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="#">Something else here</a></li>
					</ul></li>
			</ul>
			<div class="d-flex gap-3">
			<%
				Boolean isLoggedIn=(Boolean)session.getAttribute("isLoggedIn");
				if(isLoggedIn!=null && isLoggedIn==true)
				{
			%>
			<a href="LogoutController"><button class="btn btn-warning">Logout</button></a>
			<%}
				else{
			%>
				<a href="<%=request.getContextPath()%>/pages/register.jsp"><button class="btn btn-success">Register</button></a>
				<a href="<%=request.getContextPath()%>/pages/login.jsp"><button class="btn btn-primary">Login <i class="fa-solid fa-arrow-right-to-bracket"></i></button></a>
				<%} %>
			</div>
		</div>
	</div>
</nav>