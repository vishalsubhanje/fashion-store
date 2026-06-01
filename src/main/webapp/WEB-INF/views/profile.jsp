<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.fashionstore.model.User" %>

<%
    User user = (User) request.getAttribute("user");
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile - FashionStore</title>

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/profile.css">
</head>
<body>

    <jsp:include page="/WEB-INF/views/partials/header.jsp" />

    <main class="container profile-wrapper">

        <h1 class="page-title">My Profile</h1>

        <div class="profile-card">

            <%
                if (successMessage != null) {
            %>
                    <p class="profile-message success"><%= successMessage %></p>
            <%
                }
            %>

            <%
                if (errorMessage != null) {
            %>
                    <p class="profile-message error"><%= errorMessage %></p>
            <%
                }
            %>

            <form action="<%= request.getContextPath() %>/profile" method="post">

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName" value="<%= user.getFullName() %>" required>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email" value="<%= user.getEmail() %>" readonly>
                </div>

                <div class="form-group">
                    <label>Phone</label>
                    <input type="text" name="phone" value="<%= user.getPhone() != null ? user.getPhone() : "" %>">
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="text" name="password" value="<%= user.getPassword() %>" required>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <select name="gender">
                        <option value="">Select</option>
                        <option value="Male" <%= "Male".equals(user.getGender()) ? "selected" : "" %>>Male</option>
                        <option value="Female" <%= "Female".equals(user.getGender()) ? "selected" : "" %>>Female</option>
                        <option value="Other" <%= "Other".equals(user.getGender()) ? "selected" : "" %>>Other</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Address</label>
                    <textarea name="address"><%= user.getAddress() != null ? user.getAddress() : "" %></textarea>
                </div>

                <button type="submit" class="btn-primary full-width">
                    Update Profile
                </button>

            </form>

        </div>

    </main>

    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />

</body>
</html>