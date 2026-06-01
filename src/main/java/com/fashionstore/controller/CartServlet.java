package com.fashionstore.controller;

import java.io.IOException;
import java.util.List;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.ProductSizeDAO;
import com.fashionstore.dao.impl.CartDAOImpl;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.dao.impl.ProductSizeDAOImpl;
import com.fashionstore.model.Cart;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductSize;
import com.fashionstore.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;
    private ProductDAO productDAO;
    private ProductSizeDAO productSizeDAO;

    @Override
    public void init() throws ServletException {
        cartDAO = new CartDAOImpl();
        productDAO = new ProductDAOImpl();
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
            int cartId = cartDAO.createCart(userId);
            cart = new Cart();
            cart.setCartId(cartId);
            cart.setUserId(userId);
        }

        List<CartItem> cartItems = cartDAO.getCartItems(cart.getCartId());

        double totalAmount = 0;

        for (CartItem item : cartItems) {
            totalAmount += item.getSubtotal();
        }

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("totalAmount", totalAmount);

        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/cart.jsp");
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

        String action = request.getParameter("action");

        if ("update".equals(action)) {
            int cartItemId = Integer.parseInt(request.getParameter("cartItemId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            if (quantity <= 0) {
                quantity = 1;
            }

            cartDAO.updateCartItemQuantity(cartItemId, quantity);

            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        if ("remove".equals(action)) {
            int cartItemId = Integer.parseInt(request.getParameter("cartItemId"));

            cartDAO.removeCartItem(cartItemId);

            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        int userId = loggedInUser.getUserId();

        String productIdParam = request.getParameter("productId");
        String sizeLabel = request.getParameter("sizeLabel");
        String quantityParam = request.getParameter("quantity");

        if (productIdParam == null || sizeLabel == null || quantityParam == null) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }

        int productId;
        int quantity;

        try {
            productId = Integer.parseInt(productIdParam);
            quantity = Integer.parseInt(quantityParam);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }

        if (quantity <= 0) {
            quantity = 1;
        }

        Product product = productDAO.getProductById(productId);

        if (product == null) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }

        ProductSize selectedSize = productSizeDAO.getProductSize(productId, sizeLabel);

        if (selectedSize == null || selectedSize.getStockQuantity() <= 0) {
            response.sendRedirect(request.getContextPath() + "/product-details?productId=" + productId + "&error=outofstock");
            return;
        }

        Cart cart = cartDAO.getCartByUserId(userId);

        if (cart == null) {
            int cartId = cartDAO.createCart(userId);
            cart = new Cart();
            cart.setCartId(cartId);
            cart.setUserId(userId);
        }

        CartItem existingItem = cartDAO.getCartItemByProductAndSize(
                cart.getCartId(),
                productId,
                sizeLabel
        );

        int existingQuantity = 0;

        if (existingItem != null) {
            existingQuantity = existingItem.getQuantity();
        }

        int requestedTotalQuantity = existingQuantity + quantity;

        if (requestedTotalQuantity > selectedSize.getStockQuantity()) {
            response.sendRedirect(request.getContextPath() + "/product-details?productId=" + productId + "&error=stocklimit");
            return;
        }

        if (existingItem != null) {
            cartDAO.updateCartItemQuantity(existingItem.getCartItemId(), requestedTotalQuantity);
        } else {
            CartItem cartItem = new CartItem();

            cartItem.setCartId(cart.getCartId());
            cartItem.setProductId(productId);
            cartItem.setSizeLabel(sizeLabel);
            cartItem.setQuantity(quantity);
            cartItem.setUnitPrice(product.getFinalPrice());

            cartDAO.addItemToCart(cartItem);
        }

        response.sendRedirect(request.getContextPath() + "/cart");
    }
}