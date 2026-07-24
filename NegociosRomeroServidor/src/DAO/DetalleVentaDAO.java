package DAO;

import DTO.DetalleVentaDTO;
import Interfaces.IDetalleVenta;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DetalleVentaDAO extends UnicastRemoteObject implements IDetalleVenta {

    private final Conexion CON;

    public DetalleVentaDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

   @Override
public List<DetalleVentaDTO> listar(int idVenta) throws RemoteException {

    List<DetalleVentaDTO> lista = new ArrayList<>();

    String sql = "SELECT idDetalle, cantidad, precioUnitario, subtotal, idProducto, idVenta "
               + "FROM DetalleVenta "
               + "WHERE idVenta = ?";

    try (Connection conn = CON.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, idVenta);

        try (ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                lista.add(new DetalleVentaDTO(
                        rs.getInt("idDetalle"),
                        rs.getInt("cantidad"),
                        rs.getDouble("precioUnitario"),
                        rs.getDouble("subtotal"),
                        rs.getInt("idProducto"),
                        rs.getInt("idVenta")
                ));

            }

        }

    } catch (SQLException e) {

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al listar detalles por venta: " + e.getMessage(), e);

    } finally {

        CON.desconectar();

    }

    return lista;
}

    @Override
    public boolean insertar(DetalleVentaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO DetalleVenta(cantidad, precioUnitario, subtotal, idProducto, idVenta) "
                + "VALUES(?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, obj.getCantidad());
            ps.setDouble(2, obj.getPrecioUnitario());
            ps.setDouble(3, obj.getSubtotal());
            ps.setInt(4, obj.getIdProducto());
            ps.setInt(5, obj.getIdVenta());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar detalle de venta: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean editar(DetalleVentaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE DetalleVenta SET "
                + "cantidad=?, "
                + "precioUnitario=?, "
                + "subtotal=?, "
                + "idProducto=?, "
                + "idVenta=? "
                + "WHERE idDetalle=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, obj.getCantidad());
            ps.setDouble(2, obj.getPrecioUnitario());
            ps.setDouble(3, obj.getSubtotal());
            ps.setInt(4, obj.getIdProducto());
            ps.setInt(5, obj.getIdVenta());
            ps.setInt(6, obj.getIdDetalle());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar detalle de venta: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM DetalleVenta WHERE idDetalle=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar detalle de venta: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public DetalleVentaDTO buscar(int id) throws RemoteException {

        DetalleVentaDTO detalle = null;

        String sql = "SELECT idDetalle, cantidad, precioUnitario, subtotal, "
                + "idProducto, idVenta "
                + "FROM DetalleVenta WHERE idDetalle=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    detalle = new DetalleVentaDTO(
                            rs.getInt("idDetalle"),
                            rs.getInt("cantidad"),
                            rs.getDouble("precioUnitario"),
                            rs.getDouble("subtotal"),
                            rs.getInt("idProducto"),
                            rs.getInt("idVenta")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar detalle de venta: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return detalle;
    }



}