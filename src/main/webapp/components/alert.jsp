<% 
    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");
%>

<% if(successMsg != null) { %>
    <div class="alert alert-success alert-dismissible fade show text-center" role="alert">
        <%= successMsg %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
<% } %>

<% if(errorMsg != null) { %>
    <div class="alert alert-danger alert-dismissible fade show text-center" role="alert">
        <%= errorMsg %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
<% } %>
