<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="<c:url value='/admin/categories/searchpaging'/>">
            <i class="fa-solid fa-rocket me-2"></i> Admin Dashboard
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="<c:url value='/admin/categories/searchpaging'/>">
                        <i class="fa-solid fa-list me-1"></i> Categories
                    </a>
                </li>
                <li class="nav-item"><a class="nav-link" href="#"><i class="fa-solid fa-users me-1"></i> Users</a></li>
                <li class="nav-item"><a class="nav-link" href="#"><i class="fa-solid fa-box me-1"></i> Products</a></li>
                <li class="nav-item"><a class="nav-link" href="#"><i class="fa-solid fa-chart-line me-1"></i> Reports</a></li>
            </ul>
            <div class="d-flex align-items-center text-white">
                <span class="me-3"><i class="fa-solid fa-user-circle"></i> Hello, Admin</span>
                <a href="#" class="btn btn-sm btn-light text-primary fw-bold">Logout</a>
            </div>
        </div>
    </div>
</nav>