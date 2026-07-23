package DAO;

import DTO.AuditoriaDTO;
import Interfaces.IAuditoria;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AuditoriaDAO extends UnicastRemoteObject implements IAuditoria {

    private final Conexion CON;

    public AuditoriaDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
public List<AuditoriaDTO> listar(String texto) throws RemoteException {

    List<AuditoriaDTO> lista = new ArrayList<>();

    String sql = "SELECT idAuditoria, usuario, accion, tablaAfectada, fechaHora, ipTerminal "
            + "FROM Auditoria "
            + "WHERE usuario LIKE ? "
            + "OR accion LIKE ? "
            + "OR tablaAfectada LIKE ? "
            + "OR ipTerminal LIKE ? "
            + "ORDER BY fechaHora DESC";

    try (Connection conn = CON.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        String filtro = "%" + texto + "%";

        ps.setString(1, filtro);
        ps.setString(2, filtro);
        ps.setString(3, filtro);
        ps.setString(4, filtro);

        try (ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                lista.add(new AuditoriaDTO(
                        rs.getInt("idAuditoria"),
                        rs.getString("usuario"),
                        rs.getString("accion"),
                        rs.getString("tablaAfectada"),
                        rs.getTimestamp("fechaHora"),
                        rs.getString("ipTerminal")
                ));
            }
        }

    } catch (SQLException e) {

        System.err.println("Error en Servidor (SQL): " + e.getMessage());
        throw new RemoteException("Error al listar auditoría: " + e.getMessage(), e);

    } finally {
        CON.desconectar();
    }

    return lista;
}
    @Override
    public boolean insertar(AuditoriaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Auditoria(usuario, accion, tablaAfectada, fechaHora, ipTerminal) "
                + "VALUES(?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getUsuario());
            ps.setString(2, obj.getAccion());
            ps.setString(3, obj.getTablaAfectada());
            ps.setTimestamp(4, obj.getFechaHora());
            ps.setString(5, obj.getIpTerminal());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al insertar auditoría: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean editar(AuditoriaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Auditoria SET usuario=?, accion=?, tablaAfectada=?, "
                + "fechaHora=?, ipTerminal=? WHERE idAuditoria=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getUsuario());
            ps.setString(2, obj.getAccion());
            ps.setString(3, obj.getTablaAfectada());
            ps.setTimestamp(4, obj.getFechaHora());
            ps.setString(5, obj.getIpTerminal());
            ps.setInt(6, obj.getIdAuditoria());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al editar auditoría: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Auditoria WHERE idAuditoria=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al eliminar auditoría: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public AuditoriaDTO buscar(int id) throws RemoteException {

        AuditoriaDTO auditoria = null;

        String sql = "SELECT idAuditoria, usuario, accion, tablaAfectada, fechaHora, ipTerminal "
                + "FROM Auditoria WHERE idAuditoria=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    auditoria = new AuditoriaDTO(
                            rs.getInt("idAuditoria"),
                            rs.getString("usuario"),
                            rs.getString("accion"),
                            rs.getString("tablaAfectada"),
                            rs.getTimestamp("fechaHora"),
                            rs.getString("ipTerminal")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al buscar auditoría: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return auditoria;
    }

}