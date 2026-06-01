<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Order" %>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders - FashionStore</title>

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/my-orders.css">
</head>
<body>

    <jsp:include page="partials/header.jsp" />

    <main class="container my-orders-wrapper">

        <h1 class="page-title">My Orders</h1>

        <%
            if (orders != null && !orders.isEmpty()) {
        %>

            <div class="orders-list">

                <%
                    for (Order order : orders) {
                %>
                        <div class="order-card">

                            <div class="order-card-header">
                                <div>
                                    <h3>Order #<%= order.getOrderId() %></h3>
                                    <p><%= order.getOrderDate() %></p>
                                </div>

                                <span class="order-status">
                                    <%= order.getOrderStatus() %>
                                </span>
                            </div>

                            <div class="order-card-body">

                                <div class="order-info">
                                    <span>Total Amount</span>
                                    <strong>₹<%= order.getTotalAmount() %></strong>
                                </div>

                                <div class="order-info">
                                    <span>Payment Method</span>
                                    <strong><%= order.getPaymentMethod() %></strong>
                                </div>

                                <div class="order-info">
                                    <span>Delivery Address</span>
                                    <strong><%= order.getDeliveryAddress() %></strong>
                                </div>

                            </div>

                            <div class="order-card-actions">
                                <a href="<%= request.getContextPath() %>/order-details?orderId=<%= order.getOrderId() %>"
                                   class="btn-outline">
                                    View Details
                                </a>
                            </div>

                        </div>
                <%
                    }
                %>

            </div>

        <%
            } else {
        %>

            <div class="empty-orders">
                <h3>No orders found</h3>
                <p>You have not placed any orders yet.</p>

                <a href="<%= request.getContextPath() %>/products" class="btn-primary">
                    Shop Products
                </a>
            </div>

        <%
            }
        %>

    </main>

    <jsp:include page="partials/footer.jsp" />

</body>
</html>