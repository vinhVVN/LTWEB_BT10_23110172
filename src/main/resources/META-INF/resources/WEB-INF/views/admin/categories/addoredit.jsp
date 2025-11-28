<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<title>${category.isEdit ? 'Chỉnh sửa' : 'Thêm mới'} Danh mục</title>

<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card">
            <div class="card-header bg-primary text-white">
                <h5 class="mb-0"><i class="fa-solid ${category.isEdit ? 'fa-pen-to-square' : 'fa-plus-circle'}"></i> ${category.isEdit ? 'Cập nhật Danh mục' : 'Thêm Danh mục mới'}</h5>
            </div>
            <div class="card-body p-4">
                
                <form action="<c:url value='/admin/categories/saveOrUpdate'/>" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="isEdit" value="${category.isEdit}">
                    <c:if test="${category.isEdit}">
                        <input type="hidden" name="categoryId" value="${category.categoryId}">
                    </c:if>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Tên danh mục <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" name="categoryName" value="${category.categoryName}" required placeholder="Nhập tên danh mục...">
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Hình ảnh</label>
                        <input type="file" class="form-control" name="imageFile" onchange="previewImage(this, 'cateImagePreview')">
                        
                        <div class="mt-3 text-center">
                             <c:if test="${category.isEdit && not empty category.images}">
                                <img src="<c:url value='/upload/category/${category.images}'/>" id="cateImagePreview" class="img-thumbnail" style="max-height: 200px;">
                             </c:if>
                             <c:if test="${!category.isEdit || empty category.images}">
                                <img src="#" id="cateImagePreview" class="img-thumbnail" style="display: none; max-height: 200px;">
                             </c:if>
                        </div>
                    </div>

                    <div class="d-flex justify-content-end gap-2">
                        <a href="<c:url value='/admin/categories'/>" class="btn btn-secondary">Hủy bỏ</a>
                        <button type="submit" class="btn btn-success"><i class="fa-solid fa-save"></i> Lưu lại</button>
                    </div>
                </form>

            </div>
        </div>
    </div>
</div>