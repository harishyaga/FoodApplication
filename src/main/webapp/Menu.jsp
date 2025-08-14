<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.foodapp.model.Menu" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Restaurant Menu</title>
    <link rel="stylesheet" href="MenuStyle.css">
</head>
<body>
    <div class="container">
        <h1>Restaurant Menu</h1>
        <% ArrayList<Menu> menus = (ArrayList<Menu>) request.getAttribute("menus"); %>
        <% if (menus != null && !menus.isEmpty()) { %>
            <div class="menu-grid">
                <% for (Menu m : menus) { %>
                <% if(m.isAvailable() !=false){ %>
                    <div class="menu-item">
                        <img src="<%= m.getImagePath() %>" alt="<%= m.getName() %>" class="menu-item-image">
                        <div class="menu-item-content">
                            <h2><%= m.getName() %></h2>
                            <p class="description"><%= m.getDescription() %></p>
                            <p class="price">Rs <%= String.format("%.2f", m.getPrice()) %></p>
                            <form action="CartServlet" method="post">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="itemId" value="<%= m.getMenuId() %>">
                                <input type="hidden" name="quantity" value="1">
                                <button type="submit" class="add-to-cart">Add to Cart</button>
                            </form>
                        </div>
                    </div>
           	<% } %>
                <%} %>
            </div>
        <% } else { %>
            <p class="no-items">No menu items available for this restaurant.</p>
        <% } %>
    </div>
</body>
</html>
