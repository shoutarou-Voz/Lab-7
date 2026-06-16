<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản trị - Lab 7</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<main class="page">
    <section class="panel">
        <%@ include file="/WEB-INF/views/common/header.jspf" %>
        <div class="panel-body">
            <h1>Admin Dashboard</h1>
            <p>
                Trang này chỉ dành cho tài khoản admin. Mỗi lần truy cập vào URL
                <strong>/admin/*</strong>, LoggerFilter sẽ ghi lại user và URI vào file log.
            </p>
            <div class="feature-grid">
                <div class="feature">
                    <strong>AuthFilter</strong>
                    <span>Kiểm tra đăng nhập và quyền admin.</span>
                </div>
                <div class="feature">
                    <strong>LoggerFilter</strong>
                    <span>Ghi nhật ký truy cập khu vực quản trị.</span>
                </div>
                <div class="feature">
                    <strong>AppFilter</strong>
                    <span>Thiết lập UTF-8 cho request và response.</span>
                </div>
                <div class="feature">
                    <strong>Session</strong>
                    <span>Lưu tài khoản đang đăng nhập.</span>
                </div>
            </div>
            <div class="actions">
                <a class="btn primary" href="${pageContext.request.contextPath}/user/index">Mở quản lý Users</a>
                <a class="btn" href="${pageContext.request.contextPath}/home/index">Về trang chủ</a>
            </div>
        </div>
    </section>
</main>
</body>
</html>
