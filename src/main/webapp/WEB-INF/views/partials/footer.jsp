<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<footer class="modern-footer">
    <div class="modern-footer-inner">

        <div class="footer-brand">
            <a href="<%= request.getContextPath() %>/home" class="brand-logo footer-logo">
                <span class="brand-icon">F</span>
                <span>FashionStore</span>
            </a>

            <p>
                Discover stylish clothing, footwear, and accessories for your everyday fashion needs.
            </p>
        </div>

        <div class="footer-links">
            <h4>Quick Links</h4>
            <a href="<%= request.getContextPath() %>/home">Home</a>
            <a href="<%= request.getContextPath() %>/products">Products</a>
            <a href="<%= request.getContextPath() %>/cart">Cart</a>
            <a href="<%= request.getContextPath() %>/my-orders">My Orders</a>
        </div>

        <div class="footer-links">
            <h4>Account</h4>
            <a href="<%= request.getContextPath() %>/login">Login</a>
            <a href="<%= request.getContextPath() %>/register">Register</a>
            <a href="<%= request.getContextPath() %>/profile">Profile</a>
        </div>

    </div>

    <div class="footer-bottom">
        <p>&copy; 2026 FashionStore. All rights reserved.</p>
    </div>
</footer>