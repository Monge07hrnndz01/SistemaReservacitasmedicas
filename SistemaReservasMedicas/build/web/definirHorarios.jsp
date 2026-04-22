<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.sql.*, pckmodelo.cDatabase" %>
<!DOCTYPE html>
<html>
<head>
    <title>Definir Horarios - Sistema de Reservas</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<%
    
    if (session == null || session.getAttribute("rol") == null || !"Medico".equals(session.getAttribute("rol"))) {
        String errorMsg = java.net.URLEncoder.encode("Acceso no autorizado", "UTF-8");
        response.sendRedirect("login.jsp?error=" + errorMsg);
        return;
    }
    int idMedico = (Integer) session.getAttribute("id_usuario");

    
    java.time.LocalDate hoy = java.time.LocalDate.now();
%>

<div class="container mt-5">
    <h2 class="mb-4">Definir Horarios de Atención</h2>

    <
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

    <form action="DefinirHorariosServlet" method="post" accept-charset="UTF-8">
        <input type="hidden" name="id_medico" value="<%= idMedico %>">

        
        <div class="mb-3">
            <label for="fecha" class="form-label">Fecha</label>
            <input type="date" class="form-control" id="fecha" name="fecha"
                   required min="<%= hoy.toString() %>">
        </div>

        
        <div class="mb-3">
            <label for="hora_inicio" class="form-label">Hora inicio</label>
            <input type="time" class="form-control" id="hora_inicio" name="hora_inicio"
                   required>
        </div>

       
        <div class="mb-3">
            <label for="hora_fin" class="form-label">Hora fin</label>
            <input type="time" class="form-control" id="hora_fin" name="hora_fin"
                   required>
        </div>

        <button type="submit" class="btn btn-primary w-100">Guardar Horario</button>
    </form>

    <div class="text-center mt-3">
        <a href="panelMedico.jsp">Volver al Panel</a>
    </div>
</div>

</body>
</html>
