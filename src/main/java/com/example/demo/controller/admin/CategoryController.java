package com.example.demo.controller.admin;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.example.demo.entity.Category;
import com.example.demo.entity.Video;
import com.example.demo.model.CategoryModel;
import com.example.demo.model.VideoModel;
import com.example.demo.service.CategoryService;

import jakarta.servlet.ServletContext;
import jakarta.validation.Valid;

@Controller
@RequestMapping("/admin/categories")
public class CategoryController {
	
	@Autowired
	CategoryService categoryService;
	
	@Autowired
	ServletContext application; // lấy đường dẫn thực tế để lưu file
	
	@GetMapping("")
	public String list(ModelMap model, @RequestParam(name="keyword", required = false) String keyword) {
		List<Category> list;
		if (StringUtils.hasText(keyword)){
			list = categoryService.findByCategoryNameContaining(keyword);
		}
		else {
			list = categoryService.findAll();
		}
		model.addAttribute("categories", list);
		model.addAttribute("keyword", keyword);
		return "views/admin/categories/list";
		
	}
	
	@GetMapping("add")
	public String add(ModelMap model) {
		CategoryModel cateModel = new CategoryModel();
		cateModel.setIsEdit(false);
		model.addAttribute(cateModel);
		return "views/admin/categories/addOrEdit";
		
	}
	
	@GetMapping("/edit/{id}")
    public ModelAndView edit(ModelMap model, @PathVariable("id") int id) {
    	Optional<Category> optCate = categoryService.findById(id);
        
        if (optCate.isPresent()) { // Kiểm tra xem có dữ liệu không
            Category category = optCate.get(); // Lấy đối tượng thật ra
            
            CategoryModel cateModel = new CategoryModel();
            BeanUtils.copyProperties(category, cateModel);
            cateModel.setIsEdit(true);


            model.addAttribute("category", cateModel);
            return new ModelAndView("views/admin/categories/addOrEdit", model);
        }
        
        model.addAttribute("message", "Category not found!");
        return new ModelAndView("redirect:/admin/categories", model);
    }
	
	// Xử lý Lưu (Thêm mới hoặc Cập nhật)
    @PostMapping("/saveOrUpdate")
    public ModelAndView saveOrUpdate(ModelMap model, 
                                     @Valid @ModelAttribute("category") CategoryModel cateModel, 
                                     BindingResult result) {
        if (result.hasErrors()) {
            return new ModelAndView("views/admin/categories/addOrEdit");
        }

        Category entity = new Category();
        // Copy dữ liệu từ Model sang Entity
        BeanUtils.copyProperties(cateModel, entity);

        // Xử lý Upload File
        if (!cateModel.getImageFile().isEmpty()) {
            try {
                String fileName = cateModel.getImageFile().getOriginalFilename();
                String uploadDir = System.getProperty("user.dir") + "/upload/category/";
                Path uploadPath = Paths.get(uploadDir);
                
                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }
                
                // Lưu file vật lý
                try (var inputStream = cateModel.getImageFile().getInputStream()) {
                    Files.copy(inputStream, uploadPath.resolve(fileName), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
                }
                entity.setImages(fileName);
            } catch (Exception e) {
                e.printStackTrace();
                model.addAttribute("message", "Error uploading file: " + e.getMessage());
            }
        } else {
            // Nếu edit mà không chọn ảnh mới -> giữ ảnh cũ
            if (cateModel.getIsEdit() != null && cateModel.getIsEdit()) {
                Category category = categoryService.findById(cateModel.getCategoryId()).orElse(null);
                
                if (category != null) {
                	entity.setImages(category.getImages());
                }
                
            }
        }
        
        
        categoryService.save(entity);
        boolean isEdit = cateModel.getIsEdit() != null && cateModel.getIsEdit();
        String message = isEdit ? "Updated successfully!" : "Saved successfully!";
        model.addAttribute("message", message);
        
        
        return new ModelAndView("redirect:/admin/categories", model);
    }
    
    @GetMapping("/delete/{id}")
    public ModelAndView delete(ModelMap model, @PathVariable("id") int id) {
        try {
            categoryService.deleteById(id);
            model.addAttribute("message", "Deleted successfully!");
        } catch (Exception e) {
            model.addAttribute("message", "Error deleting: " + e.getMessage());
        }
        return new ModelAndView("redirect:/admin/categories", model);
    }
	
}
