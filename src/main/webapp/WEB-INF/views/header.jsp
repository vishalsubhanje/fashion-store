<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.fashionstore.model.User" %>

<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
%>

<header class="modern-header">
    <div class="modern-header-inner">

        <div class="brand-area">
            <a href="<%= request.getContextPath() %>/home" class="brand-logo">
                <span class="brand-icon">F</span>
                <span>FashionStore</span>
            </a>
        </div>

        <nav class="modern-nav">
            <a href="<%= request.getContextPath() %>/home">Home</a>
            <a href="<%= request.getContextPath() %>/products">Products</a>

            <%
                if (loggedInUser != null) {
            %>
                    <a href="<%= request.getContextPath() %>/cart">Cart</a>
                    <a href="<%= request.getContextPath() %>/my-orders">Orders</a>
                    <a href="<%= request.getContextPath() %>/profile">Profile</a>
            <%
                }
            %>
        </nav>

        <div class="modern-actions">
            <%
                if (loggedInUser != null) {
            %>
                    <span class="modern-user">
                        Hi, <%= loggedInUser.getFullName() %>
                    </span>

                    <a href="<%= request.getContextPath() %>/logout" class="modern-btn dark">
                        Logout
                    </a>
            <%
                } else {
            %>
                    <a href="<%= request.getContextPath() %>/login" class="modern-login">
                        Login
                    </a>

                    <a href="<%= request.getContextPath() %>/register" class="modern-btn lime">
                        Register
                    </a>
            <%
                }
            %>
        </div>

    </div>
</header>