package DAO;

import DTO.UnidadMedidaDTO;
import Interfaces.IUnidadMedida;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UnidadMedidaDAO extends UnicastRemoteObject implements IUnidadMedida {

    private final Conexion CON;

    public UnidadMedidaDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<UnidadMedidaDTO> listar(String texto) throws RemoteException {

        List<UnidadMedidaDTO> lista = new ArrayList<>();

        String sql = "SELECT idUnidad, nombre, abreviatura "
                + "FROM UnidadMedida WHERE nombre LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new UnidadMedidaDTO(
                            rs.getInt("idUnidad"),
                            rs.getString("nombre"),
                            rs.getString("abreviatura")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al listar unidades de medida: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(UnidadMedidaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO UnidadMedida(nombre, abreviatura) VALUES(?, ?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());
            ps.setString(2, obj.getAbreviatura());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error al insertar: " + e.getMessage());
            throw new RemoteException("Error al insertar unidad de medida: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(UnidadMedidaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE UnidadMedida "
                + "SET nombre=?, abreviatura=? "
                + "WHERE idUnidad=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());
            ps.setString(2, obj.getAbreviatura());
            ps.setInt(3, obj.getIdUnidad());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error al editar: " + e.getMessage());
            throw new RemoteException("Error al editar unidad de medida: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM UnidadMedida WHERE idUnidad=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error al eliminar: " + e.getMessage());
            throw new RemoteException("Error al eliminar unidad de medida: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public UnidadMedidaDTO buscar(int id) throws RemoteException {

        UnidadMedidaDTO unidad = null;

        String sql = "SELECT idUnidad, nombre, abreviatura "
                + "FROM UnidadMedida WHERE idUnidad=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    unidad = new UnidadMedidaDTO(
                            rs.getInt("idUnidad"),
                            rs.getString("nombre"),
                            rs.getString("abreviatura")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error al buscar: " + e.getMessage());
            throw new RemoteException("Error al buscar unidad de medida: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return unidad;
    }

}