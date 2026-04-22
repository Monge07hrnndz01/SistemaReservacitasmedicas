<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, pckmodelo.cDatabase" %>

<%
    int idCita = Integer.parseInt(request.getParameter("id_cita"));

    Connection conn = new cDatabase().getConnection();
    PreparedStatement ps = conn.prepareStatement(
        "SELECT fecha, hora FROM citas WHERE id_cita=?"
    );
    ps.setInt(1, idCita);
    ResultSet rs = ps.executeQuery();

    String fechaActual = "";
    String horaActual = "";

    if (rs.next()) {
        fechaActual = rs.getString("fecha");
        horaActual = rs.getString("hora");
    }

    
    java.time.LocalDate hoy = java.time.LocalDate.now();
%>

<html>
<head>
    <title>Reprogramar Cita</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <h2>Reprogramar Cita</h2>

    <form action="ReprogramarCitaServlet" method="post" accept-charset="UTF-8">
        <input type="hidden" name="id_cita" value="<%= idCita %>">

        <div class="mb-3">
            <label class="form-label">Nueva Fecha</label>
            <input type="date" name="fecha" class="form-control"
                   value="<%= fechaActual %>"
                   min="<%= hoy.toString() %>"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">Nueva Hora</label>
            <input type="time" name="hora" class="form-control"
                   value="<%= horaActual %>"
                   required>
        </div>

        <button type="submit" class="btn btn-primary w-100">Guardar Cambios</button>
    </form>

    <div class="text-center mt-3">
        <a href="gestionarCitas.jsp">Volver</a>
    </div>
</div>

</body>
</html>
