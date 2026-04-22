<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, pckmodelo.cDatabase" %>
<!DOCTYPE html>
<html>
<head>
    <title>Historial de Citas - Sistema de Reservas</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<%
    if (session == null || session.getAttribute("rol") == null) {
        response.sendRedirect("login.jsp?error=Acceso no autorizado");
        return;
    }

    String rol = (String) session.getAttribute("rol");
    int idUsuario = (int) session.getAttribute("id_usuario");
%>

<div class="container mt-5">
    <h2 class="mb-4">Historial de Citas</h2>

    <table class="table table-bordered">
        <thead>
            <tr>
                <% if ("Paciente".equals(rol)) { %>
                    <th>Médico</th>
                    <th>Especialidad</th>
                <% } else { %>
                    <th>Paciente</th>
                    <th>Nota Médica</th>
                <% } %>
                <th>Fecha</th>
                <th>Hora</th>
                <th>Estado</th>
            </tr>
        </thead>

        <tbody>
        <%
            try (Connection conn = new cDatabase().getConnection()) {

                PreparedStatement ps;

                if ("Paciente".equals(rol)) {
                    ps = conn.prepareStatement(
                        "SELECT u.nombre AS medico, u.especialidad, c.fecha, c.hora, c.estado " +
                        "FROM citas c JOIN usuarios u ON c.id_medico = u.id_usuario " +
                        "WHERE c.id_paciente=? ORDER BY c.fecha DESC, c.hora DESC"
                    );
                    ps.setInt(1, idUsuario);

                } else {
                    ps = conn.prepareStatement(
                        "SELECT c.id_cita, u.nombre AS paciente, c.fecha, c.hora, c.estado, c.nota " +
                        "FROM citas c JOIN usuarios u ON c.id_paciente = u.id_usuario " +
                        "WHERE c.id_medico=? ORDER BY c.fecha DESC, c.hora DESC"
                    );
                    ps.setInt(1, idUsuario);
                }

                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
        %>
            <tr>
                <% if ("Paciente".equals(rol)) { %>
                    <td><%= rs.getString("medico") %></td>
                    <td><%= rs.getString("especialidad") %></td>
                <% } else { %>
                    <td><%= rs.getString("paciente") %></td>

                    <td>
                        <% if (rs.getString("nota") == null) { %>
                            <a href="agregarNota.jsp?id_cita=<%= rs.getInt("id_cita") %>" 
                               class="btn btn-warning btn-sm">Agregar Nota</a>
                        <% } else { %>
                            <%= rs.getString("nota") %>
                        <% } %>
                    </td>
                <% } %>

                <td><%= rs.getDate("fecha") %></td>
                <td><%= rs.getTime("hora") %></td>
                <td><%= rs.getString("estado") %></td>
            </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='6'>Error cargando historial</td></tr>");
            }
        %>
        </tbody>
    </table>

    <div class="text-center mt-3">
        <% if ("Paciente".equals(rol)) { %>
            <a href="panelPaciente.jsp">Volver al Panel</a>
        <% } else { %>
            <a href="panelMedico.jsp">Volver al Panel</a>
        <% } %>
    </div>
</div>

</body>
</html>
