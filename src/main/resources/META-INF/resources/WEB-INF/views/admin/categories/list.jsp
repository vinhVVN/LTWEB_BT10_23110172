<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<title>Quản lý Danh mục</title>

<div class="card">
    <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
        <h5 class="mb-0 fw-bold text-primary"><i class="fa-solid fa-list"></i> Danh sách Danh mục</h5>
        <a href="<c:url value='/admin/categories/add'/>" class="btn btn-primary btn-sm rounded-pill px-3">
            <i class="fa-solid fa-plus"></i> Thêm mới
        </a>
    </div>
    <div class="card-body">
        <c:if test="${not empty message}">
            <div class="alert alert-success alert-dismissible fade show">
                ${message} <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <form action="<c:url value='/admin/categories'/>" method="get" class="row g-2 mb-3 justify-content-end">
            <div class="col-auto">
                <input type="text" name="keyword" class="form-control form-control-sm" placeholder="Tìm kiếm..." value="${keyword}">
            </div>
            <div class="col-auto">
                <button class="btn btn-outline-secondary btn-sm"><i class="fa-solid fa-search"></i></button>
            </div>
        </form>

        <table class="table table-hover align-middle">
            <thead class="table-light">
                <tr>
                    <th class="text-center" width="5%">ID</th>
                    <th width="15%">Hình ảnh</th>
                    <th>Tên danh mục</th>
                    <th class="text-center" width="15%">Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${categories}" var="cate">
                    <tr>
                        <td class="text-center fw-bold text-secondary">${cate.categoryId}</td>
                        <td>
                            <c:if test="${cate.images != null}">
                                <img src="<c:url value='/upload/category/${cate.images}'/>" class="rounded shadow-sm" width="60" height="60" style="object-fit: cover;">
                            </c:if>
                            <c:if test="${cate.images == null}">
                                <span class="badge bg-secondary">No Image</span>
                            </c:if>
                        </td>
                        <td class="fw-medium">${cate.categoryName}</td>
                        <td class="text-center">
                            <a href="<c:url value='/admin/categories/edit/${cate.categoryId}'/>" class="btn btn-outline-warning btn-sm me-1" title="Sửa">
                                <i class="fa-solid fa-pen"></i>
                            </a>
                            <a href="<c:url value='/admin/categories/delete/${cate.categoryId}'/>" 
                               class="btn btn-outline-danger btn-sm" 
                               onclick="return confirm('Bạn có chắc muốn xóa danh mục này?')" title="Xóa">
                                <i class="fa-solid fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>