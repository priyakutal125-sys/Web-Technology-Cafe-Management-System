<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
        <%@ page import="com.cafe.DBConnection" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Order - Mini Cafe</title>
                <link rel="stylesheet" href="css/style.css">
            </head>

            <body>

                <!-- Header -->
                <header>
                    <h1>Mini Cafe</h1>
                    <nav>
                        <a href="index.jsp">Home</a>
                        <a href="login.jsp">Login</a>
                    </nav>
                </header>

                <!-- Order Section -->
                <section class="menu">
                    <h2>Place Your Order</h2>

                    <!-- Items with Images -->
                    <div class="items">
                        <%
                Connection con = null;
                Statement st = null;
                ResultSet rs = null;
                boolean hasItems = false;

                try {
                    con = DBConnection.getConnection();
                    if (con != null) {
                        st = con.createStatement();
                        rs = st.executeQuery("SELECT item_name, price, image FROM items ORDER BY id");
                        while (rs.next()) {
                            hasItems = true;
            %>
                            <div class="item">
                                <img src="images/<%= rs.getString(" image ") %>" alt="<%= rs.getString(" item_name ") %>">
                                <h3>
                                    <%= rs.getString("item_name") %>
                                </h3>
                                <p>&#8377;
                                    <%= rs.getInt("price") %>
                                </p>
                            </div>
                            <%
                        }
                    }
                } catch (Exception e) {
                    out.println("<p style='color:red;'>Unable to load items.</p>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (st != null) st.close(); } catch (Exception e) {}
                    try { if (con != null) con.close(); } catch (Exception e) {}
                }
            %>

                                <% if (!hasItems) { %>
                                    <p>No items available right now.</p>
                                    <% } %>
                    </div>

                    <!-- Order Form -->
                    <div style="margin-top:30px; background-color: rgba(255, 255, 255, 0.9); padding: 30px; border-radius: 10px; max-width: 400px; margin-left: auto; margin-right: auto;">

                        <form action="OrderServlet" method="post" style="text-align: left;">

                            <label>Your Name:</label><br>
                            <input type="text" name="name" required style="width: 100%; padding: 10px; margin: 8px 0 15px 0; border: 1px solid #ccc; border-radius: 5px;"><br>

                            <label>Select Item:</label><br>
                            <select name="item" required style="width: 100%; padding: 10px; margin: 8px 0 15px 0; border: 1px solid #ccc; border-radius: 5px;">
                    <option value="">--Select--</option>
                    <%
                        Connection con2 = null;
                        Statement st2 = null;
                        ResultSet rs2 = null;
                        try {
                            con2 = DBConnection.getConnection();
                            if (con2 != null) {
                                st2 = con2.createStatement();
                                rs2 = st2.executeQuery("SELECT item_name, price FROM items ORDER BY id");
                                while (rs2.next()) {
                    %>
                                    <option value="<%= rs2.getString("item_name") %>"><%= rs2.getString("item_name") %> (&#8377;<%= rs2.getInt("price") %>)</option>
                    <%
                                }
                            }
                        } catch (Exception e) {
                            out.println("<option value=''>Unable to load items</option>");
                        } finally {
                            try { if (rs2 != null) rs2.close(); } catch (Exception e) {}
                            try { if (st2 != null) st2.close(); } catch (Exception e) {}
                            try { if (con2 != null) con2.close(); } catch (Exception e) {}
                        }
                    %>
                </select><br>

                            <label>Quantity:</label><br>
                            <input type="number" name="quantity" min="1" required style="width: 100%; padding: 10px; margin: 8px 0 15px 0; border: 1px solid #ccc; border-radius: 5px;"><br>

                            <button type="submit" style="width: 100%; padding: 12px; font-size: 16px; cursor: pointer;">Place Order</button>

                        </form>

                    </div>

                </section>

                <!-- Footer -->
                <footer>
                    <p>© 2026 Mini Cafe</p>
                </footer>

            </body>

            </html>