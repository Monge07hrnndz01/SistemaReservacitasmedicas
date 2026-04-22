package pckcontrolador;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import pckmodelo.cDatabase;
import pckmodelo.Notificacion;

@WebServlet(name = "AgendarCitaServlet", urlPatterns = {"/AgendarCitaServlet"})
public class AgendarCitaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("rol") == null || !"Paciente".equals(session.getAttribute("rol"))) {
            String errorMsg = URLEncoder.encode("Acceso no autorizado", "UTF-8");
            response.sendRedirect("login.jsp?error=" + errorMsg);
            return;
        }

        Object idPacienteObj = session.getAttribute("id_usuario");
        if (idPacienteObj == null) {
            String errorMsg = URLEncoder.encode("Sesión inválida", "UTF-8");
            response.sendRedirect("login.jsp?error=" + errorMsg);
            return;
        }
        int idPaciente = (int) idPacienteObj;

        int idMedico = Integer.parseInt(request.getParameter("id_medico"));
        String fechaStr = request.getParameter("fecha");
        String horaStr = request.getParameter("hora");

        Connection conn = null;

        try {
            conn = new cDatabase().getConnection();
            conn.setAutoCommit(false); 
            if (fechaStr == null || horaStr == null || fechaStr.isEmpty() || horaStr.isEmpty()) {
                conn.rollback();
                String errorMsg = URLEncoder.encode("Debe seleccionar fecha y hora", "UTF-8");
                response.sendRedirect("agendarCita.jsp?error=" + errorMsg);
                return;
            }

            LocalDate fechaCita = LocalDate.parse(fechaStr);
            LocalTime horaCita = LocalTime.parse(horaStr);

            
            PreparedStatement psHorario = conn.prepareStatement(
                "SELECT hora_inicio, hora_fin FROM horarios WHERE id_medico=? AND fecha=? FOR UPDATE"
            );
            psHorario.setInt(1, idMedico);
            psHorario.setDate(2, java.sql.Date.valueOf(fechaCita));
            ResultSet rsHorario = psHorario.executeQuery();

            boolean disponible = false;
            while (rsHorario.next()) {
                LocalTime inicio = rsHorario.getTime("hora_inicio").toLocalTime();
                LocalTime fin = rsHorario.getTime("hora_fin").toLocalTime();

                if (!horaCita.isBefore(inicio) && !horaCita.isAfter(fin)) {
                    disponible = true;
                    break;
                }
            }

            if (!disponible) {
                conn.rollback();
                String errorMsg = URLEncoder.encode("El médico no tiene disponibilidad en esa fecha/horario", "UTF-8");
                response.sendRedirect("agendarCita.jsp?error=" + errorMsg + "&id_medico=" + idMedico + "&fecha=" + fechaStr);
                return;
            }

            // Insertar cita
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO citas(id_paciente, id_medico, fecha, hora, estado) VALUES (?,?,?,?,?)",
                PreparedStatement.RETURN_GENERATED_KEYS
            );
            ps.setInt(1, idPaciente);
            ps.setInt(2, idMedico);
            ps.setDate(3, java.sql.Date.valueOf(fechaCita));
            ps.setString(4, horaStr);
            ps.setString(5, "Pendiente");

            ps.executeUpdate();

           
            ResultSet rs = ps.getGeneratedKeys();
            int idCitaGenerada = 0;
            if (rs.next()) {
                idCitaGenerada = rs.getInt(1);
            }

           
            Notificacion.registrar(idPaciente, idCitaGenerada, "Alta");

            conn.commit(); 

            String successMsg = URLEncoder.encode("Cita agendada correctamente", "UTF-8");
            response.sendRedirect("historialCitas.jsp?msg=" + successMsg);

        } catch (SQLException e) {
            e.printStackTrace();
            try { if (conn != null) conn.rollback(); } catch (Exception ex) {}
            String errorMsg = URLEncoder.encode("Error al agendar cita", "UTF-8");
            response.sendRedirect("agendarCita.jsp?error=" + errorMsg);
        } finally {
            try { if (conn != null) conn.setAutoCommit(true); } catch (Exception ex) {}
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet para agendar citas con fecha específica";
    }
}
