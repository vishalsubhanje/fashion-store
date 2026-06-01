package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.Cart;
import com.fashionstore.model.CartItem;

public interface CartDAO {

    Cart getCartByUserId(int userId);

    int createCart(int userId);

    boolean addItemToCart(CartItem cartItem);

    CartItem getCartItemByProductAndSize(int cartId, int productId, String sizeLabel);

    List<CartItem> getCartItems(int cartId);

    boolean updateCartItemQuantity(int cartItemId, int quantity);

    boolean removeCartItem(int cartItemId);

    boolean clearCart(int cartId);
}