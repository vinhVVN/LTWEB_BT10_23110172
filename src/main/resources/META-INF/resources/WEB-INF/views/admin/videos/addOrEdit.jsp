<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<title>${video.isEdit ? 'Sửa' : 'Thêm'} Video</title>

<div class="row justify-content-center">
    <div class="col-md-10">
        <div class="card shadow-lg border-0">
            <div class="card-header bg-success text-white py-3">
                <h5 class="mb-0"><i class="fa-solid fa-film"></i> ${video.isEdit ? 'Cập nhật Video' : 'Đăng tải Video Mới'}</h5>
            </div>
            <div class="card-body p-4">
                
                <form action="<c:url value='/admin/videos/saveOrUpdate'/>" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="isEdit" value="${video.isEdit}">
                    
                    <div class="row">
                        <div class="col-md-8">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Video ID (Mã Video) <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="videoId" value="${video.videoId}" ${video.isEdit ? 'readonly' : ''} required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label fw-bold">Tiêu đề Video <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="title" value="${video.title}" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Mô tả</label>
                                <textarea class="form-control" name="description" rows="4">${video.description}</textarea>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Danh mục</label>
                                <select class="form-select" name="categoryId">
                                    <c:forEach items="${categories}" var="cate">
                                        <option value="${cate.categoryId}" ${cate.categoryId == video.categoryId ? 'selected' : ''}>
                                            ${cate.categoryName}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="mb-3">
                                <div class="form-check form-switch">
                                    <input class="form-check-input" type="checkbox" id="activeSwitch" name="active" value="true" ${video.active ? 'checked' : ''}>
                                    <label class="form-check-label fw-bold" for="activeSwitch">Kích hoạt</label>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Poster</label>
                                <input type="file" class="form-control form-control-sm" name="posterFile" onchange="previewImage(this, 'videoPosterPreview')">
                                <div class="mt-2 text-center border rounded p-2 bg-light">
                                     <c:choose>
                                        <c:when test="${not empty video.poster}">
                                            <img src="<c:url value='/upload/video/${video.poster}'/>" id="videoPosterPreview" class="img-fluid" style="max-height: 150px;">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://via.placeholder.com/300x169?text=Preview" id="videoPosterPreview" class="img-fluid" style="max-height: 150px;">
                                        </c:otherwise>
                                     </c:choose>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="text-end mt-3 pt-3 border-top">
                        <a href="<c:url value='/admin/videos'/>" class="btn btn-secondary me-2">Quay lại</a>
                        <button type="submit" class="btn btn-success px-4"><i class="fa-solid fa-cloud-arrow-up"></i> Lưu Video</button>
                    </div>
                </form>

            </div>
        </div>
    </div>
</div>