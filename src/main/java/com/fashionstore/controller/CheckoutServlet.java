package com.fashionstore.controller;

import java.io.IOException;
import java.util.List;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.dao.OrderDAO;
import com.fashionstore.dao.ProductSizeDAO;
import com.fashionstore.dao.impl.CartDAOImpl;
import com.fashionstore.dao.impl.OrderDAOImpl;
import com.fashionstore.dao.impl.ProductSizeDAOImpl;
import com.fashionstore.model.Cart;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.Order;
import com.fashionstore.model.OrderItem;
import com.fashionstore.model.ProductSize;
import com.fashionstore.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;
    private OrderDAO orderDAO;
    private ProductSizeDAO productSizeDAO;
    

    @Override
    public void init() throws ServletException {
        cartDAO = new CartDAOImpl();
        orderDAO = new OrderDAOImpl();
        productSizeDAO = new ProductSizeDAOImpl();
    }

    private User getLoggedInUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);

        if (session == null) {
            return null;
        }

        return (User) session.getAttribute("loggedInUser");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	

        User loggedInUser = getLoggedInUser(request);

        if (loggedInUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = loggedInUser.getUserId();

        Cart cart = cartDAO.getCartByUserId(userId);

        if (cart == null) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        List<CartItem> cartItems = cartDAO.getCartItems(cart.getCartId());

        if (cartItems == null || cartItems.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        double totalAmount = 0;

        for (CartItem item : cartItems) {
            totalAmount += item.getSubtotal();
        }

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("totalAmount", totalAmount);

        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/checkout.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User loggedInUser = getLoggedInUser(request);

        if (loggedInUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = loggedInUser.getUserId();

        String deliveryAddress = request.getParameter("deliveryAddress");
        String paymentMethod = request.getParameter("paymentMethod");
        String paymentId = (String)
        		request.getSession().getAttribute("paymentId");
        Cart cart = cartDAO.getCartByUserId(userId);

        if (cart == null) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        List<CartItem> cartItems = cartDAO.getCartItems(cart.getCartId());

        if (cartItems == null || cartItems.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        double totalAmount = 0;

        for (CartItem item : cartItems) {
            totalAmount += item.getSubtotal();
        }

        // Check stock again before placing the order
        for (CartItem item : cartItems) {
            ProductSize productSize = productSizeDAO.getProductSize(
                    item.getProductId(),
                    item.getSizeLabel()
            );

            if (productSize == null || productSize.getStockQuantity() < item.getQuantity()) {
                response.sendRedirect(request.getContextPath() + "/cart?error=stock");
                return;
            }
        }

        Order order = new Order();
        order.setUserId(userId);
        order.setTotalAmount(totalAmount);
        order.setPaymentMethod(paymentMethod);
        order.setOrderStatus("PLACED");
        order.setDeliveryAddress(deliveryAddress);

        int orderId = orderDAO.createOrder(order);

        if (orderId > 0) {

            for (CartItem cartItem : cartItems) {

                OrderItem orderItem = new OrderItem();

                orderItem.setOrderId(orderId);
                orderItem.setProductId(cartItem.getProductId());
                orderItem.setProductName(cartItem.getProductName());
                orderItem.setQuantity(cartItem.getQuantity());
                orderItem.setUnitPrice(cartItem.getUnitPrice());
                orderItem.setSubtotal(cartItem.getSubtotal());
                orderItem.setSizeLabel(cartItem.getSizeLabel());

                orderDAO.addOrderItem(orderItem);

                ProductSize productSize = productSizeDAO.getProductSize(
                        cartItem.getProductId(),
                        cartItem.getSizeLabel()
                );

                int updatedStock = productSize.getStockQuantity() - cartItem.getQuantity();

                productSizeDAO.updateStock(productSize.getProductSizeId(), updatedStock);
            }

            cartDAO.clearCart(cart.getCartId());
            String paymentId = request.getParameter("paymentId");
            order.setRazorpayPaymentId(paymentId);
            response.sendRedirect(request.getContextPath() + "/order-success?orderId=" + orderId);
        } else {
            response.sendRedirect(request.getContextPath() + "/checkout");
        }
    }
}
