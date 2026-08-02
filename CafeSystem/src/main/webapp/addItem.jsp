<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%
    HttpSession adminSession = request.getSession(false);
    if (adminSession == null || adminSession.getAttribute("isAdmin") == null) {
        response.sendRedirect("login.jsp?error=1");
        return;
    }
%>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Add Item</title>
            <link rel="stylesheet" href="css/style.css">
        </head>

        <body>

            <!-- Sidebar -->
            <div style="width:200px; height:100vh; background:#333; color:white; float:left; padding:20px;">
                <h2>Admin</h2>
                <a href="admin.jsp" style="color:white; display:block; margin:10px 0;">View Orders</a>
                <a href="addItem.jsp" style="color:white; display:block; margin:10px 0;">Add Item</a>
                <a href="manageItems.jsp" style="color:white; display:block; margin:10px 0;">Manage Items</a>
            </div>

            <!-- Top Bar -->
            <div style="margin-left:200px; padding:15px; background:#555; color:white; text-align:right;">
                👤 Admin
                <a href="LogoutServlet" style="color:white; margin-left:20px;">Logout</a>
            </div>

            <!-- Centered Form -->
            <div style="margin-left:200px; display:flex; justify-content:center; align-items:center; height:80vh;">

                <form action="AddItemServlet" method="post" enctype="multipart/form-data" style="background:white; color:black; padding:30px; border-radius:10px;">

                    <h2>Add New Item</h2>

                    <label>Item Name:</label><br>
                    <input type="text" name="itemName" required><br><br>

                    <label>Price:</label><br>
                    <input type="number" name="price" required><br><br>

                    <label>Upload Image:</label><br>
                    <input type="file" name="image" required><br><br>

                    <button type="submit">Add Item</button>

                </form>

            </div>

        </body>

        </html>