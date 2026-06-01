package com.fashionstore.dao;

import java.util.List;
import com.fashionstore.model.ProductSize;

public interface ProductSizeDAO {

    List<ProductSize> getSizesByProductId(int productId);

    ProductSize getProductSizeById(int productSizeId);

    ProductSize getProductSize(int productId, String sizeLabel);

    boolean addProductSize(ProductSize productSize);

    boolean updateProductSize(ProductSize productSize);

    boolean updateStock(int productSizeId, int stockQuantity);

    boolean deleteProductSize(int productSizeId);
}