<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login</title>
    <jsp:include page="/components/allcdns.jsp"></jsp:include>
  </head>
  <body>

      <jsp:include page="/components/navbar.jsp"></jsp:include>
      <jsp:include page="/components/alert.jsp"></jsp:include>

      <!-- Centered Login Card -->
      <div class="container-fluid d-flex justify-content-center align-items-center" style="height:calc(100vh - 60px);">
          <div class="card shadow-lg p-4" style="width: 100%; max-width: 400px;">
              
              <div class="card-body">
                  <h3 class="text-center mb-4">Login</h3>

                  <form action="<%=request.getContextPath()%>/loginController" method="post">
                      
                      <!-- Email -->
                      <div class="mb-3">
                          <label for="email" class="form-label">Email address</label>
                          <input type="email" 
                                 class="form-control" 
                                 id="email" 
                                 name="email"
                                 placeholder="Enter your email"
                                 required>
                      </div>

                      <!-- Password -->
                      <div class="mb-3">
                          <label for="password" class="form-label">Password</label>
                          <input type="password" 
                                 class="form-control" 
                                 id="password" 
                                 name="password"
                                 placeholder="Enter your password"
                                 required>
                      </div>

                      <!-- Remember Me -->
                      <div class="mb-3 form-check">
                          <input type="checkbox" class="form-check-input" id="remember">
                          <label class="form-check-label" for="remember">Remember me</label>
                      </div>

                      <!-- Submit Button -->
                      <div class="d-grid">
                          <button type="submit" class="btn btn-primary">
                              Login
                          </button>
                      </div>

                  </form>

                  <!-- Optional Links -->
                  <div class="text-center mt-3">
                      <small>
                          Don't have an account? 
                          <a href="<%=request.getContextPath()%>/signup.jsp">Register</a>
                      </small>
                  </div>
              </div>
          </div>
      </div>

      <jsp:include page="/components/allscripts.jsp"></jsp:include>  
  </body>
</html>
