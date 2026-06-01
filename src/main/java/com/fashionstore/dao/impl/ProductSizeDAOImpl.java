package com.fashionstore.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.fashionstore.dao.ProductSizeDAO;
import com.fashionstore.model.ProductSize;
import com.fashionstore.util.DBConnection;

public class ProductSizeDAOImpl implements ProductSizeDAO {

    private ProductSize mapProductSize(ResultSet rs) throws Exception {
        ProductSize productSize = new ProductSize();

        productSize.setProductSizeId(rs.getInt("product_size_id"));
        productSize.setProductId(rs.getInt("product_id"));
        productSize.setSizeLabel(rs.getString("size_label"));
        productSize.setStockQuantity(rs.getInt("stock_quantity"));
        productSize.setSkuCode(rs.getString("sku_code"));
        productSize.setAvailable(rs.getBoolean("is_available"));

        return productSize;
    }

    @Override
    public List<ProductSize> getSizesByProductId(int productId) {
        List<ProductSize> sizes = new ArrayList<>();
        String sql = "SELECT * FROM product_sizes WHERE product_id = ? AND is_available = true";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                sizes.add(mapProductSize(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return sizes;
    }

    @Override
    public ProductSize getProductSizeById(int productSizeId) {
        String sql = "SELECT * FROM product_sizes WHERE product_size_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, productSizeId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapProductSize(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public ProductSize getProductSize(int productId, String sizeLabel) {
        String sql = "SELECT * FROM product_sizes WHERE product_id = ? AND size_label = ? AND is_available = true";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, productId);
            ps.setString(2, sizeLabel);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapProductSize(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public boolean addProductSize(ProductSize productSize) {
        String sql = "INSERT INTO product_sizes(product_id, size_label, stock_quantity, sku_code, is_available) VALUES (?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, productSize.getProductId());
            ps.setString(2, productSize.getSizeLabel());
            ps.setInt(3, productSize.getStockQuantity());
            ps.setString(4, productSize.getSkuCode());
            ps.setBoolean(5, productSize.isAvailable());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean updateProductSize(ProductSize productSize) {
        String sql = "UPDATE product_sizes SET product_id = ?, size_label = ?, stock_quantity = ?, sku_code = ?, is_available = ? WHERE product_size_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, productSize.getProductId());
            ps.setString(2, productSize.getSizeLabel());
            ps.setInt(3, productSize.getStockQuantity());
            ps.setString(4, productSize.getSkuCode());
            ps.setBoolean(5, productSize.isAvailable());
            ps.setInt(6, productSize.getProductSizeId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean updateStock(int productSizeId, int stockQuantity) {
        String sql = "UPDATE product_sizes SET stock_quantity = ? WHERE product_size_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, stockQuantity);
            ps.setInt(2, productSizeId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean deleteProductSize(int productSizeId) {
        String sql = "UPDATE product_sizes SET is_available = false WHERE product_size_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, productSizeId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}