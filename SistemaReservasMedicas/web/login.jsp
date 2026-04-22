<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Sistema de Reservas</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <h2 class="text-center mb-4">Iniciar Sesión</h2>

            
            <%
                String error = request.getParameter("error");
                String msg = request.getParameter("msg");
                if (error != null && !error.isEmpty()) {
            %>
                <div class="alert alert-danger"><%= error %></div>
            <%
                }
                if (msg != null && !msg.isEmpty()) {
            %>
                <div class="alert alert-success"><%= msg %></div>
            <%
                }
            %>

            
            <form action="LoginServlet" method="post" autocomplete="off">
                <div class="mb-3">
                    <label for="correo" class="form-label">Correo electrónico</label>
                    <input type="email" class="form-control" id="correo" name="correo" 
                           required>
                </div>

                <div class="mb-3">
                    <label for="contrasena" class="form-label">Contraseña</label>
                    <input type="password" class="form-control" id="contrasena" 
                           name="contrasena" required minlength="6">
                </div>

                <button type="submit" class="btn btn-primary w-100">Ingresar</button>
            </form>

            <div class="text-center mt-3">
                <a href="registro.jsp">¿No tienes cuenta? Regístrate aquí</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>
