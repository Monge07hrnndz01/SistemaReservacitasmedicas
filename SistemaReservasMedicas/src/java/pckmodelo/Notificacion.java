package pckmodelo;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class Notificacion {

    public static void registrar(int idUsuario, int idCita, String accion) {
        try (Connection conn = new cDatabase().getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO notificaciones (id_usuario, id_cita, accion) VALUES (?, ?, ?)"
            );
            ps.setInt(1, idUsuario);
            ps.setInt(2, idCita);
            ps.setString(3, accion); // 'Alta', 'Modificacion', 'Cancelacion'
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
