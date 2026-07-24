package DAO;

import DTO.VentaDTO;
import DTO.DetalleVentaDTO;
import DTO.PagoDTO;
import DTO.PedidoDeliveryDTO;
import Interfaces.IVenta;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VentaDAO extends UnicastRemoteObject implements IVenta {

    private final Conexion CON;

    public VentaDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<VentaDTO> listar(String texto) throws RemoteException {

        List<VentaDTO> lista = new ArrayList<>();

        String sql = "SELECT idVenta, serieComprobante, numComprobante, tipoComprobante, "
                + "tipoVenta, fecha, subtotal, igv, total, idCliente, idUsuario, origenVenta, estadoVenta "
                + "FROM Venta WHERE numComprobante LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new VentaDTO(
                            rs.getInt("idVenta"),
                            rs.getString("serieComprobante"),
                            rs.getString("numComprobante"),
                            rs.getString("tipoComprobante"),
                            rs.getString("tipoVenta"),
                            rs.getTimestamp("fecha"),
                            rs.getDouble("subtotal"),
                            rs.getDouble("igv"),
                            rs.getDouble("total"),
                            rs.getInt("idCliente"),
                            rs.getInt("idUsuario"),
                            rs.getString("origenVenta"),
                            rs.getString("estadoVenta")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar ventas: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public List<VentaDTO> listar(String texto, int pagina, int tamanio) throws RemoteException {

        List<VentaDTO> lista = new ArrayList<>();
        int paginaSegura = Math.max(1, pagina);
        int tamanioSeguro = Math.max(1, Math.min(tamanio, 100));
        int offset = (paginaSegura - 1) * tamanioSeguro;

        String sql = "SELECT idVenta, serieComprobante, numComprobante, tipoComprobante, "
                + "tipoVenta, fecha, subtotal, igv, total, idCliente, idUsuario, origenVenta, estadoVenta "
                + "FROM Venta WHERE numComprobante LIKE ? "
                + "ORDER BY fecha DESC, idVenta DESC "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");
            ps.setInt(2, offset);
            ps.setInt(3, tamanioSeguro);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(new VentaDTO(
                            rs.getInt("idVenta"),
                            rs.getString("serieComprobante"),
                            rs.getString("numComprobante"),
                            rs.getString("tipoComprobante"),
                            rs.getString("tipoVenta"),
                            rs.getTimestamp("fecha"),
                            rs.getDouble("subtotal"),
                            rs.getDouble("igv"),
                            rs.getDouble("total"),
                            rs.getInt("idCliente"),
                            rs.getInt("idUsuario"),
                            rs.getString("origenVenta"),
                            rs.getString("estadoVenta")
                    ));
                }
            }

        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar ventas paginadas: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return lista;
    }

    @Override
    public int contar(String texto) throws RemoteException {

        String sql = "SELECT COUNT(*) AS total FROM Venta WHERE numComprobante LIKE ?";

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
            throw new RemoteException("Error al contar ventas: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return 0;
    }

    @Override
    public boolean insertar(VentaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Venta(serieComprobante, numComprobante, tipoComprobante, "
                + "tipoVenta, fecha, subtotal, igv, total, idCliente, idUsuario, origenVenta, estadoVenta) "
                + "VALUES(?,?,?,?,?,?,?,?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getSerieComprobante());
            ps.setString(2, obj.getNumComprobante());
            ps.setString(3, obj.getTipoComprobante());
            ps.setString(4, obj.getTipoVenta());
            ps.setTimestamp(5, obj.getFecha());
            ps.setDouble(6, obj.getSubtotal());
            ps.setDouble(7, obj.getIgv());
            ps.setDouble(8, obj.getTotal());
            ps.setInt(9, obj.getIdCliente());
            ps.setInt(10, obj.getIdUsuario());
            ps.setString(11, valorPorDefecto(obj.getOrigenVenta(), "Caja"));
            ps.setString(12, valorPorDefecto(obj.getEstadoVenta(), "Registrada"));

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar venta: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean editar(VentaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Venta SET "
                + "serieComprobante=?, "
                + "numComprobante=?, "
                + "tipoComprobante=?, "
                + "tipoVenta=?, "
                + "fecha=?, "
                + "subtotal=?, "
                + "igv=?, "
                + "total=?, "
                + "idCliente=?, "
                + "idUsuario=?, "
                + "origenVenta=?, "
                + "estadoVenta=? "
                + "WHERE idVenta=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getSerieComprobante());
            ps.setString(2, obj.getNumComprobante());
            ps.setString(3, obj.getTipoComprobante());
            ps.setString(4, obj.getTipoVenta());
            ps.setTimestamp(5, obj.getFecha());
            ps.setDouble(6, obj.getSubtotal());
            ps.setDouble(7, obj.getIgv());
            ps.setDouble(8, obj.getTotal());
            ps.setInt(9, obj.getIdCliente());
            ps.setInt(10, obj.getIdUsuario());
            ps.setString(11, valorPorDefecto(obj.getOrigenVenta(), "Caja"));
            ps.setString(12, valorPorDefecto(obj.getEstadoVenta(), "Registrada"));
            ps.setInt(13, obj.getIdVenta());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar venta: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Venta WHERE idVenta=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar venta: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public VentaDTO buscar(int id) throws RemoteException {

        VentaDTO venta = null;

        String sql = "SELECT idVenta, serieComprobante, numComprobante, tipoComprobante, "
                + "tipoVenta, fecha, subtotal, igv, total, idCliente, idUsuario, origenVenta, estadoVenta "
                + "FROM Venta WHERE idVenta=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    venta = new VentaDTO(
                            rs.getInt("idVenta"),
                            rs.getString("serieComprobante"),
                            rs.getString("numComprobante"),
                            rs.getString("tipoComprobante"),
                            rs.getString("tipoVenta"),
                            rs.getTimestamp("fecha"),
                            rs.getDouble("subtotal"),
                            rs.getDouble("igv"),
                            rs.getDouble("total"),
                            rs.getInt("idCliente"),
                            rs.getInt("idUsuario"),
                            rs.getString("origenVenta"),
                            rs.getString("estadoVenta")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar venta: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return venta;
    }
    @Override
public boolean registrarVentaConDetalle(VentaDTO venta, List<DetalleVentaDTO> detalles, PagoDTO pago) throws RemoteException {

    boolean resp = false;
    Connection conn = null;

    String sqlVenta = "INSERT INTO Venta(serieComprobante, numComprobante, tipoComprobante, "
            + "tipoVenta, fecha, subtotal, igv, total, idCliente, idUsuario, origenVenta, estadoVenta) "
            + "VALUES(?,?,?,?,?,?,?,?,?,?,?,?)";

    String sqlDetalle = "INSERT INTO DetalleVenta(cantidad, precioUnitario, subtotal, idProducto, idVenta) "
            + "VALUES(?,?,?,?,?)";

    String sqlPago = "INSERT INTO Pago(monto, fechaPago, estado, idVenta, idMetodoPago) "
            + "VALUES(?,?,?,?,?)";

    String sqlActualizarStock = "UPDATE Inventario "
            + "SET stockActual = stockActual - ? "
            + "WHERE idProducto = ? AND stockActual >= ?";

    String sqlMovimiento = "INSERT INTO MovimientoInventario(tipoMovimiento, cantidad, motivo, fecha, idProducto) "
            + "VALUES(?,?,?,?,?)";

    try {
        conn = CON.conectar();
        conn.setAutoCommit(false);

        int idVentaGenerado = 0;

        try (PreparedStatement psVenta = conn.prepareStatement(sqlVenta, Statement.RETURN_GENERATED_KEYS)) {

            psVenta.setString(1, venta.getSerieComprobante());
            psVenta.setString(2, venta.getNumComprobante());
            psVenta.setString(3, venta.getTipoComprobante());
            psVenta.setString(4, venta.getTipoVenta());
            psVenta.setTimestamp(5, venta.getFecha());
            psVenta.setDouble(6, venta.getSubtotal());
            psVenta.setDouble(7, venta.getIgv());
            psVenta.setDouble(8, venta.getTotal());
            psVenta.setInt(9, venta.getIdCliente());
            psVenta.setInt(10, venta.getIdUsuario());
            psVenta.setString(11, valorPorDefecto(venta.getOrigenVenta(), "Caja"));
            psVenta.setString(12, valorPorDefecto(venta.getEstadoVenta(), "Registrada"));

            if (psVenta.executeUpdate() == 0) {
                throw new SQLException("No se pudo registrar la venta.");
            }

            try (ResultSet rs = psVenta.getGeneratedKeys()) {
                if (rs.next()) {
                    idVentaGenerado = rs.getInt(1);
                } else {
                    throw new SQLException("No se pudo obtener el ID generado de la venta.");
                }
            }
        }

        try (PreparedStatement psDetalle = conn.prepareStatement(sqlDetalle);
             PreparedStatement psStock = conn.prepareStatement(sqlActualizarStock);
             PreparedStatement psMovimiento = conn.prepareStatement(sqlMovimiento)) {

            for (DetalleVentaDTO detalle : detalles) {

                double subtotalDetalle = detalle.getCantidad() * detalle.getPrecioUnitario();

                psDetalle.setInt(1, detalle.getCantidad());
                psDetalle.setDouble(2, detalle.getPrecioUnitario());
                psDetalle.setDouble(3, subtotalDetalle);
                psDetalle.setInt(4, detalle.getIdProducto());
                psDetalle.setInt(5, idVentaGenerado);
                psDetalle.addBatch();

                psStock.setInt(1, detalle.getCantidad());
                psStock.setInt(2, detalle.getIdProducto());
                psStock.setInt(3, detalle.getCantidad());

                int filasStock = psStock.executeUpdate();

                if (filasStock == 0) {
                    throw new SQLException("Stock insuficiente o inventario no encontrado para el producto ID "
                            + detalle.getIdProducto());
                }

                psMovimiento.setString(1, "Salida");
                psMovimiento.setInt(2, detalle.getCantidad());
                psMovimiento.setString(3, "Salida por venta #" + idVentaGenerado);
                psMovimiento.setTimestamp(4, venta.getFecha());
                psMovimiento.setInt(5, detalle.getIdProducto());
                psMovimiento.addBatch();
            }

            psDetalle.executeBatch();
            psMovimiento.executeBatch();
        }

        try (PreparedStatement psPago = conn.prepareStatement(sqlPago)) {

            psPago.setDouble(1, pago.getMonto());
            psPago.setTimestamp(2, pago.getFechaPago());
            psPago.setString(3, pago.getEstado());
            psPago.setInt(4, idVentaGenerado);
            psPago.setInt(5, pago.getIdMetodoPago());

            if (psPago.executeUpdate() == 0) {
                throw new SQLException("No se pudo registrar el pago.");
            }
        }

        conn.commit();
        resp = true;

    } catch (SQLException e) {

        if (conn != null) {
            try {
                conn.rollback();
            } catch (SQLException ex) {
                System.err.println("Error al hacer rollback: " + ex.getMessage());
            }
        }

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al registrar venta completa: " + e.getMessage(), e);

    } finally {

        if (conn != null) {
            try {
                conn.setAutoCommit(true);
                conn.close();
            } catch (SQLException e) {
                System.err.println("Error al cerrar conexión: " + e.getMessage());
            }
        }

        CON.desconectar();
    }

    return resp;
}
@Override
public boolean registrarVentaCompletaConDelivery(
        VentaDTO venta,
        List<DetalleVentaDTO> detalles,
        PagoDTO pago,
        PedidoDeliveryDTO pedidoDelivery
) throws RemoteException {

    boolean resp = false;
    Connection conn = null;

    String sqlVenta = "INSERT INTO Venta(serieComprobante, numComprobante, tipoComprobante, "
            + "tipoVenta, fecha, subtotal, igv, total, idCliente, idUsuario, origenVenta, estadoVenta) "
            + "VALUES(?,?,?,?,?,?,?,?,?,?,?,?)";

    String sqlDetalle = "INSERT INTO DetalleVenta(cantidad, precioUnitario, subtotal, idProducto, idVenta) "
            + "VALUES(?,?,?,?,?)";

    String sqlPago = "INSERT INTO Pago(monto, fechaPago, estado, idVenta, idMetodoPago) "
            + "VALUES(?,?,?,?,?)";

    String sqlPedidoDelivery = "INSERT INTO PedidoDelivery("
            + "direccionEntrega, referencia, fechaPedido, estadoPedido, costoEnvio, idVenta, "
            + "idRepartidor, latitudEntrega, longitudEntrega, distanciaKm, fechaEntregaEstimada, "
            + "fechaEntregaProgramada, franjaHoraria, fechaAceptado, fechaEnCamino, fechaEntregado, "
            + "codigoConfirmacion, recibidoPor, observacionEntrega, evidenciaEntrega) "
            + "VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
    String sqlNotificacion = "INSERT INTO Notificacion(mensaje, fechaEnvio, leido, tipoNotificacion, idPedido) "
        + "VALUES(?,?,?,?,?)";
    String sqlActualizarStock = "UPDATE Inventario "
            + "SET stockActual = stockActual - ? "
            + "WHERE idProducto = ? AND stockActual >= ?";

    String sqlMovimiento = "INSERT INTO MovimientoInventario(tipoMovimiento, cantidad, motivo, fecha, idProducto) "
            + "VALUES(?,?,?,?,?)";

    try {
        conn = CON.conectar();
        conn.setAutoCommit(false);

        int idVentaGenerado = 0;

        try (PreparedStatement psVenta = conn.prepareStatement(sqlVenta, Statement.RETURN_GENERATED_KEYS)) {

            psVenta.setString(1, venta.getSerieComprobante());
            psVenta.setString(2, venta.getNumComprobante());
            psVenta.setString(3, venta.getTipoComprobante());
            psVenta.setString(4, venta.getTipoVenta());
            psVenta.setTimestamp(5, venta.getFecha());
            psVenta.setDouble(6, venta.getSubtotal());
            psVenta.setDouble(7, venta.getIgv());
            psVenta.setDouble(8, venta.getTotal());
            psVenta.setInt(9, venta.getIdCliente());
            psVenta.setInt(10, venta.getIdUsuario());
            psVenta.setString(11, valorPorDefecto(venta.getOrigenVenta(), "ClienteWeb"));
            psVenta.setString(12, valorPorDefecto(venta.getEstadoVenta(), "Registrada"));

            if (psVenta.executeUpdate() == 0) {
                throw new SQLException("No se pudo registrar la venta.");
            }

            try (ResultSet rs = psVenta.getGeneratedKeys()) {
                if (rs.next()) {
                    idVentaGenerado = rs.getInt(1);
                } else {
                    throw new SQLException("No se pudo obtener el ID generado de la venta.");
                }
            }
        }

        try (PreparedStatement psDetalle = conn.prepareStatement(sqlDetalle);
             PreparedStatement psStock = conn.prepareStatement(sqlActualizarStock);
             PreparedStatement psMovimiento = conn.prepareStatement(sqlMovimiento)) {

            for (DetalleVentaDTO detalle : detalles) {

                double subtotalDetalle = detalle.getCantidad() * detalle.getPrecioUnitario();

                psDetalle.setInt(1, detalle.getCantidad());
                psDetalle.setDouble(2, detalle.getPrecioUnitario());
                psDetalle.setDouble(3, subtotalDetalle);
                psDetalle.setInt(4, detalle.getIdProducto());
                psDetalle.setInt(5, idVentaGenerado);
                psDetalle.addBatch();

                psStock.setInt(1, detalle.getCantidad());
                psStock.setInt(2, detalle.getIdProducto());
                psStock.setInt(3, detalle.getCantidad());

                int filasStock = psStock.executeUpdate();

                if (filasStock == 0) {
                    throw new SQLException("Stock insuficiente o inventario no encontrado para el producto ID "
                            + detalle.getIdProducto());
                }

                psMovimiento.setString(1, "Salida");
                psMovimiento.setInt(2, detalle.getCantidad());
                psMovimiento.setString(3, "Salida por venta delivery #" + idVentaGenerado);
                psMovimiento.setTimestamp(4, venta.getFecha());
                psMovimiento.setInt(5, detalle.getIdProducto());
                psMovimiento.addBatch();
            }

            psDetalle.executeBatch();
            psMovimiento.executeBatch();
        }

        try (PreparedStatement psPago = conn.prepareStatement(sqlPago)) {

            psPago.setDouble(1, pago.getMonto());
            psPago.setTimestamp(2, pago.getFechaPago());
            psPago.setString(3, pago.getEstado());
            psPago.setInt(4, idVentaGenerado);
            psPago.setInt(5, pago.getIdMetodoPago());

            if (psPago.executeUpdate() == 0) {
                throw new SQLException("No se pudo registrar el pago.");
            }
        }

        int idPedidoGenerado = 0;

        try (PreparedStatement psPedido = conn.prepareStatement(sqlPedidoDelivery, Statement.RETURN_GENERATED_KEYS)) {

            psPedido.setString(1, pedidoDelivery.getDireccionEntrega());
            psPedido.setString(2, pedidoDelivery.getReferencia());
            psPedido.setTimestamp(3, pedidoDelivery.getFechaPedido());
            psPedido.setString(4, pedidoDelivery.getEstadoPedido());
            psPedido.setDouble(5, pedidoDelivery.getCostoEnvio());
            psPedido.setInt(6, idVentaGenerado);

            if (pedidoDelivery.getIdRepartidor() == null) {
                psPedido.setNull(7, Types.INTEGER);
            } else {
                psPedido.setInt(7, pedidoDelivery.getIdRepartidor());
            }
            setDouble(psPedido, 8, pedidoDelivery.getLatitudEntrega());
            setDouble(psPedido, 9, pedidoDelivery.getLongitudEntrega());
            setDouble(psPedido, 10, pedidoDelivery.getDistanciaKm());
            psPedido.setTimestamp(11, pedidoDelivery.getFechaEntregaEstimada());
            psPedido.setDate(12, pedidoDelivery.getFechaEntregaProgramada());
            psPedido.setString(13, pedidoDelivery.getFranjaHoraria());
            psPedido.setTimestamp(14, pedidoDelivery.getFechaAceptado());
            psPedido.setTimestamp(15, pedidoDelivery.getFechaEnCamino());
            psPedido.setTimestamp(16, pedidoDelivery.getFechaEntregado());
            psPedido.setString(17, pedidoDelivery.getCodigoConfirmacion());
            psPedido.setString(18, pedidoDelivery.getRecibidoPor());
            psPedido.setString(19, pedidoDelivery.getObservacionEntrega());
            psPedido.setString(20, pedidoDelivery.getEvidenciaEntrega());

            if (psPedido.executeUpdate() == 0) {
                throw new SQLException("No se pudo registrar el pedido delivery.");
            }

            try (ResultSet rsPedido = psPedido.getGeneratedKeys()) {
                if (rsPedido.next()) {
                    idPedidoGenerado = rsPedido.getInt(1);
                } else {
                    throw new SQLException("No se pudo obtener el ID generado del pedido delivery.");
                }
            }
        }

        try (PreparedStatement psNotificacion = conn.prepareStatement(sqlNotificacion)) {

            String mensaje = "Se te ha asignado un nuevo pedido delivery #" + idPedidoGenerado
                    + " correspondiente a la venta #" + idVentaGenerado + ".";

            psNotificacion.setString(1, mensaje);
            psNotificacion.setTimestamp(2, pedidoDelivery.getFechaPedido());
            psNotificacion.setBoolean(3, false);
            psNotificacion.setString(4, "Estado Delivery");
            psNotificacion.setInt(5, idPedidoGenerado);

            if (psNotificacion.executeUpdate() == 0) {
                throw new SQLException("No se pudo registrar la notificación del pedido delivery.");
            }
        }

        conn.commit();
        resp = true;

    } catch (SQLException e) {

        if (conn != null) {
            try {
                conn.rollback();
            } catch (SQLException ex) {
                System.err.println("Error al hacer rollback: " + ex.getMessage());
            }
        }

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al registrar venta completa con delivery: " + e.getMessage(), e);

    } finally {

        if (conn != null) {
            try {
                conn.setAutoCommit(true);
                conn.close();
            } catch (SQLException e) {
                System.err.println("Error al cerrar conexión: " + e.getMessage());
            }
        }

        CON.desconectar();
    }

    return resp;
}

private String valorPorDefecto(String valor, String defecto) {
    return valor == null || valor.trim().isEmpty() ? defecto : valor;
}

private void setDouble(PreparedStatement ps, int indice, Double valor) throws SQLException {
    if (valor == null) {
        ps.setNull(indice, Types.DECIMAL);
    } else {
        ps.setDouble(indice, valor);
    }
}

}
