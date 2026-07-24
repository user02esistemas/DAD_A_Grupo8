package DAO;

import DTO.PedidoDeliveryDTO;
import Interfaces.IPedidoDelivery;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PedidoDeliveryDAO extends UnicastRemoteObject implements IPedidoDelivery {

    private final Conexion CON;
    private static final String CAMPOS_PEDIDO = "idPedido, direccionEntrega, referencia, fechaPedido, "
            + "estadoPedido, costoEnvio, idVenta, idRepartidor, latitudEntrega, longitudEntrega, "
            + "distanciaKm, fechaEntregaEstimada, fechaEntregaProgramada, franjaHoraria, "
            + "fechaAceptado, fechaEnCamino, fechaEntregado, codigoConfirmacion, recibidoPor, "
            + "observacionEntrega, evidenciaEntrega";

    public PedidoDeliveryDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<PedidoDeliveryDTO> listar(String texto) throws RemoteException {
        List<PedidoDeliveryDTO> lista = new ArrayList<>();
        String sql = "SELECT " + CAMPOS_PEDIDO + " FROM PedidoDelivery WHERE estadoPedido LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearPedido(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar pedidos delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return lista;
    }

    @Override
    public List<PedidoDeliveryDTO> listar(String texto, int pagina, int tamanio) throws RemoteException {
        List<PedidoDeliveryDTO> lista = new ArrayList<>();
        int paginaSegura = Math.max(1, pagina);
        int tamanioSeguro = Math.max(1, Math.min(tamanio, 100));
        int offset = (paginaSegura - 1) * tamanioSeguro;

        String sql = "SELECT " + CAMPOS_PEDIDO + " "
                + "FROM PedidoDelivery "
                + "WHERE estadoPedido LIKE ? "
                + "ORDER BY fechaPedido DESC, idPedido DESC "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");
            ps.setInt(2, offset);
            ps.setInt(3, tamanioSeguro);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearPedido(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar pedidos delivery paginados: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return lista;
    }

    @Override
    public int contar(String texto) throws RemoteException {
        String sql = "SELECT COUNT(*) AS total FROM PedidoDelivery WHERE estadoPedido LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("total");
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al contar pedidos delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return 0;
    }

    @Override
    public boolean insertar(PedidoDeliveryDTO obj) throws RemoteException {
        String sql = "INSERT INTO PedidoDelivery("
                + "direccionEntrega, referencia, fechaPedido, estadoPedido, costoEnvio, idVenta, "
                + "idRepartidor, latitudEntrega, longitudEntrega, distanciaKm, fechaEntregaEstimada, "
                + "fechaEntregaProgramada, franjaHoraria, fechaAceptado, fechaEnCamino, fechaEntregado, "
                + "codigoConfirmacion, recibidoPor, observacionEntrega, evidenciaEntrega) "
                + "VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getDireccionEntrega());
            ps.setString(2, obj.getReferencia());
            ps.setTimestamp(3, obj.getFechaPedido());
            ps.setString(4, obj.getEstadoPedido());
            ps.setDouble(5, obj.getCostoEnvio());
            ps.setInt(6, obj.getIdVenta());
            setInteger(ps, 7, obj.getIdRepartidor());
            setDouble(ps, 8, obj.getLatitudEntrega());
            setDouble(ps, 9, obj.getLongitudEntrega());
            setDouble(ps, 10, obj.getDistanciaKm());
            ps.setTimestamp(11, obj.getFechaEntregaEstimada());
            ps.setDate(12, obj.getFechaEntregaProgramada());
            ps.setString(13, obj.getFranjaHoraria());
            ps.setTimestamp(14, obj.getFechaAceptado());
            ps.setTimestamp(15, obj.getFechaEnCamino());
            ps.setTimestamp(16, obj.getFechaEntregado());
            ps.setString(17, obj.getCodigoConfirmacion());
            ps.setString(18, obj.getRecibidoPor());
            ps.setString(19, obj.getObservacionEntrega());
            ps.setString(20, obj.getEvidenciaEntrega());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar pedido delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    @Override
    public boolean editar(PedidoDeliveryDTO obj) throws RemoteException {
        String sql = "UPDATE PedidoDelivery SET "
                + "direccionEntrega=?, referencia=?, fechaPedido=?, estadoPedido=?, costoEnvio=?, "
                + "idVenta=?, idRepartidor=?, latitudEntrega=?, longitudEntrega=?, distanciaKm=?, "
                + "fechaEntregaEstimada=?, fechaEntregaProgramada=?, franjaHoraria=?, fechaAceptado=?, "
                + "fechaEnCamino=?, fechaEntregado=?, codigoConfirmacion=?, recibidoPor=?, "
                + "observacionEntrega=?, evidenciaEntrega=? "
                + "WHERE idPedido=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getDireccionEntrega());
            ps.setString(2, obj.getReferencia());
            ps.setTimestamp(3, obj.getFechaPedido());
            ps.setString(4, obj.getEstadoPedido());
            ps.setDouble(5, obj.getCostoEnvio());
            ps.setInt(6, obj.getIdVenta());
            setInteger(ps, 7, obj.getIdRepartidor());
            setDouble(ps, 8, obj.getLatitudEntrega());
            setDouble(ps, 9, obj.getLongitudEntrega());
            setDouble(ps, 10, obj.getDistanciaKm());
            ps.setTimestamp(11, obj.getFechaEntregaEstimada());
            ps.setDate(12, obj.getFechaEntregaProgramada());
            ps.setString(13, obj.getFranjaHoraria());
            ps.setTimestamp(14, obj.getFechaAceptado());
            ps.setTimestamp(15, obj.getFechaEnCamino());
            ps.setTimestamp(16, obj.getFechaEntregado());
            ps.setString(17, obj.getCodigoConfirmacion());
            ps.setString(18, obj.getRecibidoPor());
            ps.setString(19, obj.getObservacionEntrega());
            ps.setString(20, obj.getEvidenciaEntrega());
            ps.setInt(21, obj.getIdPedido());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar pedido delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {
        String sql = "DELETE FROM PedidoDelivery WHERE idPedido=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar pedido delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    @Override
    public PedidoDeliveryDTO buscar(int id) throws RemoteException {
        String sql = "SELECT " + CAMPOS_PEDIDO + " FROM PedidoDelivery WHERE idPedido=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearPedido(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar pedido delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return null;
    }

    @Override
    public PedidoDeliveryDTO buscarPorVenta(int idVenta) throws RemoteException {
        String sql = "SELECT TOP 1 " + CAMPOS_PEDIDO + " "
                + "FROM PedidoDelivery WHERE idVenta = ? ORDER BY fechaPedido DESC";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idVenta);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearPedido(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar pedido delivery por venta: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return null;
    }

    @Override
    public List<PedidoDeliveryDTO> listarPorRepartidor(int idRepartidor) throws RemoteException {
        List<PedidoDeliveryDTO> lista = new ArrayList<>();
        String sql = "SELECT " + CAMPOS_PEDIDO + " "
                + "FROM PedidoDelivery WHERE idRepartidor = ? ORDER BY fechaPedido DESC";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idRepartidor);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearPedido(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar pedidos por repartidor: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return lista;
    }

    @Override
    public boolean actualizarEstado(int idPedido, String estadoPedido) throws RemoteException {
        String sql = "UPDATE PedidoDelivery SET estadoPedido = ?, "
                + "fechaAceptado = CASE WHEN ? = 'Asignado' AND fechaAceptado IS NULL THEN GETDATE() ELSE fechaAceptado END, "
                + "fechaEnCamino = CASE WHEN ? = 'En camino' AND fechaEnCamino IS NULL THEN GETDATE() ELSE fechaEnCamino END, "
                + "fechaEntregado = CASE WHEN ? = 'Entregado' AND fechaEntregado IS NULL THEN GETDATE() ELSE fechaEntregado END "
                + "WHERE idPedido = ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, estadoPedido);
            ps.setString(2, estadoPedido);
            ps.setString(3, estadoPedido);
            ps.setString(4, estadoPedido);
            ps.setInt(5, idPedido);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al actualizar estado del pedido: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    @Override
    public boolean asignarRepartidor(int idPedido, int idRepartidor) throws RemoteException {
        String sql = "UPDATE PedidoDelivery "
                + "SET idRepartidor = ?, estadoPedido = 'Asignado', "
                + "fechaAceptado = ISNULL(fechaAceptado, GETDATE()) "
                + "WHERE idPedido = ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idRepartidor);
            ps.setInt(2, idPedido);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al asignar repartidor: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    @Override
    public boolean registrarEntrega(int idPedido, String codigoConfirmacion, String recibidoPor,
            String observacionEntrega, String evidenciaEntrega) throws RemoteException {
        String sql = "UPDATE PedidoDelivery SET "
                + "estadoPedido = 'Entregado', fechaEntregado = ISNULL(fechaEntregado, GETDATE()), "
                + "codigoConfirmacion = ?, recibidoPor = ?, observacionEntrega = ?, evidenciaEntrega = ? "
                + "WHERE idPedido = ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, codigoConfirmacion);
            ps.setString(2, recibidoPor);
            ps.setString(3, observacionEntrega);
            ps.setString(4, evidenciaEntrega);
            ps.setInt(5, idPedido);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al registrar entrega: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    private PedidoDeliveryDTO mapearPedido(ResultSet rs) throws SQLException {
        return new PedidoDeliveryDTO(
                rs.getInt("idPedido"),
                rs.getString("direccionEntrega"),
                rs.getString("referencia"),
                rs.getTimestamp("fechaPedido"),
                rs.getString("estadoPedido"),
                rs.getDouble("costoEnvio"),
                rs.getInt("idVenta"),
                getInteger(rs, "idRepartidor"),
                getDouble(rs, "latitudEntrega"),
                getDouble(rs, "longitudEntrega"),
                getDouble(rs, "distanciaKm"),
                rs.getTimestamp("fechaEntregaEstimada"),
                rs.getDate("fechaEntregaProgramada"),
                rs.getString("franjaHoraria"),
                rs.getTimestamp("fechaAceptado"),
                rs.getTimestamp("fechaEnCamino"),
                rs.getTimestamp("fechaEntregado"),
                rs.getString("codigoConfirmacion"),
                rs.getString("recibidoPor"),
                rs.getString("observacionEntrega"),
                rs.getString("evidenciaEntrega")
        );
    }

    private Integer getInteger(ResultSet rs, String columna) throws SQLException {
        int valor = rs.getInt(columna);
        return rs.wasNull() ? null : valor;
    }

    private Double getDouble(ResultSet rs, String columna) throws SQLException {
        double valor = rs.getDouble(columna);
        return rs.wasNull() ? null : valor;
    }

    private void setInteger(PreparedStatement ps, int indice, Integer valor) throws SQLException {
        if (valor == null) {
            ps.setNull(indice, Types.INTEGER);
        } else {
            ps.setInt(indice, valor);
        }
    }

    private void setDouble(PreparedStatement ps, int indice, Double valor) throws SQLException {
        if (valor == null) {
            ps.setNull(indice, Types.DECIMAL);
        } else {
            ps.setDouble(indice, valor);
        }
    }
}
