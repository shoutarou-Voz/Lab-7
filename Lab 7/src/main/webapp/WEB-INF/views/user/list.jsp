<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý User - Lab 7</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<main class="page">
    <section class="panel">
        <%@ include file="/WEB-INF/views/common/header.jspf" %>
        <div class="panel-body">
            <h1>Quản lý Users</h1>
            <p>
                Chức năng CRUD user được dùng lại từ Lab 5 và được AuthFilter bảo vệ.
                Người dùng phải đăng nhập mới truy cập được trang này.
            </p>

            <div class="tabs">
                <button type="button" class="tab-btn active" onclick="showTab('listTab', this)">Danh sách</button>
                <button type="button" class="tab-btn" onclick="showTab('formTab', this)">Cập nhật</button>
            </div>

            <div id="listTab" class="tab-content active">
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Password</th>
                            <th>Fullname</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Thao tác</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="u" items="${items}">
                            <tr>
                                <td>${u.id}</td>
                                <td>${u.password}</td>
                                <td>${u.fullname}</td>
                                <td>${u.email}</td>
                                <td>
                                    <span class="badge ${u.admin ? 'admin' : ''}">
                                        ${u.admin ? 'Admin' : 'User'}
                                    </span>
                                </td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/user/edit/${u.id}">Sửa</a>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <div id="formTab" class="tab-content">
                <form id="userForm" method="post">
                    <div class="field">
                        <label for="id">Username</label>
                        <input id="id" type="text" name="id" value="${form.id}" required>
                    </div>

                    <div class="field">
                        <label for="password">Password</label>
                        <input id="password" type="password" name="password" value="${form.password}" required>
                    </div>

                    <div class="field">
                        <label for="fullname">Fullname</label>
                        <input id="fullname" type="text" name="fullname" value="${form.fullname}" required>
                    </div>

                    <div class="field">
                        <label for="email">Email</label>
                        <input id="email" type="email" name="email" value="${form.email}" required>
                    </div>

                    <div class="field">
                        <label>Role</label>
                        <div class="radio-row">
                            <label>
                                <input type="radio" name="admin" value="true" ${form != null && form.admin ? 'checked' : ''}>
                                Admin
                            </label>
                            <label>
                                <input type="radio" name="admin" value="false" ${form == null || !form.admin ? 'checked' : ''}>
                                User
                            </label>
                        </div>
                    </div>

                    <div class="button-row">
                        <button class="primary" type="button" onclick="submitAction('create')">Create</button>
                        <button type="button" onclick="submitAction('update')">Update</button>
                        <button class="danger" type="button" onclick="submitAction('delete')">Delete</button>
                        <button type="button" onclick="resetForm()">Reset</button>
                    </div>
                </form>
            </div>
        </div>
    </section>
</main>

<script>
    function showTab(tabName, btn) {
        document.querySelectorAll('.tab-content').forEach(function (tab) {
            tab.classList.remove('active');
        });
        document.querySelectorAll('.tab-btn').forEach(function (button) {
            button.classList.remove('active');
        });
        document.getElementById(tabName).classList.add('active');
        btn.classList.add('active');
    }

    function submitAction(action) {
        var form = document.getElementById('userForm');
        form.action = '${pageContext.request.contextPath}/user/' + action;
        form.submit();
    }

    function resetForm() {
        window.location.href = '${pageContext.request.contextPath}/user/index';
    }

    <c:if test="${form != null}">
    document.getElementById('listTab').classList.remove('active');
    document.getElementById('formTab').classList.add('active');
    document.querySelectorAll('.tab-btn')[0].classList.remove('active');
    document.querySelectorAll('.tab-btn')[1].classList.add('active');
    </c:if>
</script>
</body>
</html>
