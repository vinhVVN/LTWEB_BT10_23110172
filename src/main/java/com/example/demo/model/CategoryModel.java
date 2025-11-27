package com.example.demo.model;

import org.hibernate.validator.constraints.Length;

import jakarta.validation.constraints.NotEmpty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class CategoryModel {

	private Long categoryId;
	// validate
	@NotEmpty
	@Length(min = 5)
	private String name;

	private Boolean isEdit = false;

}
