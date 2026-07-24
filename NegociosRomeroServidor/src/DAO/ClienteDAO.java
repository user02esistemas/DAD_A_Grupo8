package DAO;

import DTO.ClienteDTO;
import Interfaces.ICliente;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClienteDAO extends UnicastRemoteObject implements ICliente {

    private final Conexion CON;

    public ClienteDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<ClienteDTO> listar(String texto) throws RemoteException {

        List<ClienteDTO> lista = new ArrayList<>();

        String sql = "SELECT idCliente, dniRuc, nombre, direccion, telefono, correo, idUsuario "
                + "FROM Cliente WHERE nombre LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(mapearCliente(rs));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar clientes: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(ClienteDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Cliente(dniRuc, nombre, direccion, telefono, correo, idUsuario) "
                + "VALUES(?,?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getDniRuc());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getDireccion());
            ps.setString(4, obj.getTelefono());
            ps.setString(5, obj.getCorreo());
            setInteger(ps, 6, obj.getIdUsuario());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar cliente: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(ClienteDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Cliente SET "
                + "dniRuc=?, "
                + "nombre=?, "
                + "direccion=?, "
                + "telefono=?, "
                + "correo=?, "
                + "idUsuario=? "
                + "WHERE idCliente=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getDniRuc());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getDireccion());
            ps.setString(4, obj.getTelefono());
            ps.setString(5, obj.getCorreo());
            setInteger(ps, 6, obj.getIdUsuario());
            ps.setInt(7, obj.getIdCliente());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar cliente: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Cliente WHERE idCliente=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar cliente: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public ClienteDTO buscar(int id) throws RemoteException {

        ClienteDTO cliente = null;

        String sql = "SELECT idCliente, dniRuc, nombre, direccion, telefono, correo, idUsuario "
                + "FROM Cliente WHERE idCliente=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    cliente = mapearCliente(rs);

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar cliente: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return cliente;
    }

    private ClienteDTO mapearCliente(ResultSet rs) throws SQLException {
        return new ClienteDTO(
                rs.getInt("idCliente"),
                rs.getString("dniRuc"),
                rs.getString("nombre"),
                rs.getString("direccion"),
                rs.getString("telefono"),
                rs.getString("correo"),
                getInteger(rs, "idUsuario")
        );
    }

    private Integer getInteger(ResultSet rs, String columna) throws SQLException {
        int valor = rs.getInt(columna);
        return rs.wasNull() ? null : valor;
    }

    private void setInteger(PreparedStatement ps, int indice, Integer valor) throws SQLException {
        if (valor == null) {
            ps.setNull(indice, Types.INTEGER);
        } else {
            ps.setInt(indice, valor);
        }
    }

}
