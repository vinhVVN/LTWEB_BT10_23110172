package com.example.demo.controller.admin;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.example.demo.service.CategoryService;
import com.example.demo.service.UserService;
import com.example.demo.service.VideoService;

@Controller
@RequestMapping("/admin")
public class HomeController {
	
	@Autowired
    CategoryService categoryService;

    @Autowired
    VideoService videoService;

    @Autowired
    UserService userService; // Giả sử bạn có service này

    @GetMapping("/home")
    public String index(ModelMap model) {
        // Lấy số liệu thống kê (Giả sử các service có hàm count hoặc findAll().size())
        // Nếu dùng JpaRepository thì có sẵn hàm count()
        long countCategories = categoryService.findAll().size(); 
        long countVideos = videoService.findAll().size();
        
        // Giả sử lấy số user (nếu chưa có hàm count thì tạm thời để số cứng hoặc gọi list.size())
        long countUsers = 15; // userService.count();
        
        // Tính tổng lượt xem (Giả lập hoặc query sum từ DB)
        long totalViews = 12500; 

        model.addAttribute("countCategories", countCategories);
        model.addAttribute("countVideos", countVideos);
        model.addAttribute("countUsers", countUsers);
        model.addAttribute("totalViews", totalViews);

        return "views/admin/home";
    }
	
}
