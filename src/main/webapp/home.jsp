<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Category" %>

<%
    List<Category> categories = (List<Category>) request.getAttribute("categories");
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Trang chủ</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            background: #f4f6f8;
        }

        /* 🧭 NAVBAR */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(90deg, #007bff, #0056d2);
            color: white;
            padding: 12px 40px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        .navbar h1 {
            font-size: 22px;
            margin: 0;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-weight: bold;
            transition: opacity 0.2s ease;
        }

        .navbar a:hover {
            opacity: 0.8;
        }

        /* 🏷 Danh mục */
        h2 {
            text-align: center;
            color: #333;
            margin: 30px 0 20px;
        }

        .grid {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
            padding: 0 40px 40px;
        }

        .card {
            background: white;
            border-radius: 10px;
            width: 220px;
            box-shadow: 0 3px 8px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 14px rgba(0,0,0,0.15);
        }

        .card img {
            width: 100%;
            height: 150px;
            object-fit: cover;
        }

        .card h3 {
            margin: 12px;
            font-size: 18px;
            color: #333;
        }

        footer {
            text-align: center;
            padding: 15px;
            background: #eaeaea;
            color: #555;
            font-size: 14px;
        }
    </style>
</head>
<body>

<!-- 🧭 NAVBAR -->
<div class="navbar">
    <h1>🏠 Trang chủ</h1>
    <div>
        <a href="<%= request.getContextPath() %>/home.jsp">Trang chủ</a>
        <a href="<%= request.getContextPath() %>/login.jsp">Đăng nhập</a>
        <a href="<%= request.getContextPath() %>/register.jsp">Đăng ký</a>
    </div>
</div>

<!-- 🛍 DANH MỤC -->
<h2>🛍 Danh mục sản phẩm</h2>

<div class="grid">
    <%
        if (categories != null && !categories.isEmpty()) {
            for (Category c : categories) {
    %>
    <div class="card">
        <img src="<%= request.getContextPath() + "/" + c.getImage() %>" alt="Ảnh danh mục">
        <h3><%= c.getName() %></h3>
    </div>
    <%
        }
    } else {
    %>
    <p>Không có danh mục nào.</p>
    <%
        }
    %>
</div>

<footer>© 2025 ShoeShop - All rights reserved.</footer>

</body>
</html>
