<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.CartItem" %>

<%
    List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
    Double totalAmount = (Double) request.getAttribute("totalAmount");

    if (totalAmount == null) {
        totalAmount = 0.0;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout - FashionStore</title>

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/checkout.css">
</head>
<script>
    var totalAmount = <%= totalAmount %>;
</script>
<script src="https://checkout.razorpay.com/v1/checkout.js"></script>
<script>
function payNow() {

    var options = {
        "key": "rzp_test_SoZfNZTln4es1D",
        "amount": totalAmount * 100,
        "currency": "INR",
        "name": "FashionStore",
        "description": "FashionStore Payment",
        "image": "https://cdn-icons-png.flaticon.com/512/3081/3081559.png",

        "handler": function (response) {

            alert("Payment Successful!");

            const paymentId = response.razorpay_payment_id;

            window.location.href =
                "checkout?paymentId=" + paymentId;
        },

        "prefill": {
            "name": "FashionStore User",
            "email": "user@gmail.com",
            "contact": "9999999999"
        },

        "theme": {
            "color": "#0f172a"
        }
    };

    var rzp1 = new Razorpay(options);
    rzp1.open();
}
</script>
<body>

    <jsp:include page="partials/header.jsp" />

    <main class="container checkout-wrapper">

        <h1 class="page-title">Checkout</h1>

        <div class="checkout-layout">

            <section class="checkout-form-box">
                <h3>Delivery Details</h3>

                <form action="<%= request.getContextPath() %>/checkout" method="post">

                    <div class="form-group">
                        <label>Delivery Address</label>
                        <textarea name="deliveryAddress" required placeholder="Enter your full delivery address"></textarea>
                    </div>

                    <div class="form-group">
                        <label>Payment Method</label>
                        <select name="paymentMethod" required>
                            <option value="COD">Cash on Delivery</option>
                            <option value="UPI">UPI</option>
                            <option value="CARD">Card</option>
                        </select>
                    </div>

                   <button type="button" class="checkout-btn" onclick="payNow()">
    Proceed to Payment
</button>

                    <a href="<%= request.getContextPath() %>/cart" class="btn-outline back-btn">
                        Back to Cart
                    </a>

                </form>
            </section>

            <aside class="checkout-summary">
                <h3>Order Summary</h3>

                <%
                    if (cartItems != null && !cartItems.isEmpty()) {
                        for (CartItem item : cartItems) {
                %>
                            <div class="summary-item">
                                <div>
                                    <h4><%= item.getProductName() %></h4>
                                    <p>Size: <%= item.getSizeLabel() %> | Qty: <%= item.getQuantity() %></p>
                                </div>
                                <strong>₹<%= item.getSubtotal() %></strong>
                            </div>
                <%
                        }
                    }
                %>

                <div class="summary-total">
                    <span>Total Amount</span>
                    <strong>₹<%= totalAmount %></strong>
                </div>
            </aside>

        </div>

    </main>

    <jsp:include page="partials/footer.jsp" />

</body>
</html>