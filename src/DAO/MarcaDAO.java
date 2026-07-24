package DAO;

import DTO.MarcaDTO;
import Interfaces.IMarca;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MarcaDAO extends UnicastRemoteObject implements IMarca {

    private final Conexion CON;

    public MarcaDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<MarcaDTO> listar(String texto) throws RemoteException {

        List<MarcaDTO> lista = new ArrayList<>();

        String sql = "SELECT idMarca, nombre FROM Marca WHERE nombre LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new MarcaDTO(
                            rs.getInt("idMarca"),
                            rs.getString("nombre")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor (SQL): " + e.getMessage());
            throw new RemoteException("Error al listar marcas: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(MarcaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Marca(nombre) VALUES(?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            throw new RemoteException("Error al insertar marca: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(MarcaDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Marca SET nombre=? WHERE idMarca=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombre());
            ps.setInt(2, obj.getIdMarca());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            throw new RemoteException("Error al editar marca: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Marca WHERE idMarca=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            throw new RemoteException("Error al eliminar marca: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public MarcaDTO buscar(int id) throws RemoteException {

        MarcaDTO marca = null;

        String sql = "SELECT idMarca, nombre FROM Marca WHERE idMarca=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    marca = new MarcaDTO(
                            rs.getInt("idMarca"),
                            rs.getString("nombre")
                    );

                }

            }

        } catch (SQLException e) {

            throw new RemoteException("Error al buscar marca: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return marca;
    }

}