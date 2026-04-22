<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.sql.*, pckmodelo.cDatabase, java.time.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Agendar Cita - Sistema de Reservas</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<%
    
    if (session == null || session.getAttribute("rol") == null || !"Paciente".equals(session.getAttribute("rol"))) {
        String errorMsg = java.net.URLEncoder.encode("Acceso no autorizado", "UTF-8");
        response.sendRedirect("login.jsp?error=" + errorMsg);
        return;
    }
    int idPaciente = (Integer) session.getAttribute("id_usuario");

    
    LocalDate hoy = LocalDate.now();
%>

<div class="container mt-5">
    <h2 class="mb-4">Agendar Nueva Cita</h2>

    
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

    
    <form action="AgendarCitaServlet" method="post" accept-charset="UTF-8">
        <input type="hidden" name="id_paciente" value="<%= idPaciente %>">

        
        <div class="mb-3">
            <label for="id_medico" class="form-label">Seleccione Médico</label>
            <select class="form-select" id="id_medico" name="id_medico" required
                    onchange="location.href='agendarCita.jsp?id_medico='+this.value+'&fecha='+document.getElementById('fecha').value">
                <option value="">Seleccione...</option>
                <%
                    try (Connection conn = new cDatabase().getConnection()) {
                        PreparedStatement ps = conn.prepareStatement(
                            "SELECT id_usuario, nombre, especialidad FROM usuarios WHERE rol='Medico'"
                        );
                        ResultSet rs = ps.executeQuery();
                        while (rs.next()) {
                            int idMedico = rs.getInt("id_usuario");
                            String nombre = rs.getString("nombre");
                            String especialidad = rs.getString("especialidad");
                            String selected = (request.getParameter("id_medico") != null 
                                               && request.getParameter("id_medico").equals(String.valueOf(idMedico))) 
                                               ? "selected" : "";
                %>
                    <option value="<%= idMedico %>" <%= selected %>>
                        Dr(a). <%= nombre %> - <%= especialidad %>
                    </option>
                <%
                        }
                    } catch (Exception e) {
                        out.println("<option>Error cargando médicos</option>");
                    }
                %>
            </select>
        </div>

      
        <div class="mb-3">
            <label for="fecha" class="form-label">Fecha</label>
            <input type="date" class="form-control" id="fecha" name="fecha"
                   value="<%= (request.getParameter("fecha")!=null)?request.getParameter("fecha"):"" %>"
                   min="<%= hoy.toString() %>"
                   required
                   onchange="location.href='agendarCita.jsp?id_medico='+document.getElementById('id_medico').value+'&fecha='+this.value">
        </div>

        
        <div class="mb-3">
            <label for="hora" class="form-label">Hora disponible</label>
            <select class="form-select" id="hora" name="hora" required>
                <option value="">Seleccione...</option>
                <%
                    String idMedicoSelStr = request.getParameter("id_medico");
                    String fechaSelStr = request.getParameter("fecha");
                    if (idMedicoSelStr != null && !idMedicoSelStr.isEmpty() &&
                        fechaSelStr != null && !fechaSelStr.isEmpty()) {

                        int idMedicoSel = Integer.parseInt(idMedicoSelStr);
                        LocalDate fechaSel = LocalDate.parse(fechaSelStr);

                        try (Connection conn = new cDatabase().getConnection()) {
                            PreparedStatement ps = conn.prepareStatement(
                                "SELECT hora_inicio, hora_fin FROM horarios WHERE id_medico=? AND fecha=?"
                            );
                            ps.setInt(1, idMedicoSel);
                            ps.setDate(2, java.sql.Date.valueOf(fechaSel));
                            ResultSet rs = ps.executeQuery();

                            boolean encontrado = false;
                            while (rs.next()) {
                                encontrado = true;
                                LocalTime inicio = rs.getTime("hora_inicio").toLocalTime();
                                LocalTime fin = rs.getTime("hora_fin").toLocalTime();

                                out.println("<option disabled>Disponible el " + fechaSel +
                                            " de " + inicio + " a " + fin + "</option>");

                                LocalTime hora = inicio;
                                while (!hora.isAfter(fin)) {
                %>
                                    <option value="<%= hora.toString() %>"><%= hora.toString() %></option>
                <%
                                    hora = hora.plusMinutes(30);
                                }
                            }
                            if (!encontrado) {
                                out.println("<option disabled>No hay horarios disponibles para " + fechaSel + "</option>");
                            }
                        } catch (Exception e) {
                            out.println("<option>Error cargando horarios</option>");
                        }
                    }
                %>
            </select>
        </div>

        
        <button type="submit" class="btn btn-success w-100">Agendar</button>
    </form>

    <div class="text-center mt-3">
        <a href="panelPaciente.jsp">Volver al Panel</a>
    </div>
</div>

</body>
</html>
