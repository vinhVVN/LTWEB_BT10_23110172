<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Admin - <sitemesh:write property="title"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    
    <style>
        body { background-color: #f4f6f9; }
        .sidebar {
            min-height: 100vh;
            width: 250px;
            background: linear-gradient(180deg, #343a40 0%, #212529 100%);
            color: #fff;
            position: fixed;
        }
        .sidebar a { color: #cfd8dc; text-decoration: none; padding: 12px 20px; display: block; transition: 0.3s; }
        .sidebar a:hover, .sidebar a.active { background: #495057; color: #fff; border-left: 4px solid #0d6efd; }
        .main-content { margin-left: 250px; padding: 20px; }
        .card { border: none; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
    </style>
    <sitemesh:write property="head"/>
</head>
<body>
	<jsp:include page="/WEB-INF/views/common/header.jsp"/>
    <div class="sidebar d-flex flex-column p-3">
        <h4 class="text-center py-3 border-bottom"><i class="fa-solid fa-user-shield"></i> Admin Panel</h4>
        <ul class="list-unstyled mt-3">
            <li><a href="<c:url value='/admin/home'/>"><i class="fa-solid fa-gauge me-2"></i> Dashboard</a></li>
            <li><a href="<c:url value='/admin/categories'/>"><i class="fa-solid fa-layer-group me-2"></i> Quản lý Danh mục</a></li>
            <li><a href="<c:url value='/admin/videos'/>"><i class="fa-solid fa-video me-2"></i> Quản lý Video</a></li>
            <li><a href="<c:url value='/admin/profile'/>"><i class="fa-solid fa-user-gear me-2"></i> Thông tin cá nhân</a></li>
            <li class="mt-auto"><a href="<c:url value='/logout'/>" class="text-danger"><i class="fa-solid fa-right-from-bracket me-2"></i> Đăng xuất</a></li>
        </ul>
    </div>

    <div class="main-content">
        <nav class="navbar navbar-light bg-white rounded shadow-sm mb-4 px-4">
            <span class="navbar-brand mb-0 h1">Quản lý hệ thống</span>
            <div class="d-flex align-items-center">
                 <c:if test="${sessionScope.account != null}">
                    <span class="me-2 fw-bold text-secondary">Hi, ${sessionScope.account.fullname}</span>
                    <c:if test="${sessionScope.account.images != null}">
                        <img src="<c:url value='/upload/user/${sessionScope.account.images}'/>" class="rounded-circle border" width="40" height="40">
                    </c:if>
                </c:if>
            </div>
        </nav>

        <sitemesh:write property="body"/>
    </div>
	
	<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
	
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function previewImage(input, previewId) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    document.getElementById(previewId).src = e.target.result;
                    document.getElementById(previewId).style.display = 'block';
                }
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</body>
</html>