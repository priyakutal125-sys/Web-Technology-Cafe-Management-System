<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*" %>
        <%@ page import="com.cafe.DBConnection" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Mini Cafe</title>
                <link rel="stylesheet" href="css/style.css">
            </head>

            <body>

                <header>
                    <h1> Mini Cafe</h1>
                    <nav>
                        <a href="index.jsp">Home</a>
                        <a href="order.jsp">Order</a>
                        <a href="login.jsp">Login</a>
                    </nav>
                </header>

                <section class="hero">
                    <h2>Welcome to Mini Cafe</h2>
                    <p>Fresh Coffee | Tasty Food | Best Experience</p>
                    <a href="order.jsp">
                        <button>Order Now</button>
                    </a>
                </section>

                <section class="menu">
                    <h2>Our Popular Items</h2>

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
                    out.println("<p style='color:red;'>Unable to load items right now.</p>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (st != null) st.close(); } catch (Exception e) {}
                    try { if (con != null) con.close(); } catch (Exception e) {}
                }

                if (!hasItems) {
                    out.println("<p>No items available right now.</p>");
                }
            %>
                    </div>
                </section>

                <footer>
                    <p>© 2026 Mini Cafe | All Rights Reserved</p>
                </footer>

            </body>

            </html>