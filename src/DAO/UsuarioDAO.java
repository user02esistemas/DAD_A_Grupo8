package DAO;

import DTO.UsuarioDTO;
import Interfaces.IUsuario;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import Util.HashUtil;

public class UsuarioDAO extends UnicastRemoteObject implements IUsuario {

    private final Conexion CON;

    public UsuarioDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<UsuarioDTO> listar(String texto) throws RemoteException {

        List<UsuarioDTO> lista = new ArrayList<>();

        String sql = "SELECT idUsuario, username, contrasenia, correo, activo, idRol "
                + "FROM Usuario WHERE username LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new UsuarioDTO(
                            rs.getInt("idUsuario"),
                            rs.getString("username"),
                            rs.getString("contrasenia"),
                            rs.getString("correo"),
                            rs.getBoolean("activo"),
                            rs.getInt("idRol")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al listar usuarios: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
public boolean insertar(UsuarioDTO obj) throws RemoteException {

    boolean resp = false;

    String sql = "INSERT INTO Usuario(username, contrasenia, correo, activo, idRol) "
            + "VALUES(?,?,?,?,?)";

    try (Connection conn = CON.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setString(1, obj.getUsername());

        String hash = HashUtil.generarHash(obj.getContrasenia());
        ps.setString(2, hash);

        ps.setString(3, obj.getCorreo());
        ps.setBoolean(4, obj.isActivo());
        ps.setInt(5, obj.getIdRol());

        if (ps.executeUpdate() > 0) {
            resp = true;
        }

    } catch (Exception e) {

    System.err.println("Error en Servidor: " + e.getMessage());

    String mensaje = e.getMessage();

    if (mensaje != null && (
            mensaje.contains("UNIQUE")
            || mensaje.contains("clave duplicada")
            || mensaje.contains("duplicate")
            || mensaje.contains("duplicada"))) {

        throw new RemoteException("El nombre de usuario ya existe. Ingrese otro.", e);
    }

    throw new RemoteException("Error al insertar usuario: " + e.getMessage(), e);

} finally {

    CON.desconectar();

}
    return resp;
}

    @Override
public boolean editar(UsuarioDTO obj) throws RemoteException {

    boolean resp = false;

    try (Connection conn = CON.conectar()) {

        String contraseniaFinal;

        // Si no escribió nueva contraseña, conservar la actual
        if (obj.getContrasenia() == null || obj.getContrasenia().trim().isEmpty()) {

            String sqlBuscar = "SELECT contrasenia FROM Usuario WHERE idUsuario = ?";

            try (PreparedStatement psBuscar = conn.prepareStatement(sqlBuscar)) {
                psBuscar.setInt(1, obj.getIdUsuario());

                try (ResultSet rs = psBuscar.executeQuery()) {
                    if (rs.next()) {
                        contraseniaFinal = rs.getString("contrasenia");
                    } else {
                        throw new Exception("No se encontró el usuario para editar.");
                    }
                }
            }

        } else {

            // Si escribió nueva contraseña:
            // si ya viene en formato hash, la dejamos
            // si no, la hasheamos
            if (HashUtil.esHash(obj.getContrasenia())) {
                contraseniaFinal = obj.getContrasenia();
            } else {
                contraseniaFinal = HashUtil.generarHash(obj.getContrasenia());
            }
        }

        String sql = "UPDATE Usuario SET username=?, contrasenia=?, correo=?, activo=?, idRol=? "
                + "WHERE idUsuario=?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getUsername());
            ps.setString(2, contraseniaFinal);
            ps.setString(3, obj.getCorreo());
            ps.setBoolean(4, obj.isActivo());
            ps.setInt(5, obj.getIdRol());
            ps.setInt(6, obj.getIdUsuario());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }
        }

    } catch (Exception e) {

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al editar usuario: " + e.getMessage(), e);

    } finally {

        CON.desconectar();

    }

    return resp;
}
    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Usuario WHERE idUsuario=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al eliminar usuario: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public UsuarioDTO buscar(int id) throws RemoteException {

        UsuarioDTO usuario = null;

        String sql = "SELECT idUsuario, username, contrasenia, correo, activo, idRol "
                + "FROM Usuario WHERE idUsuario=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    usuario = new UsuarioDTO(
                            rs.getInt("idUsuario"),
                            rs.getString("username"),
                            rs.getString("contrasenia"),
                            rs.getString("correo"),
                            rs.getBoolean("activo"),
                            rs.getInt("idRol")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al buscar usuario: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return usuario;
    }
    
  @Override
public UsuarioDTO validarLogin(String username, String contrasenia) throws RemoteException {

    UsuarioDTO usuario = null;

    String sql = "SELECT idUsuario, username, contrasenia, correo, activo, idRol "
               + "FROM Usuario "
               + "WHERE username = ? AND activo = 1";

    try (Connection conn = CON.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setString(1, username);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                int idUsuario = rs.getInt("idUsuario");
                String usernameBD = rs.getString("username");
                String contraseniaGuardada = rs.getString("contrasenia");
                String correo = rs.getString("correo");
                boolean activo = rs.getBoolean("activo");
                int idRol = rs.getInt("idRol");

                boolean loginCorrecto = false;

                // Caso 1: ya está hasheada
                if (HashUtil.esHash(contraseniaGuardada)) {

                    loginCorrecto = HashUtil.verificarContrasenia(contrasenia, contraseniaGuardada);

                } else {

                    // Caso 2: aún está en texto plano
                    if (contrasenia.equals(contraseniaGuardada)) {
                        loginCorrecto = true;

                        // convertir automáticamente a hash
                        String nuevoHash = HashUtil.generarHash(contrasenia);

                        String sqlUpdate = "UPDATE Usuario SET contrasenia = ? WHERE idUsuario = ?";

                        try (PreparedStatement psUpdate = conn.prepareStatement(sqlUpdate)) {
                            psUpdate.setString(1, nuevoHash);
                            psUpdate.setInt(2, idUsuario);
                            psUpdate.executeUpdate();
                        }

                        contraseniaGuardada = nuevoHash;
                        System.out.println("Contraseña convertida a hash para el usuario: " + usernameBD);
                    }
                }

                if (loginCorrecto) {
                    usuario = new UsuarioDTO(
                            idUsuario,
                            usernameBD,
                            contraseniaGuardada,
                            correo,
                            activo,
                            idRol
                    );
                }
            }
        }

    } catch (Exception e) {

        System.err.println("Error al validar login: " + e.getMessage());
        throw new RemoteException("Error al validar login: " + e.getMessage(), e);

    } finally {

        CON.desconectar();

    }

    return usuario;
}
}