<%--
  Created by IntelliJ IDEA.
  User: PDP
  Date: 10/22/2025
  Time: 7:53 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Category" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    // Nếu người dùng chưa đăng nhập hoặc không phải admin → chặn truy cập
    Object userObj = session.getAttribute("user");
    if (userObj == null || !"admin".equalsIgnoreCase(((org.example.model.Users) userObj).getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Nếu truy cập trực tiếp JSP → gọi servlet để lấy dữ liệu
    if (request.getAttribute("categories") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/category");
        return;
    }

    List<Category> categories = (List<Category>) request.getAttribute("categories");
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Admin - Quản lý Danh mục</title>
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background-color: #f5f6fa;
            padding: 0;
            margin: 0;
        }

        /* === Navbar === */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #1e3a8a;
            color: white;
            padding: 15px 40px;
        }

        .navbar h1 {
            font-size: 20px;
            margin: 0;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            font-weight: 600;
            margin-left: 20px;
            background: #ef4444;
            padding: 6px 12px;
            border-radius: 6px;
            transition: 0.25s;
        }

        .navbar a:hover {
            background: #dc2626;
        }

        /* === Container === */
        .container {
            padding: 40px;
        }

        h2 {
            color: #1e3a8a;
            text-align: center;
            margin-bottom: 25px;
        }

        form.add-form {
            display: flex;
            justify-content: center;
            gap: 12px;
            margin-bottom: 30px;
            background: #ffffff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        input[type="text"], input[type="file"] {
            padding: 8px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 14px;
        }

        button {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.25s;
        }

        button.add-btn {
            background-color: #16a34a;
            color: white;
        }
        button.add-btn:hover { background-color: #15803d; }

        button.edit-btn {
            background-color: #0284c7;
            color: white;
        }
        button.edit-btn:hover { background-color: #0369a1; }

        button.delete-btn {
            background-color: #dc2626;
            color: white;
        }
        button.delete-btn:hover { background-color: #b91c1c; }

        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 12px 10px;
            text-align: center;
            border-bottom: 1px solid #e5e7eb;
        }

        th {
            background-color: #f3f4f6;
            font-weight: 600;
            color: #374151;
        }

        tr:hover {
            background-color: #f9fafb;
        }

        img {
            width: 90px;
            height: 70px;
            object-fit: cover;
            border-radius: 6px;
        }

        .actions {
            display: flex;
            justify-content: center;
            gap: 8px;
        }

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            inset: 0;
            background-color: rgba(0,0,0,0.4);
            justify-content: center;
            align-items: center;
            z-index: 1000;
        }

        .modal-content {
            background: white;
            padding: 25px 30px;
            border-radius: 12px;
            width: 340px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }

        .modal-content input {
            margin: 8px 0;
            width: 90%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .modal-content h3 {
            margin-bottom: 10px;
            color: #111827;
        }

        .modal-content button {
            margin-top: 10px;
            margin-right: 6px;
        }
    </style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h1>Admin Dashboard</h1>
    <div>
        <span>👋 Xin chào, <b><%= ((org.example.model.Users) userObj).getUsername() %></b></span>
        <a href="<%= request.getContextPath() %>/logout">Đăng xuất</a>
    </div>
</div>

<div class="container">
    <h2>📂 Quản lý Danh mục</h2>

    <!-- Form thêm mới -->
    <form action="category" method="post" enctype="multipart/form-data" class="add-form">
        <input type="hidden" name="action" value="add">
        <input type="text" name="name" placeholder="Tên danh mục" required>
        <input type="file" name="image" accept="image/*" required>
        <button type="submit" class="add-btn">➕ Thêm mới</button>
    </form>

    <!-- Bảng danh mục -->
    <table>
        <tr>
            <th>ID</th>
            <th>Tên danh mục</th>
            <th>Ảnh</th>
            <th>Thao tác</th>
        </tr>

        <%
            if (categories != null && !categories.isEmpty()) {
                for (Category c : categories) {
        %>
        <tr>
            <td><%= c.getId() %></td>
            <td><%= c.getName() %></td>
            <td><img src="<%= request.getContextPath() + "/" + c.getImage() %>" alt="Ảnh"></td>
            <td class="actions">
                <button type="button" class="edit-btn"
                        onclick="openEditModal('<%= c.getId() %>', '<%= c.getName() %>', '<%= c.getImage() %>')">Sửa</button>

                <form action="category" method="post" style="display:inline">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="<%= c.getId() %>">
                    <button type="submit" class="delete-btn" onclick="return confirm('Bạn có chắc muốn xóa danh mục này?')">Xóa</button>
                </form>
            </td>
        </tr>
        <%
            }
        } else {
        %>
        <tr><td colspan="4">⚠️ Chưa có danh mục nào.</td></tr>
        <% } %>
    </table>
</div>

<!-- Modal chỉnh sửa -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <h3>Chỉnh sửa danh mục</h3>
        <form action="category" method="post" enctype="multipart/form-data">
            <input type="hidden" name="action" value="update">
            <input type="hidden" id="editId" name="id">
            <input type="hidden" id="oldImage" name="oldImage">

            <label>Tên mới:</label><br>
            <input type="text" id="editName" name="name" required><br>

            <label>Ảnh mới (tùy chọn):</label><br>
            <input type="file" name="image" accept="image/*"><br><br>

            <button type="submit" class="edit-btn">💾 Lưu</button>
            <button type="button" onclick="closeEditModal()">Hủy</button>
        </form>
    </div>
</div>

<script>
    function openEditModal(id, name, image) {
        const modal = document.getElementById("editModal");
        modal.style.display = "flex";
        document.getElementById("editId").value = id;
        document.getElementById("editName").value = name;
        document.getElementById("oldImage").value = image;
    }

    function closeEditModal() {
        document.getElementById("editModal").style.display = "none";
    }

    window.onclick = function(e) {
        const modal = document.getElementById("editModal");
        if (e.target === modal) modal.style.display = "none";
    }
</script>

</body>
</html>
