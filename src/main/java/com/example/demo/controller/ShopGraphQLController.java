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
    @QueryMapping public List<Product> getAllProductsSorted() { return productRepo.findAll(Sort.by(Sort.Direction.ASC, "price")); }
    @QueryMapping public List<Product> getProductsByCategory(@Argument Long categoryId) { return productRepo.findByCategory_Id(categoryId); }
    @QueryMapping public Product getProductById(@Argument Long id) { return productRepo.findById(id).orElse(null); }
    
    @QueryMapping public List<Category> getAllCategories() { return categoryRepo.findAll(); }
    @QueryMapping public Category getCategoryById(@Argument Long id) { return categoryRepo.findById(id).orElse(null); }
    
    @QueryMapping public List<User> getAllUsers() { return userRepo.findAll(); }
    @QueryMapping public User getUserById(@Argument Long id) { return userRepo.findById(id).orElse(null); }

    // --- MUTATION ---

    // 1. PRODUCT
    @MutationMapping
    public Product createProduct(@Argument String title, @Argument Double price, @Argument Integer quantity, 
                                 @Argument String description, @Argument Long categoryId, @Argument Long userId) {
        Product p = new Product();
        p.setTitle(title); p.setPrice(price); p.setQuantity(quantity); p.setDescription(description);
        p.setCategory(categoryRepo.findById(categoryId).orElse(null));
        p.setUser(userRepo.findById(userId).orElse(null));
        return productRepo.save(p);
    }

    @MutationMapping
    public Product updateProduct(@Argument Long id, @Argument String title, @Argument Double price, 
                                 @Argument Integer quantity, @Argument String description, @Argument Long categoryId) {
        Product p = productRepo.findById(id).orElseThrow(() -> new RuntimeException("Product not found"));
        if(title!=null) p.setTitle(title);
        if(price!=null) p.setPrice(price);
        if(quantity!=null) p.setQuantity(quantity);
        if(description!=null) p.setDescription(description);
        if(categoryId!=null) p.setCategory(categoryRepo.findById(categoryId).orElse(null));
        return productRepo.save(p);
    }

    @MutationMapping public String deleteProduct(@Argument Long id) { productRepo.deleteById(id); return "Deleted"; }

    // 2. CATEGORY
    @MutationMapping
    public Category createCategory(@Argument String name, @Argument String images) {
        Category c = new Category();
        c.setName(name); c.setImages(images);
        return categoryRepo.save(c);
    }
    
    @MutationMapping
    public Category updateCategory(@Argument Long id, @Argument String name, @Argument String images) {
        Category c = categoryRepo.findById(id).orElseThrow(() -> new RuntimeException("Category not found"));
        if(name!=null) c.setName(name);
        if(images!=null) c.setImages(images);
        return categoryRepo.save(c);
    }
    
    @MutationMapping public String deleteCategory(@Argument Long id) { categoryRepo.deleteById(id); return "Deleted"; }

    // 3. USER (Không images)
    @MutationMapping
    public User createUser(@Argument String fullname, @Argument String email, @Argument String phone) {
        User u = new User();
        u.setFullname(fullname); u.setEmail(email); u.setPhone(phone);
        // Set password mặc định nếu cần
        return userRepo.save(u);
    }
    
    @MutationMapping
    public User updateUser(@Argument Long id, @Argument String fullname, @Argument String email, @Argument String phone) {
        User u = userRepo.findById(id).orElseThrow(() -> new RuntimeException("User not found"));
        if(fullname!=null) u.setFullname(fullname);
        if(email!=null) u.setEmail(email);
        if(phone!=null) u.setPhone(phone);
        return userRepo.save(u);
    }
    
    @MutationMapping public String deleteUser(@Argument Long id) { userRepo.deleteById(id); return "Deleted"; }
}