package DAO;

import DTO.HistorialPedidoDeliveryDTO;
import Interfaces.IHistorialPedidoDelivery;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HistorialPedidoDeliveryDAO extends UnicastRemoteObject implements IHistorialPedidoDelivery {

    private final Conexion CON;

    public HistorialPedidoDeliveryDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<HistorialPedidoDeliveryDTO> listar(String texto) throws RemoteException {
        List<HistorialPedidoDeliveryDTO> lista = new ArrayList<>();
        String sql = "SELECT idHistorial, idPedido, estadoAnterior, estadoNuevo, fechaCambio, "
                + "idUsuario, observacion "
                + "FROM HistorialPedidoDelivery "
                + "WHERE estadoNuevo LIKE ? OR observacion LIKE ? "
                + "ORDER BY fechaCambio DESC, idHistorial DESC";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");
            ps.setString(2, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearHistorial(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar historial de delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return lista;
    }

    @Override
    public List<HistorialPedidoDeliveryDTO> listarPorPedido(int idPedido) throws RemoteException {
        List<HistorialPedidoDeliveryDTO> lista = new ArrayList<>();
        String sql = "SELECT idHistorial, idPedido, estadoAnterior, estadoNuevo, fechaCambio, "
                + "idUsuario, observacion "
                + "FROM HistorialPedidoDelivery "
                + "WHERE idPedido = ? ORDER BY fechaCambio DESC, idHistorial DESC";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idPedido);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearHistorial(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar historial por pedido: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return lista;
    }

    @Override
    public boolean insertar(HistorialPedidoDeliveryDTO obj) throws RemoteException {
        String sql = "INSERT INTO HistorialPedidoDelivery(idPedido, estadoAnterior, estadoNuevo, "
                + "fechaCambio, idUsuario, observacion) VALUES(?,?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, obj.getIdPedido());
            ps.setString(2, obj.getEstadoAnterior());
            ps.setString(3, obj.getEstadoNuevo());
            ps.setTimestamp(4, obj.getFechaCambio());
            ps.setInt(5, obj.getIdUsuario());
            ps.setString(6, obj.getObservacion());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar historial de delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    @Override
    public HistorialPedidoDeliveryDTO buscar(int id) throws RemoteException {
        String sql = "SELECT idHistorial, idPedido, estadoAnterior, estadoNuevo, fechaCambio, "
                + "idUsuario, observacion "
                + "FROM HistorialPedidoDelivery WHERE idHistorial=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearHistorial(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar historial de delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return null;
    }

    private HistorialPedidoDeliveryDTO mapearHistorial(ResultSet rs) throws SQLException {
        return new HistorialPedidoDeliveryDTO(
                rs.getInt("idHistorial"),
                rs.getInt("idPedido"),
                rs.getString("estadoAnterior"),
                rs.getString("estadoNuevo"),
                rs.getTimestamp("fechaCambio"),
                rs.getInt("idUsuario"),
                rs.getString("observacion")
        );
    }
}
