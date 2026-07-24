package DAO;

import DTO.ReporteDTO;
import Interfaces.IReporte;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

public class ReporteDAO extends UnicastRemoteObject implements IReporte {

    private final Conexion CON;

    public ReporteDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

public List<ReporteDTO> listar(String texto) throws RemoteException {

    List<ReporteDTO> lista = new ArrayList<>();

    try (Connection conn = CON.conectar()) {

        Timestamp ahora = new Timestamp(System.currentTimeMillis());

        String filtro = texto == null ? "" : texto.trim().toLowerCase();

        if (filtro.isEmpty() || "ventas".contains(filtro)) {
            lista.add(generarReporteVentas(conn, ahora));
        }

        if (filtro.isEmpty() || "compras".contains(filtro)) {
            lista.add(generarReporteCompras(conn, ahora));
        }

        if (filtro.isEmpty() || "inventario".contains(filtro)) {
            lista.add(generarReporteInventario(conn, ahora));
        }

        if (filtro.isEmpty() || "delivery".contains(filtro)) {
            lista.add(generarReporteDelivery(conn, ahora));
        }

    } catch (SQLException e) {

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al generar reportes dinámicos: " + e.getMessage(), e);

    } finally {
        CON.desconectar();
    }

    return lista;
}

    @Override
    public boolean insertar(ReporteDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Reporte(tipoReporte, fechaGeneracion, datos) "
                + "VALUES(?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getTipoReporte());
            ps.setTimestamp(2, obj.getFechaGeneracion());
            ps.setString(3, obj.getDatos());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar reporte: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean editar(ReporteDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Reporte SET "
                + "tipoReporte=?, "
                + "fechaGeneracion=?, "
                + "datos=? "
                + "WHERE idReporte=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getTipoReporte());
            ps.setTimestamp(2, obj.getFechaGeneracion());
            ps.setString(3, obj.getDatos());
            ps.setInt(4, obj.getIdReporte());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar reporte: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Reporte WHERE idReporte=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar reporte: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public ReporteDTO buscar(int id) throws RemoteException {

        ReporteDTO reporte = null;

        String sql = "SELECT idReporte, tipoReporte, fechaGeneracion, datos "
                + "FROM Reporte WHERE idReporte=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    reporte = new ReporteDTO(
                            rs.getInt("idReporte"),
                            rs.getString("tipoReporte"),
                            rs.getTimestamp("fechaGeneracion"),
                            rs.getString("datos")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar reporte: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return reporte;
    }
private ReporteDTO generarReporteVentas(Connection conn, Timestamp fecha) throws SQLException {

    int cantidadVentas = 0;
    double totalVentas = 0.00;
    int ventasMes = 0;
    double totalMes = 0.00;
    String metodoMasUsado = "Sin datos";

    String sqlGeneral = "SELECT COUNT(*) AS cantidad, ISNULL(SUM(total), 0) AS total "
            + "FROM Venta";

    try (PreparedStatement ps = conn.prepareStatement(sqlGeneral);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            cantidadVentas = rs.getInt("cantidad");
            totalVentas = rs.getDouble("total");
        }
    }

    String sqlMes = "SELECT COUNT(*) AS cantidad, ISNULL(SUM(total), 0) AS total "
            + "FROM Venta "
            + "WHERE MONTH(fecha) = MONTH(GETDATE()) "
            + "AND YEAR(fecha) = YEAR(GETDATE())";

    try (PreparedStatement ps = conn.prepareStatement(sqlMes);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            ventasMes = rs.getInt("cantidad");
            totalMes = rs.getDouble("total");
        }
    }

    String sqlMetodo = "SELECT TOP 1 mp.nombre, COUNT(*) AS cantidad "
            + "FROM Pago p "
            + "INNER JOIN MetodoPago mp ON p.idMetodoPago = mp.idMetodoPago "
            + "GROUP BY mp.nombre "
            + "ORDER BY COUNT(*) DESC";

    try (PreparedStatement ps = conn.prepareStatement(sqlMetodo);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            metodoMasUsado = rs.getString("nombre");
        }
    }

    String datos = String.format(
            Locale.US,
            "{\"ventas_registradas\": %d, \"total_ventas_soles\": %.2f, \"ventas_mes_actual\": %d, \"total_mes_actual\": %.2f, \"metodo_mas_usado\": \"%s\"}",
            cantidadVentas,
            totalVentas,
            ventasMes,
            totalMes,
            metodoMasUsado
    );

    return new ReporteDTO(1, "Ventas", fecha, datos);
}

private ReporteDTO generarReporteCompras(Connection conn, Timestamp fecha) throws SQLException {

    int cantidadCompras = 0;
    double totalCompras = 0.00;
    int comprasMes = 0;
    double totalMes = 0.00;

    String sqlGeneral = "SELECT COUNT(*) AS cantidad, ISNULL(SUM(total), 0) AS total "
            + "FROM Compra";

    try (PreparedStatement ps = conn.prepareStatement(sqlGeneral);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            cantidadCompras = rs.getInt("cantidad");
            totalCompras = rs.getDouble("total");
        }
    }

    String sqlMes = "SELECT COUNT(*) AS cantidad, ISNULL(SUM(total), 0) AS total "
            + "FROM Compra "
            + "WHERE MONTH(fechaCompra) = MONTH(GETDATE()) "
            + "AND YEAR(fechaCompra) = YEAR(GETDATE())";

    try (PreparedStatement ps = conn.prepareStatement(sqlMes);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            comprasMes = rs.getInt("cantidad");
            totalMes = rs.getDouble("total");
        }
    }

    String datos = String.format(
            Locale.US,
            "{\"compras_registradas\": %d, \"total_compras_soles\": %.2f, \"compras_mes_actual\": %d, \"total_mes_actual\": %.2f}",
            cantidadCompras,
            totalCompras,
            comprasMes,
            totalMes
    );

    return new ReporteDTO(2, "Compras", fecha, datos);
}

private ReporteDTO generarReporteInventario(Connection conn, Timestamp fecha) throws SQLException {

    int productosInventario = 0;
    int unidadesStock = 0;
    int productosBajoStock = 0;

    String sql = "SELECT "
            + "COUNT(*) AS productos, "
            + "ISNULL(SUM(stockActual), 0) AS unidades, "
            + "SUM(CASE WHEN stockActual <= stockMinimo THEN 1 ELSE 0 END) AS bajoStock "
            + "FROM Inventario";

    try (PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            productosInventario = rs.getInt("productos");
            unidadesStock = rs.getInt("unidades");
            productosBajoStock = rs.getInt("bajoStock");
        }
    }

    String datos = String.format(
            Locale.US,
            "{\"productos_en_inventario\": %d, \"unidades_totales_stock\": %d, \"productos_bajo_stock\": %d}",
            productosInventario,
            unidadesStock,
            productosBajoStock
    );

    return new ReporteDTO(3, "Inventario", fecha, datos);
}

private ReporteDTO generarReporteDelivery(Connection conn, Timestamp fecha) throws SQLException {

    int totalPedidos = 0;
    int asignados = 0;
    int enCamino = 0;
    int entregados = 0;
    int cancelados = 0;
    double totalDelivery = 0.00;

    String sql = "SELECT "
            + "COUNT(*) AS totalPedidos, "
            + "ISNULL(SUM(costoEnvio), 0) AS totalDelivery, "
            + "SUM(CASE WHEN estadoPedido = 'Asignado' THEN 1 ELSE 0 END) AS asignados, "
            + "SUM(CASE WHEN estadoPedido = 'En camino' THEN 1 ELSE 0 END) AS enCamino, "
            + "SUM(CASE WHEN estadoPedido = 'Entregado' THEN 1 ELSE 0 END) AS entregados, "
            + "SUM(CASE WHEN estadoPedido = 'Cancelado' THEN 1 ELSE 0 END) AS cancelados "
            + "FROM PedidoDelivery";

    try (PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            totalPedidos = rs.getInt("totalPedidos");
            totalDelivery = rs.getDouble("totalDelivery");
            asignados = rs.getInt("asignados");
            enCamino = rs.getInt("enCamino");
            entregados = rs.getInt("entregados");
            cancelados = rs.getInt("cancelados");
        }
    }

    String datos = String.format(
            Locale.US,
            "{\"pedidos_delivery\": %d, \"asignados\": %d, \"en_camino\": %d, \"entregados\": %d, \"cancelados\": %d, \"total_delivery_soles\": %.2f}",
            totalPedidos,
            asignados,
            enCamino,
            entregados,
            cancelados,
            totalDelivery
    );

    return new ReporteDTO(4, "Delivery", fecha, datos);
}
}