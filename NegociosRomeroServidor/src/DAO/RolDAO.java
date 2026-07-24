package DAO;

import DTO.RolDTO;
import Interfaces.IRol;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RolDAO extends UnicastRemoteObject implements IRol {

    private final Conexion CON;

    public RolDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<RolDTO> listar(String texto) throws RemoteException {

        List<RolDTO> lista = new ArrayList<>();

        String sql = "SELECT idRol,nombre,descripcion FROM Rol WHERE nombre LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new RolDTO(
                            rs.getInt("idRol"),
                            rs.getString("nombre"),
                            rs.getString("descripcion")
                    ));

                }

            }

        } catch (SQLException e) {

            throw new RemoteException("Error al listar roles: " + e.getMessage(), e);

        } finally {
            CON.desconectar();
        }

        return lista;
    }

    @Override
    public boolean insertar(RolDTO obj) throws RemoteException {

        String sql = "INSERT INTO Rol(nombre,descripcion) VALUES(?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());
            ps.setString(2, obj.getDescripcion());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {

            throw new RemoteException("Error al insertar rol: " + e.getMessage(), e);

        } finally {
            CON.desconectar();
        }

    }

    @Override
    public boolean editar(RolDTO obj) throws RemoteException {

        String sql = "UPDATE Rol SET nombre=?,descripcion=? WHERE idRol=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());
            ps.setString(2, obj.getDescripcion());
            ps.setInt(3, obj.getIdRol());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {

            throw new RemoteException("Error al editar rol", e);

        } finally {
            CON.desconectar();
        }

    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        String sql = "DELETE FROM Rol WHERE idRol=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {

            throw new RemoteException("Error al eliminar rol", e);

        } finally {
            CON.desconectar();
        }

    }

    @Override
    public RolDTO buscar(int id) throws RemoteException {

        RolDTO rol = null;

        String sql = "SELECT * FROM Rol WHERE idRol=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    rol = new RolDTO(
                            rs.getInt("idRol"),
                            rs.getString("nombre"),
                            rs.getString("descripcion")
                    );

                }

            }

        } catch (SQLException e) {

            throw new RemoteException("Error al buscar rol", e);

        } finally {
            CON.desconectar();
        }

        return rol;
    }

}