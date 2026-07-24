package DAO;

import DTO.NotificacionDTO;
import Interfaces.INotificacion;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NotificacionDAO extends UnicastRemoteObject implements INotificacion {

    private final Conexion CON;

    public NotificacionDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<NotificacionDTO> listar(String texto) throws RemoteException {

        List<NotificacionDTO> lista = new ArrayList<>();

        String sql = "SELECT idNotificacion, mensaje, fechaEnvio, leido, "
                + "tipoNotificacion, idPedido "
                + "FROM Notificacion "
                + "WHERE mensaje LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new NotificacionDTO(
                            rs.getInt("idNotificacion"),
                            rs.getString("mensaje"),
                            rs.getTimestamp("fechaEnvio"),
                            rs.getBoolean("leido"),
                            rs.getString("tipoNotificacion"),
                            rs.getInt("idPedido")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar notificaciones: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(NotificacionDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Notificacion("
                + "mensaje, fechaEnvio, leido, tipoNotificacion, idPedido)"
                + " VALUES(?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getMensaje());
            ps.setTimestamp(2, obj.getFechaEnvio());
            ps.setBoolean(3, obj.isLeido());
            ps.setString(4, obj.getTipoNotificacion());
            ps.setInt(5, obj.getIdPedido());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar notificación: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(NotificacionDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Notificacion SET "
                + "mensaje=?, "
                + "fechaEnvio=?, "
                + "leido=?, "
                + "tipoNotificacion=?, "
                + "idPedido=? "
                + "WHERE idNotificacion=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getMensaje());
            ps.setTimestamp(2, obj.getFechaEnvio());
            ps.setBoolean(3, obj.isLeido());
            ps.setString(4, obj.getTipoNotificacion());
            ps.setInt(5, obj.getIdPedido());
            ps.setInt(6, obj.getIdNotificacion());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar notificación: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Notificacion WHERE idNotificacion=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar notificación: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public NotificacionDTO buscar(int id) throws RemoteException {

        NotificacionDTO notificacion = null;

        String sql = "SELECT idNotificacion, mensaje, fechaEnvio, leido, "
                + "tipoNotificacion, idPedido "
                + "FROM Notificacion WHERE idNotificacion=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    notificacion = new NotificacionDTO(
                            rs.getInt("idNotificacion"),
                            rs.getString("mensaje"),
                            rs.getTimestamp("fechaEnvio"),
                            rs.getBoolean("leido"),
                            rs.getString("tipoNotificacion"),
                            rs.getInt("idPedido")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar notificación: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return notificacion;
    }
    @Override
public List<NotificacionDTO> listarPorRepartidor(String texto, int idRepartidor) throws RemoteException {

    List<NotificacionDTO> lista = new ArrayList<>();

    String sql = "SELECT n.idNotificacion, n.mensaje, n.fechaEnvio, n.leido, "
            + "n.tipoNotificacion, n.idPedido "
            + "FROM Notificacion n "
            + "INNER JOIN PedidoDelivery p ON n.idPedido = p.idPedido "
            + "WHERE p.idRepartidor = ? "
            + "AND (n.mensaje LIKE ? OR n.tipoNotificacion LIKE ?) "
            + "ORDER BY n.fechaEnvio DESC";

    try (Connection conn = CON.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, idRepartidor);
        ps.setString(2, "%" + texto + "%");
        ps.setString(3, "%" + texto + "%");

        try (ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                lista.add(new NotificacionDTO(
                        rs.getInt("idNotificacion"),
                        rs.getString("mensaje"),
                        rs.getTimestamp("fechaEnvio"),
                        rs.getBoolean("leido"),
                        rs.getString("tipoNotificacion"),
                        rs.getInt("idPedido")
                ));
            }
        }

    } catch (SQLException e) {

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al listar notificaciones por repartidor: " + e.getMessage(), e);

    } finally {
        CON.desconectar();
    }

    return lista;
}
}