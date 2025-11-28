<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập hệ thống</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            overflow: hidden;
            width: 100%;
            max-width: 400px;
        }
        .card-header {
            background-color: #fff;
            border-bottom: none;
            padding-top: 30px;
            text-align: center;
        }
        .form-control:focus {
            box-shadow: none;
            border-color: #667eea;
        }
        .btn-login {
            background: #667eea;
            border: none;
            padding: 10px;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-login:hover {
            background: #764ba2;
        }
    </style>
</head>
<body>

    <div class="card login-card p-4">
        <div class="card-header">
            <h3 class="fw-bold text-primary"><i class="fa-solid fa-right-to-bracket"></i> Đăng Nhập</h3>
            <p class="text-muted small">Chào mừng bạn quay trở lại!</p>
        </div>
        <div class="card-body">
            
            <c:if test="${not empty alert}">
                <div class="alert alert-danger alert-dismissible fade show text-center py-2" style="font-size: 0.9rem;">
                    <i class="fa-solid fa-circle-exclamation"></i> ${alert}
                    <button type="button" class="btn-close small" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <form action="<c:url value='/login'/>" method="post">
                <div class="mb-3">
                    <label class="form-label fw-bold small text-secondary">Tên đăng nhập</label>
                    <div class="input-group">
                        <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-user text-muted"></i></span>
                        <input type="text" class="form-control border-start-0 bg-light" name="username" placeholder="Nhập username..." required autofocus>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold small text-secondary">Mật khẩu</label>
                    <div class="input-group">
                        <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-lock text-muted"></i></span>
                        <input type="password" class="form-control border-start-0 bg-light" name="password" placeholder="Nhập mật khẩu..." required>
                    </div>
                </div>

                <div class="d-flex justify-content-between align-items-center mb-3">
                    <div class="form-check">
                        <input type="checkbox" class="form-check-input" id="rememberMe" name="remember">
                        <label class="form-check-label small" for="rememberMe">Ghi nhớ</label>
                    </div>
                    <a href="#" class="small text-decoration-none">Quên mật khẩu?</a>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-primary btn-login text-white shadow-sm">
                        ĐĂNG NHẬP
                    </button>
                </div>
            </form>
        </div>
        <div class="card-footer bg-white text-center border-0 pb-3">
            <p class="small text-muted mb-0">Chưa có tài khoản? <a href="<c:url value='/register'/>" class="fw-bold text-primary text-decoration-none">Đăng ký ngay</a></p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>