package pckcontrolador;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import pckmodelo.cDatabase;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String correo = request.getParameter("correo");
        String contrasena = request.getParameter("contrasena");

        try (Connection conn = new cDatabase().getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT id_usuario, nombre, rol FROM usuarios WHERE correo=? AND contrasena=?"
            );
            ps.setString(1, correo);
            ps.setString(2, contrasena);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int idUsuario = rs.getInt("id_usuario");
                String nombre = rs.getString("nombre");
                String rol = rs.getString("rol");

                HttpSession session = request.getSession();
                session.setAttribute("id_usuario", idUsuario);
                session.setAttribute("nombre", nombre);
                session.setAttribute("rol", rol);

                if ("Paciente".equals(rol)) {
                    response.sendRedirect("panelPaciente.jsp");
                } else if ("Medico".equals(rol)) {
                    response.sendRedirect("panelMedico.jsp");
                } else {
                    String errorMsg = URLEncoder.encode("Rol desconocido", "UTF-8");
                    response.sendRedirect("login.jsp?error=" + errorMsg);
                }
            } else {
                String errorMsg = URLEncoder.encode("Credenciales inválidas", "UTF-8");
                response.sendRedirect("login.jsp?error=" + errorMsg);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            String errorMsg = URLEncoder.encode("Error en el login", "UTF-8");
            response.sendRedirect("login.jsp?error=" + errorMsg);
        }
    }
}
