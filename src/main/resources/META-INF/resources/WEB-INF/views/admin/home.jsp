<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<title>Dashboard Tổng quan</title>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<div class="container-fluid px-0">
    <div class="row g-4 mb-4">
        
        <div class="col-xl-3 col-md-6">
            <div class="card bg-primary text-white h-100 shadow-sm border-0 rounded-3">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <div class="text-uppercase small fw-bold mb-1 opacity-75">Người dùng</div>
                            <div class="h3 mb-0 fw-bold">${countUsers}</div>
                        </div>
                        <i class="fa-solid fa-users fa-3x opacity-50"></i>
                    </div>
                </div>
                <div class="card-footer bg-transparent border-top-0 d-flex align-items-center justify-content-between small">
                    <a href="#" class="text-white text-decoration-none stretched-link">Xem chi tiết</a>
                    <i class="fa-solid fa-angle-right text-white"></i>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6">
            <div class="card bg-warning text-dark h-100 shadow-sm border-0 rounded-3">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <div class="text-uppercase small fw-bold mb-1 opacity-75">Danh mục</div>
                            <div class="h3 mb-0 fw-bold">${countCategories}</div>
                        </div>
                        <i class="fa-solid fa-layer-group fa-3x opacity-50"></i>
                    </div>
                </div>
                <div class="card-footer bg-transparent border-top-0 d-flex align-items-center justify-content-between small">
                    <a href="<c:url value='/admin/categories'/>" class="text-dark text-decoration-none stretched-link">Quản lý danh mục</a>
                    <i class="fa-solid fa-angle-right text-dark"></i>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6">
            <div class="card bg-success text-white h-100 shadow-sm border-0 rounded-3">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <div class="text-uppercase small fw-bold mb-1 opacity-75">Video</div>
                            <div class="h3 mb-0 fw-bold">${countVideos}</div>
                        </div>
                        <i class="fa-solid fa-video fa-3x opacity-50"></i>
                    </div>
                </div>
                <div class="card-footer bg-transparent border-top-0 d-flex align-items-center justify-content-between small">
                    <a href="<c:url value='/admin/videos'/>" class="text-white text-decoration-none stretched-link">Quản lý Video</a>
                    <i class="fa-solid fa-angle-right text-white"></i>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6">
            <div class="card bg-danger text-white h-100 shadow-sm border-0 rounded-3">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <div class="text-uppercase small fw-bold mb-1 opacity-75">Lượt xem</div>
                            <div class="h3 mb-0 fw-bold">
                                <fmt:formatNumber value="${totalViews}" type="number"/>
                            </div>
                        </div>
                        <i class="fa-solid fa-eye fa-3x opacity-50"></i>
                    </div>
                </div>
                <div class="card-footer bg-transparent border-top-0 d-flex align-items-center justify-content-between small">
                    <span class="text-white opacity-75">Thống kê toàn hệ thống</span>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-lg-8">
            <div class="card shadow-sm border-0 h-100">
                <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                    <h6 class="m-0 fw-bold text-primary"><i class="fa-solid fa-chart-line me-2"></i> Thống kê truy cập (7 ngày qua)</h6>
                </div>
                <div class="card-body">
                    <canvas id="myAreaChart" width="100%" height="40"></canvas>
                </div>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="card shadow-sm border-0 h-100">
                <div class="card-header bg-white py-3">
                    <h6 class="m-0 fw-bold text-primary"><i class="fa-solid fa-bell me-2"></i> Hoạt động gần đây</h6>
                </div>
                <div class="card-body p-0">
                    <div class="list-group list-group-flush">
                        <a href="#" class="list-group-item list-group-item-action py-3">
                            <div class="d-flex w-100 justify-content-between">
                                <strong class="mb-1 text-dark">Nguyễn Văn A</strong>
                                <small class="text-muted">3 phút trước</small>
                            </div>
                            <p class="mb-1 small text-secondary">Đã đăng ký tài khoản mới.</p>
                        </a>
                        <a href="#" class="list-group-item list-group-item-action py-3">
                            <div class="d-flex w-100 justify-content-between">
                                <strong class="mb-1 text-dark">Video "Spring Boot 3"</strong>
                                <small class="text-muted">1 giờ trước</small>
                            </div>
                            <p class="mb-1 small text-secondary">Được thêm bởi Admin.</p>
                        </a>
                        <a href="#" class="list-group-item list-group-item-action py-3">
                            <div class="d-flex w-100 justify-content-between">
                                <strong class="mb-1 text-dark">Trần Thị B</strong>
                                <small class="text-muted">2 giờ trước</small>
                            </div>
                            <p class="mb-1 small text-secondary">Đã bình luận vào video "Java Core".</p>
                        </a>
                         <a href="#" class="list-group-item list-group-item-action py-3 text-center text-primary small fw-bold">
                            Xem tất cả hoạt động <i class="fa-solid fa-arrow-right ms-1"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Đợi trang load xong
    document.addEventListener("DOMContentLoaded", function() {
        var ctx = document.getElementById("myAreaChart").getContext('2d');
        var myLineChart = new Chart(ctx, {
            type: 'line',
            data: {
                labels: ["T2", "T3", "T4", "T5", "T6", "T7", "CN"],
                datasets: [{
                    label: "Lượt truy cập",
                    data: [150, 230, 180, 320, 290, 450, 510], // Dữ liệu giả lập
                    backgroundColor: "rgba(78, 115, 223, 0.05)",
                    borderColor: "rgba(78, 115, 223, 1)",
                    pointRadius: 3,
                    pointBackgroundColor: "rgba(78, 115, 223, 1)",
                    pointBorderColor: "rgba(78, 115, 223, 1)",
                    pointHoverRadius: 3,
                    pointHoverBackgroundColor: "rgba(78, 115, 223, 1)",
                    pointHoverBorderColor: "rgba(78, 115, 223, 1)",
                    pointHitRadius: 10,
                    pointBorderWidth: 2,
                    tension: 0.3 // Độ cong của đường
                }],
            },
            options: {
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        display: false
                    }
                },
                scales: {
                    x: {
                        grid: {
                            display: false
                        }
                    },
                    y: {
                        ticks: {
                            beginAtZero: true
                        },
                        grid: {
                            borderDash: [2],
                            drawBorder: false
                        }
                    }
                }
            }
        });
    });
</script>