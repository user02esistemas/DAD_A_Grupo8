package DAO;

import DTO.InventarioDTO;
import Interfaces.IInventario;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class InventarioDAO extends UnicastRemoteObject implements IInventario {

    private final Conexion CON;

    public InventarioDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<InventarioDTO> listar(String texto) throws RemoteException {

        List<InventarioDTO> lista = new ArrayList<>();

        String sql = "SELECT idInventario,  stockActual, stockMinimo, ubicacion, idProducto "
                   + "FROM Inventario WHERE ubicacion LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new InventarioDTO(
                            rs.getInt("idInventario"),
                            rs.getInt("stockActual"),
                            rs.getInt("stockMinimo"),
                            rs.getString("ubicacion"),
                            rs.getInt("idProducto")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar inventario: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(InventarioDTO obj) throws RemoteException {
        boolean resp = false;
        String sql = "INSERT INTO Inventario(stockActual, stockMinimo, ubicacion, idProducto) VALUES(?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, obj.getStockActual());
            ps.setInt(2, obj.getStockMinimo());
            ps.setString(3, obj.getUbicacion());
            ps.setInt(4, obj.getIdProducto());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar inventario: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
        return resp;
    }

    @Override
    public boolean editar(InventarioDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Inventario SET "
                   + "idProducto=?, "
                   + "stockActual=?, "
                   + "stockMinimo=?, "
                   + "ubicacion=? "
                   + "WHERE idInventario=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, obj.getIdProducto());
            ps.setInt(2, obj.getStockActual());
            ps.setInt(3, obj.getStockMinimo());
            ps.setString(4, obj.getUbicacion());
            ps.setInt(5, obj.getIdInventario());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar inventario: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Inventario WHERE idInventario=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar inventario: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public InventarioDTO buscar(int id) throws RemoteException {

        InventarioDTO inventario = null;

        String sql = "SELECT idInventario, stockActual, stockMinimo, ubicacion, idProducto "
                   + "FROM Inventario WHERE idInventario=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    inventario = new InventarioDTO(
                            rs.getInt("idInventario"),
                            rs.getInt("stockActual"),
                            rs.getInt("stockMinimo"),
                            rs.getString("ubicacion"),
                            rs.getInt("idProducto")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar inventario: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return inventario;
    }

}