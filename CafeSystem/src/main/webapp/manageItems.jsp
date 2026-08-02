<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*" %>
        <%@ page import="com.cafe.DBConnection" %>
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
                    <title>Manage Items - Admin</title>
                    <meta charset="UTF-8">
                    <style>
                        body {
                            font-family: Arial;
                            margin: 0;
                        }
                        
                        .sidebar {
                            width: 200px;
                            height: 100vh;
                            background: #333;
                            color: white;
                            float: left;
                            padding: 20px;
                            position: fixed;
                        }
                        
                        .sidebar a {
                            color: white;
                            display: block;
                            margin: 10px 0;
                            text-decoration: none;
                            padding: 10px;
                        }
                        
                        .sidebar a:hover {
                            background: #555;
                            border-radius: 5px;
                        }
                        
                        .topbar {
                            margin-left: 200px;
                            padding: 15px;
                            background: #555;
                            color: white;
                            text-align: right;
                        }
                        
                        .main {
                            margin-left: 200px;
                            padding: 20px;
                        }
                        
                        table {
                            width: 90%;
                            border-collapse: collapse;
                            text-align: center;
                            margin-top: 20px;
                        }
                        
                        th {
                            background-color: #800000;
                            color: white;
                            padding: 15px;
                        }
                        
                        th,
                        td {
                            padding: 12px;
                            border: 1px solid #ccc;
                        }
                        
                        tr:hover {
                            background-color: #f2f2f2;
                        }
                        
                        img {
                            width: 60px;
                            height: 60px;
                            object-fit: cover;
                        }
                        
                        .btn-delete {
                            background-color: #d9534f;
                            color: white;
                            padding: 8px 15px;
                            text-decoration: none;
                            border-radius: 5px;
                            cursor: pointer;
                            border: none;
                        }
                        
                        .btn-delete:hover {
                            background-color: #c9302c;
                        }
                        
                        .btn-add {
                            background-color: #800000;
                            color: white;
                            padding: 10px 20px;
                            text-decoration: none;
                            border-radius: 5px;
                            margin-bottom: 15px;
                            display: inline-block;
                        }
                        
                        .btn-add:hover {
                            background-color: #600000;
                        }
                        
                        .message {
                            margin: 15px 0;
                            padding: 10px;
                            border-radius: 5px;
                        }
                        
                        .success {
                            background-color: #d4edda;
                            color: #155724;
                            border: 1px solid #c3e6cb;
                        }
                        
                        .error {
                            background-color: #f8d7da;
                            color: #721c24;
                            border: 1px solid #f5c6cb;
                        }
                    </style>
                </head>

                <body>

                    <div class="sidebar">
                        <h2>Admin</h2>
                        <a href="admin.jsp">View Orders</a>
                        <a href="addItem.jsp">Add Item</a>
                        <a href="manageItems.jsp">Manage Items</a>
                    </div>

                    <div class="topbar">
                        👤 Admin
                        <a href="LogoutServlet" style="color:white; margin-left:20px;">Logout</a>
                    </div>

                    <div class="main">
                        <h2>Manage Items</h2>

                        <%
        String success = request.getParameter("success");
        String error = request.getParameter("error");

        if (success != null && success.equals("1")) {
            out.println("<div class='message success'>Item deleted successfully!</div>");
        }
        if (error != null && error.equals("1")) {
            out.println("<div class='message error'>Failed to delete item!</div>");
        }
    %>

                            <a href="addItem.jsp" class="btn-add">+ Add New Item</a>

                            <table>
                                <tr>
                                    <th>ID</th>
                                    <th>Item Name</th>
                                    <th>Price</th>
                                    <th>Image</th>
                                    <th>Action</th>
                                </tr>

                                <%
    Connection con = null;
    Statement st = null;
    ResultSet rs = null;

    try {
        con = DBConnection.getConnection();

        if (con == null) {
            out.println("<tr><td colspan='5' style='color:red;'>ERROR: Database Connection Failed</td></tr>");
        } else {
            st = con.createStatement();
            rs = st.executeQuery("SELECT * FROM items");

            if (!rs.isBeforeFirst()) {
                out.println("<tr><td colspan='5'>No items found</td></tr>");
            } else {
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String itemName = rs.getString("item_name");
                    int price = rs.getInt("price");
                    String image = rs.getString("image");
    %>
                                    <tr>
                                        <td>
                                            <%= id %>
                                        </td>
                                        <td>
                                            <%= itemName %>
                                        </td>
                                        <td>&#8377;
                                            <%= price %>
                                        </td>
                                        <td><img src="images/<%= image %>" alt="<%= itemName %>"></td>
                                        <td>
                                            <a href="DeleteItemServlet?id=<%= id %>" class="btn-delete" onclick="return confirm('Are you sure?');">Delete</a>
                                        </td>
                                    </tr>
                                    <%
                }
            }
        }
    } catch (Exception e) {
        out.println("<tr><td colspan='5' style='color:red;'>ERROR: " + e.getMessage() + "</td></tr>");
        e.printStackTrace();
    } finally {
        try {
            if (rs != null) rs.close();
            if (st != null) st.close();
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    %>

                            </table>

                    </div>

                </body>

                </html>