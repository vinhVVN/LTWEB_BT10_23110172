package com.example.demo.entity;

import org.hibernate.annotations.Tables;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Product {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String title;
    private Integer quantity;
    private String description; // mapping field "desc"
    private Double price;

    @ManyToOne
    @JoinColumn(name = "user_id") // Người đăng bán
    private User user;

    @ManyToOne
    @JoinColumn(name = "category_id") // Thuộc danh mục nào
    private Category category;
}
