<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Category Management</title>
    <jsp:include page="../fragments/head_css.jsp" />
</head>
<body>

    <jsp:include page="../fragments/header.jsp" />

    <div class="container">
        <c:if test="${not empty message}">
            <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                <i class="fa-solid fa-check-circle me-1"></i> ${message}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <div class="card shadow">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center py-3">
                <h5 class="mb-0"><i class="fa-solid fa-layer-group me-2"></i> List of Categories</h5>
                <a href="<c:url value='/admin/categories/add'/>" class="btn btn-light text-primary fw-bold btn-sm">
                    <i class="fa-solid fa-plus me-1"></i> Add New
                </a>
            </div>
            
            <div class="card-body">
                <form action="<c:url value='/admin/categories/searchpaging'/>" method="get" class="row g-3 mb-4">
                    <div class="col-md-4">
                        <div class="input-group">
                            <span class="input-group-text bg-white"><i class="fa-solid fa-search text-muted"></i></span>
                            <input type="text" class="form-control" name="name" placeholder="Search category..." value="${name}">
                            <button class="btn btn-primary" type="submit">Search</button>
                        </div>
                    </div>
                </form>

                <div class="table-responsive">
                    <table class="table table-hover align-middle border">
                        <thead class="table-light">
                            <tr>
                                <th class="text-center">#ID</th>
                                <th>Category Name</th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:if test="${empty categoryPage.content}">
                                <tr>
                                    <td colspan="3" class="text-center text-muted py-4">
                                        <i class="fa-solid fa-box-open fa-2x mb-2"></i><br>No categories found.
                                    </td>
                                </tr>
                            </c:if>

                            <c:forEach items="${categoryPage.content}" var="category">
                                <tr>
                                    <td class="text-center fw-bold text-secondary">${category.categoryId}</td>
                                    <td><span class="fw-medium">${category.categoryName}</span></td>
                                    <td class="text-center">
                                        <a href="<c:url value='/admin/categories/view/${category.categoryId}'/>" class="btn btn-outline-info btn-sm me-1" title="View">
                                            <i class="fa-solid fa-eye"></i>
                                        </a>
                                        <a href="<c:url value='/admin/categories/edit/${category.categoryId}'/>" class="btn btn-outline-warning btn-sm me-1" title="Edit">
                                            <i class="fa-solid fa-pen-to-square"></i>
                                        </a>
                                        <button type="button" class="btn btn-outline-danger btn-sm" 
                                                onclick="showDeleteModal('${category.categoryId}', '${category.categoryName}')" title="Delete">
                                            <i class="fa-solid fa-trash"></i>
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="card-footer bg-white py-3">
                <nav aria-label="Page navigation">
                    <ul class="pagination justify-content-center mb-0">
                        <c:if test="${categoryPage.totalPages > 1}">
                            <li class="page-item ${categoryPage.first ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/categories/searchpaging?name=${name}&size=${categoryPage.size}&page=1'/>">First</a>
                            </li>
                            
                            <c:forEach begin="1" end="${categoryPage.totalPages}" var="i">
                                <li class="page-item ${i == categoryPage.number + 1 ? 'active' : ''}">
                                    <a class="page-link" href="<c:url value='/admin/categories/searchpaging?name=${name}&size=${categoryPage.size}&page=${i}'/>">${i}</a>
                                </li>
                            </c:forEach>

                            <li class="page-item ${categoryPage.last ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/categories/searchpaging?name=${name}&size=${categoryPage.size}&page=${categoryPage.totalPages}'/>">Last</a>
                            </li>
                        </c:if>
                    </ul>
                </nav>
            </div>
        </div>
    </div>

    <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-danger text-white">
                    <h5 class="modal-title"><i class="fa-solid fa-triangle-exclamation"></i> Confirm Delete</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Are you sure you want to delete category: <strong id="categoryNameDisplay"></strong>?
                    <br><small class="text-muted">This action cannot be undone.</small>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <a id="btnConfirmDelete" href="" class="btn btn-danger">Yes, Delete</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        function showDeleteModal(id, name) {
            document.getElementById('categoryNameDisplay').innerText = name;
            document.getElementById('btnConfirmDelete').href = "<c:url value='/admin/categories/delete/'/>" + id;
            var myModal = new bootstrap.Modal(document.getElementById('deleteModal'));
            myModal.show();
        }
    </script>
</body>
</html>