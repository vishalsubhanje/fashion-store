<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Order" %>
<%@ page import="com.fashionstore.model.OrderItem" %>

<%
    Order order = (Order) request.getAttribute("order");
    List<OrderItem> orderItems = (List<OrderItem>) request.getAttribute("orderItems");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Details - FashionStore</title>

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/order-details.css">
</head>
<body>

    <jsp:include page="partials/header.jsp" />

    <main class="container order-details-wrapper">

        <h1 class="page-title">Order Details</h1>

        <section class="order-summary-card">

            <div class="summary-header">
                <div>
                    <h2>Order #<%= order.getOrderId() %></h2>
                    <p>Placed on: <%= order.getOrderDate() %></p>
                </div>

                <span class="order-status">
                    <%= order.getOrderStatus() %>
                </span>
            </div>

            <div class="summary-grid">

                <div class="summary-box">
                    <span>Total Amount</span>
                    <strong>₹<%= order.getTotalAmount() %></strong>
                </div>

                <div class="summary-box">
                    <span>Payment Method</span>
                    <strong><%= order.getPaymentMethod() %></strong>
                </div>

                <div class="summary-box">
                    <span>Delivery Address</span>
                    <strong><%= order.getDeliveryAddress() %></strong>
                </div>

            </div>

        </section>

        <section class="order-items-card">

            <h2>Items in this Order</h2>

            <%
                if (orderItems != null && !orderItems.isEmpty()) {
            %>

                <div class="items-table-box">

                    <table class="items-table">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Size</th>
                                <th>Quantity</th>
                                <th>Unit Price</th>
                                <th>Subtotal</th>
                            </tr>
                        </thead>

                        <tbody>
                            <%
                                for (OrderItem item : orderItems) {
                            %>
                                    <tr>
                                        <td><%= item.getProductName() %></td>
                                        <td><%= item.getSizeLabel() %></td>
                                        <td><%= item.getQuantity() %></td>
                                        <td>₹<%= item.getUnitPrice() %></td>
                                        <td>₹<%= item.getSubtotal() %></td>
                                    </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>

                </div>

            <%
                } else {
            %>

                <div class="empty-items">
                    <p>No items found for this order.</p>
                </div>

            <%
                }
            %>

        </section>

        <div class="details-actions">
            <a href="<%= request.getContextPath() %>/my-orders" class="btn-outline">
                Back to My Orders
            </a>

            <a href="<%= request.getContextPath() %>/products" class="btn-primary">
                Continue Shopping
            </a>
        </div>

    </main>

    <jsp:include page="partials/footer.jsp" />

</body>
</html>