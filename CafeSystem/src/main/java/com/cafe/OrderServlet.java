package com.cafe;

import java.io.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String item = request.getParameter("item");
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        int price = 0;

        int total = price * quantity;

        boolean isInserted = false;

        try {
            Connection con = DBConnection.getConnection();

            if(con == null){
                throw new Exception("Connection is NULL");
            }

            String priceQuery = "SELECT price FROM items WHERE item_name = ?";
            PreparedStatement pricePs = con.prepareStatement(priceQuery);
            pricePs.setString(1, item);
            ResultSet priceRs = pricePs.executeQuery();

            if (priceRs.next()) {
                price = priceRs.getInt("price");
            } else {
                throw new Exception("Selected item is not available");
            }

            total = price * quantity;

            String query = "INSERT INTO orders(name, item, quantity, total) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, name);
            ps.setString(2, item);
            ps.setInt(3, quantity);
            ps.setInt(4, total);

            int rows = ps.executeUpdate();

            if(rows > 0){
                isInserted = true;
            }

            ps.close();
            priceRs.close();
            pricePs.close();
            con.close();

        } catch(Exception e) {
            out.println("<h3 style='color:red;'> ERROR: " + e.getMessage() + "</h3>");
            e.printStackTrace();
        }

        // UI DESIGN
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Order Status</title>");

        out.println("<style>");
        out.println("body {"
                + "background-color: #f8f1f1;"
                + "font-family: Arial, sans-serif;"
                + "text-align: center;"
                + "padding-top: 100px;"
                + "}");

        out.println("h2 { font-size: 32px; }");
        out.println(".success { color: green; }");
        out.println(".error { color: red; }");

        out.println(".amount {"
                + "font-size: 22px;"
                + "margin: 20px;"
                + "}");

        out.println(".message {"
                + "color: #800000;"
                + "font-size: 20px;"
                + "margin-top: 20px;"
                + "}");

        out.println(".btn {"
                + "background-color: #800000;"
                + "color: white;"
                + "padding: 12px 25px;"
                + "text-decoration: none;"
                + "border-radius: 6px;"
                + "display: inline-block;"
                + "margin-top: 30px;"
                + "}");

        out.println("</style>");
        out.println("</head>");

        out.println("<body>");

        if(isInserted){
            out.println("<h2 class='success'>Order Saved Successfully!</h2>");
        } else {
            out.println("<h2 class='error'>Order Failed! Check Database</h2>");
        }

        out.println("<div class='amount'>Total Amount: Rs. " + total + "</div>");
        out.println("<div class='message'>Thank you for ordering! We are providing our best service.</div>");

        out.println("<a href='index.jsp' class='btn'>Go Home</a>");

        out.println("</body>");
        out.println("</html>");
    }
}