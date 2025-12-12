package com.example.demo.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import java.io.IOException;
import java.nio.file.*;
import java.util.*;

@RestController
@RequestMapping("/api/upload")
public class FileRestController {

    // Thư mục lưu file (khớp với cấu hình WebMvcConfig của bạn)
    private static final String UPLOAD_DIR = "upload/";

    @PostMapping
    public ResponseEntity<Map<String, String>> uploadFile(@RequestParam("file") MultipartFile file) {
        Map<String, String> response = new HashMap<>();
        try {
            if (file.isEmpty()) {
                response.put("error", "File trống!");
                return ResponseEntity.badRequest().body(response);
            }

            // Tạo tên file duy nhất để tránh trùng
            String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
            Path path = Paths.get(UPLOAD_DIR + fileName);
            
            // Đảm bảo thư mục tồn tại
            Files.createDirectories(path.getParent());
            
            // Lưu file
            Files.write(path, file.getBytes());

            // Trả về tên file cho Client
            response.put("fileName", fileName);
            response.put("url", "/upload/" + fileName); // Đường dẫn xem ảnh
            return ResponseEntity.ok(response);

        } catch (IOException e) {
            e.printStackTrace();
            response.put("error", "Lỗi upload: " + e.getMessage());
            return ResponseEntity.internalServerError().body(response);
        }
    }
}