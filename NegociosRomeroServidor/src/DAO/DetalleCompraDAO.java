package DAO;

import DTO.DetalleCompraDTO;
import Interfaces.IDetalleCompra;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DetalleCompraDAO extends UnicastRemoteObject implements IDetalleCompra {

    private final Conexion CON;

    public DetalleCompraDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    public List<DetalleCompraDTO> listar(int idCompra) throws RemoteException {

        List<DetalleCompraDTO> lista = new ArrayList<>();

        String texto = String.valueOf(idCompra);
        String sql = "SELECT idDetalleCompra, cantidad, precioCosto, "
                + "fechaVencimiento, subtotal, idProducto, idCompra "
                + "FROM DetalleCompra "
                + "WHERE CAST(idCompra AS VARCHAR) LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new DetalleCompraDTO(
                            rs.getInt("idDetalleCompra"),
                            rs.getInt("cantidad"),
                            rs.getDouble("precioCosto"),
                            rs.getDate("fechaVencimiento"),
                            rs.getDouble("subtotal"),
                            rs.getInt("idProducto"),
                            rs.getInt("idCompra")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en servidor: " + e.getMessage());
            throw new RemoteException("Error al listar detalles de compra.", e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(DetalleCompraDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO DetalleCompra("
                + "cantidad, precioCosto, fechaVencimiento, subtotal, idProducto, idCompra)"
                + " VALUES(?,?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, obj.getCantidad());
            ps.setDouble(2, obj.getPrecioCosto());
            ps.setDate(3, obj.getFechaVencimiento());
            ps.setDouble(4, obj.getSubtotal());
            ps.setInt(5, obj.getIdProducto());
            ps.setInt(6, obj.getIdCompra());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar detalle de compra.", e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean editar(DetalleCompraDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE DetalleCompra SET "
                + "cantidad=?, "
                + "precioCosto=?, "
                + "fechaVencimiento=?, "
                + "subtotal=?, "
                + "idProducto=?, "
                + "idCompra=? "
                + "WHERE idDetalleCompra=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, obj.getCantidad());
            ps.setDouble(2, obj.getPrecioCosto());
            ps.setDate(3, obj.getFechaVencimiento());
            ps.setDouble(4, obj.getSubtotal());
            ps.setInt(5, obj.getIdProducto());
            ps.setInt(6, obj.getIdCompra());
            ps.setInt(7, obj.getIdDetalleCompra());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en servidor: " + e.getMessage());
            throw new RemoteException("Error al editar detalle de compra.", e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM DetalleCompra WHERE idDetalleCompra=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar detalle de compra.", e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public DetalleCompraDTO buscar(int id) throws RemoteException {

        DetalleCompraDTO detalle = null;

        String sql = "SELECT idDetalleCompra, cantidad, precioCosto, "
                + "fechaVencimiento, subtotal, idProducto, idCompra "
                + "FROM DetalleCompra WHERE idDetalleCompra=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    detalle = new DetalleCompraDTO(
                            rs.getInt("idDetalleCompra"),
                            rs.getInt("cantidad"),
                            rs.getDouble("precioCosto"),
                            rs.getDate("fechaVencimiento"),
                            rs.getDouble("subtotal"),
                            rs.getInt("idProducto"),
                            rs.getInt("idCompra")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar detalle de compra.", e);

        } finally {

            CON.desconectar();

        }

        return detalle;
    }

}