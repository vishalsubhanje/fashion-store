<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - FashionStore</title>

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>

    <jsp:include page="partials/header.jsp" />

    <main class="container">

        <div class="form-container">

            <h2>Create Account</h2>
            <p class="form-subtitle">Join FashionStore and start shopping.</p>

            <%
                if (errorMessage != null) {
            %>
                    <p class="form-message"><%= errorMessage %></p>
            <%
                }
            %>

            <form action="<%= request.getContextPath() %>/register" method="post">

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName" required>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" required>
                </div>

                <div class="form-group">
                    <label>Phone</label>
                    <input type="text" name="phone">
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" required>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <select name="gender">
                        <option value="">Select</option>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Address</label>
                    <textarea name="address"></textarea>
                </div>

                <button type="submit" class="btn-primary full-width">
                    Register
                </button>

            </form>

            <p class="form-footer-text">
                Already have an account?
                <a href="<%= request.getContextPath() %>/login">Login here</a>
            </p>

        </div>

    </main>

    <jsp:include page="partials/footer.jsp" />

</body>
</html>