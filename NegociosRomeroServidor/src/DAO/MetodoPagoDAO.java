package DAO;

import DTO.MetodoPagoDTO;
import Interfaces.IMetodoPago;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MetodoPagoDAO extends UnicastRemoteObject implements IMetodoPago {

    private final Conexion CON;

    public MetodoPagoDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<MetodoPagoDTO> listar(String texto) throws RemoteException {

        List<MetodoPagoDTO> lista = new ArrayList<>();

        String sql = "SELECT idMetodoPago, nombre, activo "
                + "FROM MetodoPago WHERE nombre LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new MetodoPagoDTO(
                            rs.getInt("idMetodoPago"),
                            rs.getString("nombre"),
                            rs.getBoolean("activo")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar métodos de pago: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(MetodoPagoDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO MetodoPago(nombre, activo) VALUES(?, ?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());
            ps.setBoolean(2, obj.isActivo());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar método de pago: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(MetodoPagoDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE MetodoPago SET "
                + "nombre=?, "
                + "activo=? "
                + "WHERE idMetodoPago=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());
            ps.setBoolean(2, obj.isActivo());
            ps.setInt(3, obj.getIdMetodoPago());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar método de pago: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM MetodoPago WHERE idMetodoPago=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar método de pago: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public MetodoPagoDTO buscar(int id) throws RemoteException {

        MetodoPagoDTO metodo = null;

        String sql = "SELECT idMetodoPago, nombre, activo "
                + "FROM MetodoPago WHERE idMetodoPago=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    metodo = new MetodoPagoDTO(
                            rs.getInt("idMetodoPago"),
                            rs.getString("nombre"),
                            rs.getBoolean("activo")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar método de pago: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return metodo;
    }

}