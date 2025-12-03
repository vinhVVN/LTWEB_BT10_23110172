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

import com.example.demo.entity.Category;
import com.example.demo.model.CategoryModel;
import com.example.demo.service.CategoryService;

import jakarta.validation.Valid;

@Controller
@RequestMapping("/admin/categories")
public class CategoryController {

    @Autowired
    CategoryService categoryService;

    // Hiển thị danh sách
    @GetMapping("")
    public String list(ModelMap model, @RequestParam(name = "keyword", required = false) String keyword) {
        List<Category> list;
        if (StringUtils.hasText(keyword)) {
            list = categoryService.findByCategoryNameContaining(keyword);
        } else {
            list = categoryService.findAll();
        }
        // Đẩy dữ liệu ra view
        model.addAttribute("categories", list);
        model.addAttribute("keyword", keyword);
        
        // Trả về file: templates/views/admin/categories/list.html
        return "views/admin/categories/list";
    }

    // Form thêm mới
    @GetMapping("/add")
    public String add(ModelMap model) {
        CategoryModel cateModel = new CategoryModel();
        cateModel.setIsEdit(false);
        // QUAN TRỌNG: Đặt tên attribute là "category" để khớp với th:object="${category}" bên view addOrEdit
        model.addAttribute("category", cateModel);
        return "views/admin/categories/addOrEdit";
    }

    // Form chỉnh sửa
    @GetMapping("/edit/{id}")
    public String edit(ModelMap model, @PathVariable("id") int id) {
        Optional<Category> optCate = categoryService.findById(id);
        if (optCate.isPresent()) {
            Category category = optCate.get();
            CategoryModel cateModel = new CategoryModel();
            BeanUtils.copyProperties(category, cateModel);
            cateModel.setIsEdit(true);
            
            model.addAttribute("category", cateModel);
            return "views/admin/categories/addOrEdit";
        }
        model.addAttribute("message", "Không tìm thấy danh mục!");
        return "redirect:/admin/categories";
    }

    // Lưu dữ liệu (Thêm hoặc Sửa)
    @PostMapping("/saveOrUpdate")
    public String saveOrUpdate(ModelMap model,
                               @Valid @ModelAttribute("category") CategoryModel cateModel,
                               BindingResult result) {
        if (result.hasErrors()) {
            return "views/admin/categories/addOrEdit";
        }

        Category entity = new Category();
        BeanUtils.copyProperties(cateModel, entity);

        // Xử lý upload ảnh
        if (cateModel.getImageFile() != null && !cateModel.getImageFile().isEmpty()) {
            try {
                String fileName = cateModel.getImageFile().getOriginalFilename();
                // Lưu vào thư mục gốc dự án/upload/category
                String uploadDir = "upload/category/";
                Path uploadPath = Paths.get(uploadDir);
                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }
                try (var inputStream = cateModel.getImageFile().getInputStream()) {
                    Files.copy(inputStream, uploadPath.resolve(fileName), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
                }
                entity.setImages(fileName);
            } catch (Exception e) {
                e.printStackTrace();
                model.addAttribute("message", "Lỗi upload file: " + e.getMessage());
                return "views/admin/categories/addOrEdit";
            }
        } else {
            // Giữ ảnh cũ nếu đang sửa và không chọn ảnh mới
            if (cateModel.getIsEdit() == Boolean.TRUE) {
                Category oldCategory = categoryService.findById(cateModel.getCategoryId()).orElse(null);
                if (oldCategory != null) {
                    entity.setImages(oldCategory.getImages());
                }
            }
        }

        categoryService.save(entity);
        return "redirect:/admin/categories";
    }

    // Xóa danh mục
    @GetMapping("/delete/{id}")
    public String delete(ModelMap model, @PathVariable("id") int id) {
        try {
            categoryService.deleteById(id);
            model.addAttribute("message", "Xóa thành công!");
        } catch (Exception e) {
            model.addAttribute("message", "Lỗi khi xóa: " + e.getMessage());
        }
        return "redirect:/admin/categories";
    }
}