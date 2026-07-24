package DAO;

import DTO.CategoriaDTO;
import Interfaces.ICategoria;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoriaDAO extends UnicastRemoteObject implements ICategoria {

    private final Conexion CON;

    public CategoriaDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<CategoriaDTO> listar(String texto) throws RemoteException {

        List<CategoriaDTO> lista = new ArrayList<>();

        String sql = "SELECT idCategoria, nombre, descripcion "
                + "FROM Categoria WHERE nombre LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new CategoriaDTO(
                            rs.getInt("idCategoria"),
                            rs.getString("nombre"),
                            rs.getString("descripcion")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al listar categorías: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(CategoriaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Categoria(nombre, descripcion) VALUES(?, ?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());
            ps.setString(2, obj.getDescripcion());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor al insertar: " + e.getMessage());
            throw new RemoteException("Error al insertar categoría: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(CategoriaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Categoria SET nombre=?, descripcion=? "
                + "WHERE idCategoria=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());
            ps.setString(2, obj.getDescripcion());
            ps.setInt(3, obj.getIdCategoria());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor al editar: " + e.getMessage());
            throw new RemoteException("Error al editar categoría: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Categoria WHERE idCategoria=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor al eliminar: " + e.getMessage());
            throw new RemoteException("Error al eliminar categoría: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public CategoriaDTO buscar(int id) throws RemoteException {

        CategoriaDTO categoria = null;

        String sql = "SELECT idCategoria, nombre, descripcion "
                + "FROM Categoria WHERE idCategoria=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    categoria = new CategoriaDTO(
                            rs.getInt("idCategoria"),
                            rs.getString("nombre"),
                            rs.getString("descripcion")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor al buscar: " + e.getMessage());
            throw new RemoteException("Error al buscar categoría: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return categoria;
    }

}