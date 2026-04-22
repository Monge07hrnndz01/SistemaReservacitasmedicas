<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, pckmodelo.cDatabase" %>

<!DOCTYPE html>
<html>
<head>
    <title>Notificaciones</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<%
    if (session == null || session.getAttribute("id_usuario") == null) {
        response.sendRedirect("login.jsp?error=Acceso no autorizado");
        return;
    }

    int idUsuario = (int) session.getAttribute("id_usuario");
%>

<div class="container mt-5">
    <h2 class="mb-4">Notificaciones</h2>

    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Acción</th>
                <th>ID Cita</th>
                <th>Fecha y Hora</th>
            </tr>
        </thead>
        <tbody>
        <%
            try (Connection conn = new cDatabase().getConnection()) {
                PreparedStatement ps = conn.prepareStatement(
                    "SELECT accion, id_cita, fecha_hora FROM notificaciones WHERE id_usuario=? ORDER BY fecha_hora DESC"
                );
                ps.setInt(1, idUsuario);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
        %>
            <tr>
                <td><%= rs.getString("accion") %></td>
                <td><%= rs.getInt("id_cita") %></td>
                <td><%= rs.getTimestamp("fecha_hora") %></td>
            </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='3'>Error cargando notificaciones</td></tr>");
            }
        %>
        </tbody>
    </table>

    <div class="text-center mt-3">
        <a href="panelPaciente.jsp">Volver al Panel</a>
    </div>
</div>

</body>
</html>
