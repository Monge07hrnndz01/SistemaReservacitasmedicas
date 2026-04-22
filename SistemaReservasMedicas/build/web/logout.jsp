<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cerrar Sesión - Sistema de Reservas</title>
    <meta http-equiv="refresh" content="2;url=login.jsp?msg=Sesión cerrada correctamente">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<%
    HttpSession sesion = request.getSession(false);
    if (sesion != null) {
        sesion.invalidate(); 
    }
%>

<div class="container mt-5">
    <div class="alert alert-info text-center">
        Cerrando sesión... serás redirigido al login.
    </div>
</div>

</body>
</html>
