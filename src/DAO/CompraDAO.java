package DAO;

import DTO.CompraDTO;
import Interfaces.ICompra;
import DTO.DetalleCompraDTO;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CompraDAO extends UnicastRemoteObject implements ICompra {

    private final Conexion CON;

    public CompraDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<CompraDTO> listar(String texto) throws RemoteException {

        List<CompraDTO> lista = new ArrayList<>();

        String sql = "SELECT idCompra, serieComprobante, numeroComprobante, "
                + "fechaCompra, subtotal, igv, total, idProveedor, idUsuario "
                + "FROM Compra WHERE numeroComprobante LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new CompraDTO(
                            rs.getInt("idCompra"),
                            rs.getString("serieComprobante"),
                            rs.getString("numeroComprobante"),
                            rs.getTimestamp("fechaCompra"),
                            rs.getDouble("subtotal"),
                            rs.getDouble("igv"),
                            rs.getDouble("total"),
                            rs.getInt("idProveedor"),
                            rs.getInt("idUsuario")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar compras: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(CompraDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Compra(serieComprobante, numeroComprobante, "
                + "fechaCompra, subtotal, igv, total, idProveedor, idUsuario) "
                + "VALUES(?,?,?,?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getSerieComprobante());
            ps.setString(2, obj.getNumeroComprobante());
            ps.setTimestamp(3, obj.getFechaCompra());
            ps.setDouble(4, obj.getSubtotal());
            ps.setDouble(5, obj.getIgv());
            ps.setDouble(6, obj.getTotal());
            ps.setInt(7, obj.getIdProveedor());
            ps.setInt(8, obj.getIdUsuario());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar compra: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean editar(CompraDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Compra SET "
                + "serieComprobante=?, "
                + "numeroComprobante=?, "
                + "fechaCompra=?, "
                + "subtotal=?, "
                + "igv=?, "
                + "total=?, "
                + "idProveedor=?, "
                + "idUsuario=? "
                + "WHERE idCompra=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getSerieComprobante());
            ps.setString(2, obj.getNumeroComprobante());
            ps.setTimestamp(3, obj.getFechaCompra());
            ps.setDouble(4, obj.getSubtotal());
            ps.setDouble(5, obj.getIgv());
            ps.setDouble(6, obj.getTotal());
            ps.setInt(7, obj.getIdProveedor());
            ps.setInt(8, obj.getIdUsuario());
            ps.setInt(9, obj.getIdCompra());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar compra: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Compra WHERE idCompra=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar compra: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public CompraDTO buscar(int id) throws RemoteException {

        CompraDTO compra = null;

        String sql = "SELECT idCompra, serieComprobante, numeroComprobante, "
                + "fechaCompra, subtotal, igv, total, idProveedor, idUsuario "
                + "FROM Compra WHERE idCompra=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    compra = new CompraDTO(
                            rs.getInt("idCompra"),
                            rs.getString("serieComprobante"),
                            rs.getString("numeroComprobante"),
                            rs.getTimestamp("fechaCompra"),
                            rs.getDouble("subtotal"),
                            rs.getDouble("igv"),
                            rs.getDouble("total"),
                            rs.getInt("idProveedor"),
                            rs.getInt("idUsuario")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar compra: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return compra;
    }
    
public boolean registrarCompraCompleta(
        CompraDTO compra,
        List<DetalleCompraDTO> detalles
) throws RemoteException {

    boolean resp = false;
    Connection conn = null;

    String sqlCompra = "INSERT INTO Compra(serieComprobante, numeroComprobante, "
            + "fechaCompra, subtotal, igv, total, idProveedor, idUsuario) "
            + "VALUES(?,?,?,?,?,?,?,?)";

    String sqlDetalle = "INSERT INTO DetalleCompra(cantidad, precioCosto, fechaVencimiento, "
            + "subtotal, idProducto, idCompra) "
            + "VALUES(?,?,?,?,?,?)";

    String sqlExisteInventario = "SELECT COUNT(*) AS total "
            + "FROM Inventario "
            + "WHERE idProducto = ?";

    String sqlActualizarInventario = "UPDATE Inventario "
            + "SET stockActual = stockActual + ? "
            + "WHERE idProducto = ?";

    String sqlInsertarInventario = "INSERT INTO Inventario(stockActual, stockMinimo, ubicacion, idProducto) "
            + "VALUES(?,?,?,?)";

    String sqlMovimiento = "INSERT INTO MovimientoInventario(tipoMovimiento, cantidad, motivo, fecha, idProducto) "
            + "VALUES(?,?,?,?,?)";

    try {
        conn = CON.conectar();
        conn.setAutoCommit(false);

        int idCompraGenerado = 0;

        try (PreparedStatement psCompra = conn.prepareStatement(sqlCompra, Statement.RETURN_GENERATED_KEYS)) {

            psCompra.setString(1, compra.getSerieComprobante());
            psCompra.setString(2, compra.getNumeroComprobante());
            psCompra.setTimestamp(3, compra.getFechaCompra());
            psCompra.setDouble(4, compra.getSubtotal());
            psCompra.setDouble(5, compra.getIgv());
            psCompra.setDouble(6, compra.getTotal());
            psCompra.setInt(7, compra.getIdProveedor());
            psCompra.setInt(8, compra.getIdUsuario());

            if (psCompra.executeUpdate() == 0) {
                throw new SQLException("No se pudo registrar la compra.");
            }

            try (ResultSet rs = psCompra.getGeneratedKeys()) {
                if (rs.next()) {
                    idCompraGenerado = rs.getInt(1);
                } else {
                    throw new SQLException("No se pudo obtener el ID generado de la compra.");
                }
            }
        }

        try (PreparedStatement psDetalle = conn.prepareStatement(sqlDetalle);
             PreparedStatement psExiste = conn.prepareStatement(sqlExisteInventario);
             PreparedStatement psActualizarInventario = conn.prepareStatement(sqlActualizarInventario);
             PreparedStatement psInsertarInventario = conn.prepareStatement(sqlInsertarInventario);
             PreparedStatement psMovimiento = conn.prepareStatement(sqlMovimiento)) {

            for (DetalleCompraDTO detalle : detalles) {

                double subtotalDetalle = detalle.getCantidad() * detalle.getPrecioCosto();

                psDetalle.setInt(1, detalle.getCantidad());
                psDetalle.setDouble(2, detalle.getPrecioCosto());

                if (detalle.getFechaVencimiento() == null) {
                    psDetalle.setNull(3, Types.DATE);
                } else {
                    psDetalle.setDate(3, detalle.getFechaVencimiento());
                }

                psDetalle.setDouble(4, subtotalDetalle);
                psDetalle.setInt(5, detalle.getIdProducto());
                psDetalle.setInt(6, idCompraGenerado);
                psDetalle.addBatch();

                psExiste.setInt(1, detalle.getIdProducto());

                int existeInventario = 0;

                try (ResultSet rsExiste = psExiste.executeQuery()) {
                    if (rsExiste.next()) {
                        existeInventario = rsExiste.getInt("total");
                    }
                }

                if (existeInventario > 0) {

                    psActualizarInventario.setInt(1, detalle.getCantidad());
                    psActualizarInventario.setInt(2, detalle.getIdProducto());

                    if (psActualizarInventario.executeUpdate() == 0) {
                        throw new SQLException("No se pudo actualizar inventario del producto ID "
                                + detalle.getIdProducto());
                    }

                } else {

                    psInsertarInventario.setInt(1, detalle.getCantidad());
                    psInsertarInventario.setInt(2, 0);
                    psInsertarInventario.setString(3, "Almacén general");
                    psInsertarInventario.setInt(4, detalle.getIdProducto());

                    if (psInsertarInventario.executeUpdate() == 0) {
                        throw new SQLException("No se pudo crear inventario del producto ID "
                                + detalle.getIdProducto());
                    }
                }

                psMovimiento.setString(1, "Entrada");
                psMovimiento.setInt(2, detalle.getCantidad());
                psMovimiento.setString(3, "Entrada por compra #" + idCompraGenerado);
                psMovimiento.setTimestamp(4, compra.getFechaCompra());
                psMovimiento.setInt(5, detalle.getIdProducto());
                psMovimiento.addBatch();
            }

            psDetalle.executeBatch();
            psMovimiento.executeBatch();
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
        throw new RemoteException("Error al registrar compra completa: " + e.getMessage(), e);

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

}
