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
                    <title>Admin Dashboard</title>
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
                        }
                        
                        .sidebar a {
                            color: white;
                            display: block;
                            margin: 10px 0;
                            text-decoration: none;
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
                            width: 80%;
                            border-collapse: collapse;
                            text-align: center;
                        }
                        
                        th {
                            background-color: #800000;
                            color: white;
                        }
                        
                        th,
                        td {
                            padding: 10px;
                            border: 1px solid #ccc;
                        }
                        
                        tr:hover {
                            background-color: #f2f2f2;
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

                        <h2>All Orders</h2>

                        <table>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Item</th>
                                <th>Quantity</th>
                                <th>Total</th>
                            </tr>

                            <%
Connection con = null;
Statement st = null;
ResultSet rs = null;

try {
    con = DBConnection.getConnection();

    if (con == null) {
%>
                                <tr>
                                    <td colspan="5" style="color:red;">

                                    </td>
                                </tr>
                                <%
    } else {

        st = con.createStatement();
        rs = st.executeQuery("SELECT * FROM orders");

        boolean hasData = false;

        while (rs.next()) {
            hasData = true;
%>
                                    <tr>
                                        <td>
                                            <%= rs.getInt("id") %>
                                        </td>
                                        <td>
                                            <%= rs.getString("name") %>
                                        </td>
                                        <td>
                                            <%= rs.getString("item") %>
                                        </td>
                                        <td>
                                            <%= rs.getInt("quantity") %>
                                        </td>
                                        <td>&#8377;
                                            <%= rs.getInt("total") %>
                                        </td>
                                    </tr>
                                    <%
        }

        if (!hasData) {
%>
                                        <tr>
                                            <td colspan="5" style="color:blue;">
                                                No orders found
                                            </td>
                                        </tr>
                                        <%
        }
    }

} catch (Exception e) {
%>
                                            <tr>
                                                <td colspan="5" style="color:red;">
                                                    ❌ ERROR:
                                                    <%= e.getMessage() %>
                                                </td>
                                            </tr>
                                            <%
} finally {
    try { if (rs != null) rs.close(); } catch(Exception e) {}
    try { if (st != null) st.close(); } catch(Exception e) {}
    try { if (con != null) con.close(); } catch(Exception e) {}
}
%>

                        </table>

                    </div>

                </body>

                </html>