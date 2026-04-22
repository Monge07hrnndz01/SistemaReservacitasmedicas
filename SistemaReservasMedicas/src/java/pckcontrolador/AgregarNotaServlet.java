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

import pckmodelo.cDatabase;

@WebServlet("/AgregarNotaServlet")
public class AgregarNotaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int idCita = Integer.parseInt(request.getParameter("id_cita"));
        String nota = request.getParameter("nota");

        try (Connection conn = new cDatabase().getConnection()) {

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE citas SET nota=? WHERE id_cita=?"
            );
            ps.setString(1, nota);
            ps.setInt(2, idCita);
            ps.executeUpdate();

            String msg = URLEncoder.encode("Nota médica guardada correctamente", "UTF-8");
            response.sendRedirect("historialCitas.jsp?msg=" + msg);

        } catch (Exception e) {
            e.printStackTrace();
            String error = URLEncoder.encode("Error al guardar nota", "UTF-8");
            response.sendRedirect("historialCitas.jsp?error=" + error);
        }
    }
}
