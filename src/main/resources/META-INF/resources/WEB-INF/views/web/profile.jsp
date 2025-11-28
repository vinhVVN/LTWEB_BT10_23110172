<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<title>Hồ sơ cá nhân</title>

<div class="row justify-content-center">
    <div class="col-md-9">
        <div class="card shadow border-0">
            <div class="card-header bg-dark text-white py-3">
                <h5 class="mb-0"><i class="fa-solid fa-id-card"></i> Thông tin tài khoản</h5>
            </div>
            <div class="card-body p-4">

                <c:if test="${not empty message}">
                    <div class="alert alert-success"><i class="fa-solid fa-check-circle"></i> ${message}</div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger"><i class="fa-solid fa-circle-exclamation"></i> ${error}</div>
                </c:if>

                <form action="" method="post" enctype="multipart/form-data">
                    <div class="row align-items-center">
                        <div class="col-md-4 text-center border-end">
                            <div class="mb-3 position-relative d-inline-block">
                                <c:choose>
                                    <c:when test="${not empty user.images}">
                                        <img src="<c:url value='/upload/user/${user.images}'/>" id="profilePreview" class="rounded-circle img-thumbnail shadow-sm" style="width: 180px; height: 180px; object-fit: cover;">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="https://via.placeholder.com/180" id="profilePreview" class="rounded-circle img-thumbnail shadow-sm">
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="d-grid gap-2 col-8 mx-auto">
                                <label class="btn btn-outline-primary btn-sm">
                                    <i class="fa-solid fa-camera"></i> Đổi ảnh
                                    <input type="file" name="images" hidden onchange="previewImage(this, 'profilePreview')">
                                </label>
                            </div>
                        </div>

                        <div class="col-md-8 ps-md-5">
                            <div class="mb-3">
                                <label class="fw-bold text-muted small">TÊN ĐĂNG NHẬP</label>
                                <input type="text" class="form-control bg-light" value="${user.username}" readonly disabled>
                            </div>
                            <div class="mb-3">
                                <label class="fw-bold text-muted small">HỌ VÀ TÊN</label>
                                <input type="text" class="form-control" name="fullname" value="${user.fullname}" required>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="fw-bold text-muted small">EMAIL</label>
                                    <input type="email" class="form-control" name="email" value="${user.email}" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="fw-bold text-muted small">SỐ ĐIỆN THOẠI</label>
                                    <input type="text" class="form-control" name="phone" value="${user.phone}">
                                </div>
                            </div>
                            
                            <hr class="my-4">
                            <div class="text-end">
                                <button type="submit" class="btn btn-primary px-4"><i class="fa-solid fa-save"></i> Cập nhật hồ sơ</button>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>