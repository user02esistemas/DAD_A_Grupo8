package DAO;

import DTO.ProveedorDTO;
import Interfaces.IProveedor;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProveedorDAO extends UnicastRemoteObject implements IProveedor {

    private final Conexion CON;

    public ProveedorDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<ProveedorDTO> listar(String texto) throws RemoteException {

        List<ProveedorDTO> lista = new ArrayList<>();

        String sql = "SELECT idProveedor, ruc, razonSocial, telefono, direccion, correo "
                + "FROM Proveedor WHERE razonSocial LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new ProveedorDTO(
                            rs.getInt("idProveedor"),
                            rs.getString("ruc"),
                            rs.getString("razonSocial"),
                            rs.getString("telefono"),
                            rs.getString("direccion"),
                            rs.getString("correo")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar proveedores: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(ProveedorDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Proveedor(ruc, razonSocial, telefono, direccion, correo) "
                + "VALUES(?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getRuc());
            ps.setString(2, obj.getRazonSocial());
            ps.setString(3, obj.getTelefono());
            ps.setString(4, obj.getDireccion());
            ps.setString(5, obj.getCorreo());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar proveedor: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(ProveedorDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Proveedor SET "
                + "ruc=?, "
                + "razonSocial=?, "
                + "telefono=?, "
                + "direccion=?, "
                + "correo=? "
                + "WHERE idProveedor=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getRuc());
            ps.setString(2, obj.getRazonSocial());
            ps.setString(3, obj.getTelefono());
            ps.setString(4, obj.getDireccion());
            ps.setString(5, obj.getCorreo());
            ps.setInt(6, obj.getIdProveedor());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar proveedor: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Proveedor WHERE idProveedor=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar proveedor: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public ProveedorDTO buscar(int id) throws RemoteException {

        ProveedorDTO proveedor = null;

        String sql = "SELECT idProveedor, ruc, razonSocial, telefono, direccion, correo "
                + "FROM Proveedor WHERE idProveedor=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    proveedor = new ProveedorDTO(
                            rs.getInt("idProveedor"),
                            rs.getString("ruc"),
                            rs.getString("razonSocial"),
                            rs.getString("telefono"),
                            rs.getString("direccion"),
                            rs.getString("correo")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar proveedor: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return proveedor;
    }

}