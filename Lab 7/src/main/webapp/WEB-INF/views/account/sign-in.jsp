<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Đăng nhập - Lab 7</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<main class="page">
    <section class="panel">
        <%@ include file="/WEB-INF/views/common/header.jspf" %>
        <div class="panel-body">
            <div class="form">
                <h1>Đăng nhập</h1>
                <p>Đăng nhập để vào khu vực quản lý user hoặc quản trị hệ thống.</p>

                <c:if test="${not empty message}">
                    <div class="message">${message}</div>
                </c:if>

                <form method="post" action="${pageContext.request.contextPath}/account/sign-in">
                    <input type="hidden" name="returnUrl" value="${param.returnUrl}">
                    <div class="field">
                        <label for="username">Tên đăng nhập</label>
                        <input id="username" type="text" name="username" placeholder="U01" required>
                    </div>
                    <div class="field">
                        <label for="password">Mật khẩu</label>
                        <input id="password" type="password" name="password" placeholder="123456" required>
                    </div>
                    <button class="primary" type="submit">Đăng nhập</button>
                </form>

                <p class="muted" style="margin-top:18px;">
                    Tài khoản mẫu: <strong>U01 / 123456</strong> hoặc <strong>U03 / admin123</strong>.
                </p>
            </div>
        </div>
    </section>
</main>
</body>
</html>
