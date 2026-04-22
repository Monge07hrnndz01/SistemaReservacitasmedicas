package pckcontrolador;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import pckmodelo.cDatabase;

@WebServlet(name = "RegistroUsuarioServlet", urlPatterns = {"/RegistroUsuarioServlet"})
public class RegistroUsuarioServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String contrasena = request.getParameter("contrasena");
        String rol = request.getParameter("rol"); // Paciente o Medico
        String especialidad = request.getParameter("especialidad");
        String telefono = request.getParameter("telefono");
        String direccion = request.getParameter("direccion");

        
        System.out.println("ROL recibido: " + rol);

        
        if (nombre == null || nombre.isEmpty() ||
            correo == null || correo.isEmpty() ||
            contrasena == null || contrasena.isEmpty()) {
            response.sendRedirect("registro.jsp?error=Todos los campos obligatorios deben completarse");
            return;
        }

        if (rol == null || rol.isEmpty()) {
            response.sendRedirect("registro.jsp?error=Debe seleccionar un rol");
            return;
        }

        if ("Medico".equals(rol) && (especialidad == null || especialidad.isEmpty())) {
            response.sendRedirect("registro.jsp?error=Debe indicar la especialidad del médico");
            return;
        }

        try (Connection conn = new cDatabase().getConnection()) {
            
            PreparedStatement psCheck = conn.prepareStatement("SELECT 1 FROM usuarios WHERE correo=?");
            psCheck.setString(1, correo);
            ResultSet rs = psCheck.executeQuery();

            if (rs.next()) {
                response.sendRedirect("registro.jsp?error=Correo ya registrado");
            } else {
                PreparedStatement psInsert = conn.prepareStatement(
                    "INSERT INTO usuarios (nombre, correo, contrasena, rol, especialidad, telefono, direccion) VALUES (?,?,?,?,?,?,?)"
                );
                psInsert.setString(1, nombre);
                psInsert.setString(2, correo);
                psInsert.setString(3, contrasena);
                psInsert.setString(4, rol);

                if ("Medico".equals(rol)) {
                    psInsert.setString(5, especialidad);
                } else {
                    psInsert.setNull(5, java.sql.Types.VARCHAR);
                }

                psInsert.setString(6, telefono != null ? telefono : "");
                psInsert.setString(7, direccion != null ? direccion : "");

                psInsert.executeUpdate();
                response.sendRedirect("login.jsp?msg=Registro exitoso");
            }
        } catch (SQLException e) {
            e.printStackTrace(System.out);
            response.sendRedirect("registro.jsp?error=Error en el registro");
        }
    }
}
