package com.example.demo.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Sort;
import org.springframework.graphql.data.method.annotation.Argument;
import org.springframework.graphql.data.method.annotation.MutationMapping;
import org.springframework.graphql.data.method.annotation.QueryMapping;
import org.springframework.stereotype.Controller;

import com.example.demo.entity.Category;
import com.example.demo.entity.Product;
import com.example.demo.entity.User;
import com.example.demo.repository.CategoryRepository;
import com.example.demo.repository.ProductRepository;
import com.example.demo.repository.UserRepository;

@Controller
public class ShopGraphQLController {

    @Autowired private ProductRepository productRepo;
    @Autowired private CategoryRepository categoryRepo;
    @Autowired private UserRepository userRepo;

    // --- QUERY ---

    // 1. Hiển thị tất cả product có price từ thấp đến cao
    @QueryMapping
    public List<Product> getAllProductsSorted() {
        return productRepo.findAll(Sort.by(Sort.Direction.ASC, "price"));
    }

    // 2. Lấy tất cả product của 01 category
    @QueryMapping
    public List<Product> getProductsByCategory(@Argument Long categoryId) {
        return productRepo.findByCategoryId(categoryId);
    }
    
    @QueryMapping
    public List<Category> getAllCategories() { return categoryRepo.findAll(); }

    // --- MUTATION ---

    @MutationMapping
    public Product createProduct(@Argument String title, @Argument Double price, 
                                 @Argument Integer quantity, @Argument String description,
                                 @Argument Long categoryId, @Argument Long userId) {
        Product p = new Product();
        p.setTitle(title);
        p.setPrice(price);
        p.setQuantity(quantity);
        p.setDescription(description);
        
        // Gán quan hệ
        Category cat = categoryRepo.findById(categoryId).orElse(null);
        User user = userRepo.findById(userId).orElse(null);
        p.setCategory(cat);
        p.setUser(user);
        
        return productRepo.save(p);
    }
    
    @MutationMapping
    public String deleteProduct(@Argument Long id) {
        productRepo.deleteById(id);
        return "Deleted successfully product id: " + id;
    }
    
    // Bạn có thể viết thêm CRUD cho User và Category tương tự
}
