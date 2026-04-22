package pckcontrolador;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import pckmodelo.cDatabase;

@WebServlet(name = "DefinirHorariosServlet", urlPatterns = {"/DefinirHorariosServlet"})
public class DefinirHorariosServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("rol") == null || !"Medico".equals(session.getAttribute("rol"))) {
            String errorMsg = URLEncoder.encode("Acceso no autorizado", "UTF-8");
            response.sendRedirect("login.jsp?error=" + errorMsg);
            return;
        }

        int idMedico = (int) session.getAttribute("id_usuario");
        String fechaStr = request.getParameter("fecha");   
        String horaInicio = request.getParameter("hora_inicio");
        String horaFin = request.getParameter("hora_fin");       
       
        if (fechaStr == null || horaInicio == null || horaFin == null ||
            fechaStr.isEmpty() || horaInicio.isEmpty() || horaFin.isEmpty()) {
            String errorMsg = URLEncoder.encode("Todos los campos son obligatorios", "UTF-8");
            response.sendRedirect("definirHorarios.jsp?error=" + errorMsg);
            return;
        }

        
        if (horaFin.compareTo(horaInicio) <= 0) {
            String errorMsg = URLEncoder.encode("La hora fin debe ser mayor que la hora inicio", "UTF-8");
            response.sendRedirect("definirHorarios.jsp?error=" + errorMsg);
            return;
        }

        try (Connection conn = new cDatabase().getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO horarios (id_medico, fecha, hora_inicio, hora_fin) VALUES (?,?,?,?)"
            );
            ps.setInt(1, idMedico);
            ps.setDate(2, java.sql.Date.valueOf(fechaStr)); 
            ps.setString(3, horaInicio);
            ps.setString(4, horaFin);

            ps.executeUpdate();
            String successMsg = URLEncoder.encode("Horario agregado correctamente", "UTF-8");
            response.sendRedirect("definirHorarios.jsp?msg=" + successMsg);
        } catch (SQLException e) {
            e.printStackTrace(); 
            String errorMsg = URLEncoder.encode("Error al guardar horario: " + e.getMessage(), "UTF-8");
            response.sendRedirect("definirHorarios.jsp?error=" + errorMsg);
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet para definir horarios de atención de médicos con fecha específica";
    }
}
