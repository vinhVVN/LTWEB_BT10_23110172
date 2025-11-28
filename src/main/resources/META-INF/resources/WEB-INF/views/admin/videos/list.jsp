<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<title>Quản lý Video</title>

<div class="card">
    <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
        <h5 class="mb-0 fw-bold text-success"><i class="fa-solid fa-video"></i> Danh sách Video</h5>
        <a href="<c:url value='/admin/videos/add'/>" class="btn btn-success btn-sm rounded-pill px-3">
            <i class="fa-solid fa-plus"></i> Thêm Video
        </a>
    </div>
    <div class="card-body">
        <c:if test="${not empty message}">
            <div class="alert alert-info alert-dismissible fade show">
                ${message} <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <form action="<c:url value='/admin/videos'/>" method="get" class="row g-2 mb-3 justify-content-end">
            <div class="col-auto">
                <input type="text" name="keyword" class="form-control form-control-sm" placeholder="Tìm tiêu đề..." value="${keyword}">
            </div>
            <div class="col-auto">
                <button class="btn btn-outline-success btn-sm"><i class="fa-solid fa-search"></i></button>
            </div>
        </form>

        <table class="table table-hover align-middle">
            <thead class="table-light">
                <tr>
                    <th width="15%">Poster</th>
                    <th>Thông tin Video</th>
                    <th>Danh mục</th>
                    <th class="text-center">Trạng thái</th>
                    <th class="text-center" width="12%">Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${videos}" var="video">
                    <tr>
                        <td>
                            <c:if test="${video.poster != null}">
                                <img src="<c:url value='/upload/video/${video.poster}'/>" class="rounded shadow-sm w-100" style="height: 80px; object-fit: cover;">
                            </c:if>
                        </td>
                        <td>
                            <h6 class="mb-1 fw-bold text-dark">${video.title}</h6>
                            <small class="text-muted"><i class="fa-solid fa-eye"></i> ${video.views} lượt xem</small>
                        </td>
                        <td>
                            <span class="badge bg-light text-dark border">${video.category.categoryName}</span>
                        </td>
                        <td class="text-center">
                            <c:if test="${video.active}">
                                <span class="badge bg-success">Hoạt động</span>
                            </c:if>
                            <c:if test="${!video.active}">
                                <span class="badge bg-secondary">Ẩn</span>
                            </c:if>
                        </td>
                        <td class="text-center">
                            <a href="<c:url value='/admin/videos/edit/${video.videoId}'/>" class="btn btn-outline-primary btn-sm me-1"><i class="fa-solid fa-pen"></i></a>
                            <a href="<c:url value='/admin/videos/delete/${video.videoId}'/>" onclick="return confirm('Xóa video này?')" class="btn btn-outline-danger btn-sm"><i class="fa-solid fa-trash"></i></a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>