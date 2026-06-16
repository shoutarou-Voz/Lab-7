<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Trang chủ - Lab 7</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<main class="page">
    <section class="panel">
        <%@ include file="/WEB-INF/views/common/header.jspf" %>
        <div class="panel-body">
            <c:if test="${param.message eq 'forbidden'}">
                <div class="notice">Bạn không có quyền truy cập trang quản trị.</div>
            </c:if>

            <div class="hero">
                <div>
                    <h1>Trang chủ Lab 7</h1>
                    <p>
                        Ứng dụng demo các phần chính của lab: đếm phiên truy cập, lưu trạng thái
                        đăng nhập bằng session, ghi log khi vào khu vực quản trị và bảo vệ URL bằng filter.
                    </p>
                    <div class="actions">
                        <a class="btn primary" href="${pageContext.request.contextPath}/account/sign-in">Đăng nhập</a>
                        <a class="btn" href="${pageContext.request.contextPath}/user/index">Quản lý Users</a>
                        <a class="btn warning" href="${pageContext.request.contextPath}/admin/home/index">Admin Home</a>
                    </div>
                </div>

                <div class="stats">
                    <div class="stat">
                        <strong>${applicationScope.visitors}</strong>
                        <span>Lượt phiên đã ghi nhận</span>
                    </div>
                    <div class="stat">
                        <strong>${empty sessionScope.user ? 'Guest' : sessionScope.user.id}</strong>
                        <span>Tài khoản hiện tại</span>
                    </div>
                </div>
            </div>

            <div class="feature-grid">
                <div class="feature">
                    <strong>Bài 1</strong>
                    <span>AppListener đọc, tăng và lưu bộ đếm visitors.</span>
                </div>
                <div class="feature">
                    <strong>Bài 2</strong>
                    <span>Header đổi nội dung theo session user.</span>
                </div>
                <div class="feature">
                    <strong>Bài 3</strong>
                    <span>AppFilter UTF-8 và LoggerFilter cho /admin/*.</span>
                </div>
                <div class="feature">
                    <strong>Bài 4</strong>
                    <span>AuthFilter chặn user chưa đăng nhập hoặc sai quyền.</span>
                </div>
            </div>
        </div>
    </section>
</main>
</body>
</html>
