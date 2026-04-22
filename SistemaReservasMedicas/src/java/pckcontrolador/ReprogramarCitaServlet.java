package pckcontrolador;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import pckmodelo.cDatabase;
import pckmodelo.Notificacion; 

@WebServlet("/ReprogramarCitaServlet")
public class ReprogramarCitaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Validar sesión del médico
        if (session == null || session.getAttribute("rol") == null || !"Medico".equals(session.getAttribute("rol"))) {
            response.sendRedirect("login.jsp?error=Acceso no autorizado");
            return;
        }

        int idMedico = (int) session.getAttribute("id_usuario");

        int idCita = Integer.parseInt(request.getParameter("id_cita"));
        String nuevaFecha = request.getParameter("fecha");
        String nuevaHora = request.getParameter("hora");

        try (Connection conn = new cDatabase().getConnection()) {

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE citas SET fecha=?, hora=?, estado='Reprogramada' WHERE id_cita=?"
            );
            ps.setString(1, nuevaFecha);
            ps.setString(2, nuevaHora);
            ps.setInt(3, idCita);

            ps.executeUpdate();

            
            Notificacion.registrar(idMedico, idCita, "Modificacion");

            String msg = URLEncoder.encode("Cita reprogramada correctamente", "UTF-8");
            response.sendRedirect("gestionarCitas.jsp?msg=" + msg);

        } catch (Exception e) {
            e.printStackTrace();
            String error = URLEncoder.encode("Error al reprogramar cita", "UTF-8");
            response.sendRedirect("gestionarCitas.jsp?error=" + error);
        }
    }
}
