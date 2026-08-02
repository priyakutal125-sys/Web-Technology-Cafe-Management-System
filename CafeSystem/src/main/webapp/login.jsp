<%@ page language="java" contentType="text/html; charset=UTF-8"%>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Login - Mini Cafe</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>

        <!-- Header -->
        <header>
            <h1> Mini Cafe</h1>
            <nav>
                <a href="index.html">Home</a>
                <a href="order.jsp">Order</a>
                <a href="login.jsp">Login</a>
                <a href="register.jsp">Register</a>
            </nav>
        </header>

        <!-- Login Section -->
        <section class="menu">

            <h2>Admin Login</h2>

            <div style="margin-top:30px;">
                <table border: 1px ;>
                    <form action="LoginServlet" method="post">

                        <label>Username:</label><br>
                        <input type="text" name="username" required><br><br>

                        <label>Password:</label><br>
                        <input type="password" name="password" required><br><br>

                        <button type="submit">Login</button>

                    </form>
                </table>
                <!-- Error Message -->
                <p style="color:red; margin-top:10px;">
                    <%
                    String error = request.getParameter("error");
                    if(error != null){
                        out.println("Invalid Username or Password!");
                    }
                %>
                </p>

            </div>

        </section>

        <!-- Footer -->
        <footer>
            <p>© 2026 Mini Cafe</p>
        </footer>

    </body>

    </html>