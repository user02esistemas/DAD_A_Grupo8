package DAO;

import DTO.PagoDTO;
import Interfaces.IPago;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PagoDAO extends UnicastRemoteObject implements IPago {

    private final Conexion CON;

    public PagoDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<PagoDTO> listar(String texto) throws RemoteException {

        List<PagoDTO> lista = new ArrayList<>();

        String sql = "SELECT idPago, monto, fechaPago, estado, idVenta, idMetodoPago "
                + "FROM Pago WHERE estado LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new PagoDTO(
                            rs.getInt("idPago"),
                            rs.getDouble("monto"),
                            rs.getTimestamp("fechaPago"),
                            rs.getString("estado"),
                            rs.getInt("idVenta"),
                            rs.getInt("idMetodoPago")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar pagos: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(PagoDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Pago(monto, fechaPago, estado, idVenta, idMetodoPago) "
                + "VALUES(?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, obj.getMonto());
            ps.setTimestamp(2, obj.getFechaPago());
            ps.setString(3, obj.getEstado());
            ps.setInt(4, obj.getIdVenta());
            ps.setInt(5, obj.getIdMetodoPago());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar pago: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(PagoDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Pago SET "
                + "monto=?, "
                + "fechaPago=?, "
                + "estado=?, "
                + "idVenta=?, "
                + "idMetodoPago=? "
                + "WHERE idPago=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, obj.getMonto());
            ps.setTimestamp(2, obj.getFechaPago());
            ps.setString(3, obj.getEstado());
            ps.setInt(4, obj.getIdVenta());
            ps.setInt(5, obj.getIdMetodoPago());
            ps.setInt(6, obj.getIdPago());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar pago: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Pago WHERE idPago=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar pago: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public PagoDTO buscar(int id) throws RemoteException {

        PagoDTO pago = null;

        String sql = "SELECT idPago, monto, fechaPago, estado, idVenta, idMetodoPago "
                + "FROM Pago WHERE idPago=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    pago = new PagoDTO(
                            rs.getInt("idPago"),
                            rs.getDouble("monto"),
                            rs.getTimestamp("fechaPago"),
                            rs.getString("estado"),
                            rs.getInt("idVenta"),
                            rs.getInt("idMetodoPago")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar pago: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return pago;
    }
    
    @Override
public PagoDTO buscarPorVenta(int idVenta) throws RemoteException {

    PagoDTO pago = null;

    String sql = "SELECT TOP 1 idPago, monto, fechaPago, estado, idVenta, idMetodoPago "
            + "FROM Pago "
            + "WHERE idVenta = ? "
            + "ORDER BY fechaPago DESC";

    try (Connection conn = CON.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, idVenta);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                pago = new PagoDTO(
                        rs.getInt("idPago"),
                        rs.getDouble("monto"),
                        rs.getTimestamp("fechaPago"),
                        rs.getString("estado"),
                        rs.getInt("idVenta"),
                        rs.getInt("idMetodoPago")
                );
            }
        }

    } catch (SQLException e) {

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al buscar pago por venta: " + e.getMessage(), e);

    } finally {

        CON.desconectar();
    }

    return pago;
}

}