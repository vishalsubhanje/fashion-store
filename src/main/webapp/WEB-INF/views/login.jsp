<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
    String successMessage = (String) request.getAttribute("successMessage");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - FashionStore</title>

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>

    <jsp:include page="/WEB-INF/views/partials/header.jsp" />

    <main class="container">

        <div class="form-container">

            <h2>Login</h2>
            <p class="form-subtitle">Welcome back to FashionStore.</p>

            <%
                if (successMessage != null) {
            %>
                    <p class="form-message" style="color: green;"><%= successMessage %></p>
            <%
                }
            %>

            <%
                if (errorMessage != null) {
            %>
                    <p class="form-message"><%= errorMessage %></p>
            <%
                }
            %>

            <form action="<%= request.getContextPath() %>/login" method="post">

                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" required>
                </div>

                <button type="submit" class="btn-primary full-width">
                    Login
                </button>

            </form>

            <p class="form-footer-text">
                Don’t have an account?
                <a href="<%= request.getContextPath() %>/register">Register here</a>
            </p>

        </div>

    </main>

    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />

</body>
</html>