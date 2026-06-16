# YÊU CẦU ỨNG DỤNG AI – LAB 07

## Bài 3: Giải thích DispatcherType.FORWARD

Trong Java Servlet, thuộc tính `dispatcherTypes = DispatcherType.FORWARD` được sử dụng khi request được chuyển tiếp nội bộ bằng phương thức `RequestDispatcher.forward()`.

### Phân biệt REQUEST và FORWARD

* `REQUEST`: xử lý request gửi trực tiếp từ trình duyệt đến ứng dụng.
* `FORWARD`: xử lý request được Servlet/JSP chuyển tiếp nội bộ sang tài nguyên khác.

### Ví dụ

Sau khi đăng nhập thành công:

```java
request.getRequestDispatcher("/home.jsp")
       .forward(request, response);
```

Nếu Filter được cấu hình với:

```java
@WebFilter(
    urlPatterns = "/*",
    dispatcherTypes = DispatcherType.FORWARD
)
```

thì Filter sẽ được thực thi khi request được chuyển tiếp sang `home.jsp`.

### Kết luận

`REQUEST` dùng cho request từ client, còn `FORWARD` dùng cho request được chuyển tiếp bên trong ứng dụng. Việc lựa chọn đúng DispatcherType giúp Filter hoạt động đúng mục đích thiết kế.

---

## Bài 4: Bổ sung Authentication và bảo mật nhiều lớp

### Lưu đồ xác thực

```text
Người dùng truy cập URL
          │
          ▼
   Kiểm tra Session
          │
    ┌─────┴─────┐
    │           │
 Chưa đăng nhập  Đã đăng nhập
    │           │
    ▼           ▼
 Trang Login  Kiểm tra quyền
                  │
            ┌─────┴─────┐
            │           │
      Không đủ quyền  Đủ quyền
            │           │
            ▼           ▼
      Access Denied  Truy cập hệ thống
```

### Bảo mật tại tầng Application

* Sử dụng `AuthFilter` để kiểm tra đăng nhập.
* Kiểm tra quyền truy cập theo vai trò (User/Admin).
* Bảo vệ các URL quan trọng như `/admin/*`.
* Lưu thông tin người dùng trong Session sau khi đăng nhập.

### Bảo mật tại tầng Database

* Áp dụng nguyên tắc cấp quyền tối thiểu.
* Sử dụng Stored Procedure khi thao tác dữ liệu.
* Thiết lập các ràng buộc như PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK.
* Hạn chế quyền ALTER, DROP, CREATE đối với tài khoản ứng dụng.

### Kết hợp bảo mật nhiều lớp

Hệ thống được bảo vệ bởi hai lớp:

1. **Application Layer**

   * AuthFilter
   * Session
   * Role-based Authorization

2. **Database Layer**

   * Database Permission
   * Stored Procedure
   * Data Constraints

### Kết luận

Bên cạnh việc sử dụng `AuthFilter` để xác thực và phân quyền ở tầng ứng dụng, hệ thống cần kết hợp thêm các biện pháp bảo mật ở tầng cơ sở dữ liệu. Mô hình bảo mật nhiều lớp giúp tăng độ an toàn, hạn chế truy cập trái phép và bảo vệ dữ liệu hiệu quả hơn.

### header.jspf

`header.jspf` là JSP Fragment được sử dụng làm phần đầu trang (Header) dùng chung cho toàn bộ ứng dụng. File này được include vào các trang JSP khác nhằm tái sử dụng giao diện và giảm việc lặp lại mã nguồn.

Chức năng chính:

* Hiển thị số lượng khách truy cập từ `applicationScope.visitors`.
* Hiển thị thông tin người dùng dựa trên `sessionScope.user`.

  * Chưa đăng nhập: hiển thị `Welcome you`.
  * Đã đăng nhập: hiển thị họ tên và vai trò người dùng.
* Hiển thị menu điều hướng của hệ thống.
* Chỉ hiển thị liên kết **Quản trị** đối với tài khoản Admin.
* Tự động chuyển đổi giữa nút **Đăng nhập** và **Đăng xuất** theo trạng thái đăng nhập.

File sử dụng JSTL (`c:if`, `c:choose`, `c:when`, `c:otherwise`) để xử lý điều kiện hiển thị giao diện và thực hiện yêu cầu bảo mật giao diện của Lab 7.

Ví dụ sử dụng:

```jsp
<%@ include file="/common/header.jspf" %>
```

Nhờ đó, mọi thay đổi trên thanh điều hướng chỉ cần thực hiện tại một nơi và sẽ được áp dụng cho toàn bộ ứng dụng.
