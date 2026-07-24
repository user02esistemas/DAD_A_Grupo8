package DAO;

import DTO.MovimientoInventarioDTO;
import Interfaces.IMovimientoInventario;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MovimientoInventarioDAO extends UnicastRemoteObject implements IMovimientoInventario {

    private final Conexion CON;

    public MovimientoInventarioDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<MovimientoInventarioDTO> listar(String texto) throws RemoteException {

        List<MovimientoInventarioDTO> lista = new ArrayList<>();

        String sql = "SELECT idMovimiento, tipoMovimiento, cantidad, motivo, fecha, idProducto "
        + "FROM MovimientoInventario WHERE tipoMovimiento LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new MovimientoInventarioDTO(
                            rs.getInt("idMovimiento"),
                            rs.getString("tipoMovimiento"),
                            rs.getInt("cantidad"),
                            rs.getString("motivo"),
                            rs.getTimestamp("fecha"),
                            rs.getInt("idProducto")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar movimientos: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(MovimientoInventarioDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO MovimientoInventario(idProducto, tipoMovimiento, cantidad, motivo, fecha) VALUES(?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, obj.getIdProducto());
            ps.setString(2, obj.getTipoMovimiento());
            ps.setInt(3, obj.getCantidad());
            ps.setString(4, obj.getMotivo());
            ps.setTimestamp(5, obj.getFecha());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar movimiento: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean editar(MovimientoInventarioDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE MovimientoInventario SET "
                + "idProducto=?, "
                + "tipoMovimiento=?, "
                + "cantidad=?, "
                + "motivo=?, "
                + "fecha=? "
                + "WHERE idMovimiento=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, obj.getIdProducto());
            ps.setString(2, obj.getTipoMovimiento());
            ps.setInt(3, obj.getCantidad());
            ps.setString(4, obj.getMotivo());
            ps.setTimestamp(5, obj.getFecha());
            ps.setInt(6, obj.getIdMovimiento());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar movimiento: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM MovimientoInventario WHERE idMovimiento=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar movimiento: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public MovimientoInventarioDTO buscar(int id) throws RemoteException {

        MovimientoInventarioDTO movimiento = null;

        String sql = "SELECT idMovimiento,  tipoMovimiento, cantidad, motivo, fecha, idProducto "
                + "FROM MovimientoInventario WHERE idMovimiento=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    movimiento = new MovimientoInventarioDTO(
                            rs.getInt("idMovimiento"),
                            rs.getString("tipoMovimiento"),
                            rs.getInt("cantidad"),
                            rs.getString("motivo"),
                            rs.getTimestamp("fecha"),
                            rs.getInt("idProducto")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar movimiento: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return movimiento;
    }

}
