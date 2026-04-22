<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, pckmodelo.cDatabase" %>
<!DOCTYPE html>
<html>
<head>
    <title>Gestionar Citas - Sistema de Reservas</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<%
    
    if (session == null || session.getAttribute("rol") == null || !"Medico".equals(session.getAttribute("rol"))) {
        response.sendRedirect("login.jsp?error=Acceso no autorizado");
        return;
    }
    int idMedico = (int) session.getAttribute("id_usuario");

    String error = request.getParameter("error");
    String msg = request.getParameter("msg");
%>

<div class="container mt-5">
    <h2 class="mb-4">Gestionar Citas</h2>

    
    <% if (error != null && !error.isEmpty()) { %>
        <div class="alert alert-danger"><%= error %></div>
    <% } %>

    <% if (msg != null && !msg.isEmpty()) { %>
        <div class="alert alert-success"><%= msg %></div>
    <% } %>

    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Paciente</th>
                <th>Fecha</th>
                <th>Hora</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
        <%
            try (Connection conn = new cDatabase().getConnection()) {
                PreparedStatement ps = conn.prepareStatement(
                    "SELECT c.id_cita, u.nombre AS paciente, c.fecha, c.hora, c.estado " +
                    "FROM citas c JOIN usuarios u ON c.id_paciente = u.id_usuario " +
                    "WHERE c.id_medico=? ORDER BY c.fecha DESC"
                );
                ps.setInt(1, idMedico);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    int idCita = rs.getInt("id_cita");
        %>
            <tr>
                <td><%= rs.getString("paciente") %></td>
                <td><%= rs.getDate("fecha") %></td>
                <td><%= rs.getTime("hora") %></td>
                <td><%= rs.getString("estado") %></td>

                <td>

                    
                    <form action="GestionarCitasServlet" method="post" class="d-inline" accept-charset="UTF-8">
                        <input type="hidden" name="id_cita" value="<%= idCita %>">
                        <input type="hidden" name="estado" value="Confirmada">
                        <button type="submit" class="btn btn-success btn-sm">Confirmar</button>
                    </form>

                    
                    <form action="GestionarCitasServlet" method="post" class="d-inline" accept-charset="UTF-8">
                        <input type="hidden" name="id_cita" value="<%= idCita %>">
                        <input type="hidden" name="estado" value="Cancelada">
                        <button type="submit" class="btn btn-danger btn-sm">Cancelar</button>
                    </form>

                    
                    <a href="reprogramarCita.jsp?id_cita=<%= idCita %>" 
                       class="btn btn-warning btn-sm">Reprogramar</a>

                </td>
            </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='5'>Error cargando citas</td></tr>");
            }
        %>
        </tbody>
    </table>

    <div class="text-center mt-3">
        <a href="panelMedico.jsp">Volver al Panel</a>
    </div>
</div>

</body>
</html>
