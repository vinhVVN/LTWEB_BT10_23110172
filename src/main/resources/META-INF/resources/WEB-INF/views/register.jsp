<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    
    <style>
        body {
            background: linear-gradient(135deg, #89f7fe 0%, #66a6ff 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .register-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            overflow: hidden;
            width: 100%;
            max-width: 500px;
        }
        .card-header {
            background-color: #fff;
            border-bottom: none;
            padding-top: 25px;
            text-align: center;
        }
        .form-control:focus {
            box-shadow: none;
            border-color: #66a6ff;
        }
        .btn-register {
            background: #007bff;
            border: none;
            padding: 10px;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-register:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

    <div class="card register-card p-4">
        <div class="card-header">
            <h3 class="fw-bold text-primary"><i class="fa-solid fa-user-plus"></i> Đăng Ký</h3>
            <p class="text-muted small">Tạo tài khoản mới để trải nghiệm dịch vụ</p>
        </div>
        <div class="card-body">
            
            <c:if test="${not empty alert}">
                <div class="alert alert-danger alert-dismissible fade show text-center py-2" style="font-size: 0.9rem;">
                    <i class="fa-solid fa-triangle-exclamation"></i> ${alert}
                    <button type="button" class="btn-close small" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <form action="<c:url value='/register'/>" method="post">
                
                <div class="mb-3">
                    <label class="form-label fw-bold small text-secondary">Tên đăng nhập <span class="text-danger">*</span></label>
                    <div class="input-group">
                        <span class="input-group-text bg-light"><i class="fa-solid fa-user text-muted"></i></span>
                        <input type="text" class="form-control bg-light" name="username" placeholder="Chọn tên đăng nhập..." required>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold small text-secondary">Mật khẩu <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text bg-light"><i class="fa-solid fa-lock text-muted"></i></span>
                            <input type="password" class="form-control bg-light" name="password" placeholder="Nhập mật khẩu..." required>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold small text-secondary">Số điện thoại</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light"><i class="fa-solid fa-phone text-muted"></i></span>
                            <input type="text" class="form-control bg-light" name="phone" placeholder="SĐT liên hệ...">
                        </div>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold small text-secondary">Họ và tên đầy đủ</label>
                    <div class="input-group">
                        <span class="input-group-text bg-light"><i class="fa-solid fa-id-card text-muted"></i></span>
                        <input type="text" class="form-control bg-light" name="fullname" placeholder="Nhập họ tên...">
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold small text-secondary">Email <span class="text-danger">*</span></label>
                    <div class="input-group">
                        <span class="input-group-text bg-light"><i class="fa-solid fa-envelope text-muted"></i></span>
                        <input type="email" class="form-control bg-light" name="email" placeholder="example@email.com" required>
                    </div>
                </div>

                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary btn-register text-white shadow-sm">
                        ĐĂNG KÝ TÀI KHOẢN
                    </button>
                </div>
            </form>
        </div>
        <div class="card-footer bg-white text-center border-0 pb-3">
            <p class="small text-muted mb-0">Đã có tài khoản? <a href="<c:url value='/login'/>" class="fw-bold text-primary text-decoration-none">Đăng nhập ngay</a></p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>