package pckcontrolador;

import java.io.IOException;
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
import pckmodelo.Notificacion; 

@WebServlet(name = "GestionarCitasServlet", urlPatterns = {"/GestionarCitasServlet"})
public class GestionarCitasServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("rol") == null || !"Medico".equals(session.getAttribute("rol"))) {
            response.sendRedirect("login.jsp?error=Acceso no autorizado");
            return;
        }

        int idMedico = (int) session.getAttribute("id_usuario");
        int idCita = Integer.parseInt(request.getParameter("id_cita"));
        String nuevoEstado = request.getParameter("estado");

        try (Connection conn = new cDatabase().getConnection()) {

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE citas SET estado=? WHERE id_cita=? AND id_medico=?"
            );
            ps.setString(1, nuevoEstado);
            ps.setInt(2, idCita);
            ps.setInt(3, idMedico);

            int filas = ps.executeUpdate();

            if (filas > 0) {

                
                if (nuevoEstado.equals("Confirmada")) {
                    Notificacion.registrar(idMedico, idCita, "Modificacion");
                } 
                else if (nuevoEstado.equals("Cancelada")) {
                    Notificacion.registrar(idMedico, idCita, "Cancelacion");
                } 
                else if (nuevoEstado.equals("Reprogramada")) {
                   
                    Notificacion.registrar(idMedico, idCita, "Modificacion");
                }

                response.sendRedirect("gestionarCitas.jsp?msg=Estado actualizado");

            } else {
                response.sendRedirect("gestionarCitas.jsp?error=No se pudo actualizar la cita");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("gestionarCitas.jsp?error=Error al actualizar cita");
        }
    }
}
