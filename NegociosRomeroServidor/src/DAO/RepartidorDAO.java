package DAO;

import DTO.RepartidorDTO;
import Interfaces.IRepartidor;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RepartidorDAO extends UnicastRemoteObject implements IRepartidor {

    private final Conexion CON;

    public RepartidorDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<RepartidorDTO> listar(String texto) throws RemoteException {

        List<RepartidorDTO> lista = new ArrayList<>();

        String sql = "SELECT idRepartidor, dni, nombre, telefono, vehiculo, placa, activo, idUsuario, disponible "
                + "FROM Repartidor WHERE nombre LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(mapearRepartidor(rs));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar repartidores: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public boolean insertar(RepartidorDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Repartidor(dni, nombre, telefono, vehiculo, placa, activo, idUsuario, disponible) "
                + "VALUES(?,?,?,?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getDni());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getTelefono());
            ps.setString(4, obj.getVehiculo());
            ps.setString(5, obj.getPlaca());
            ps.setBoolean(6, obj.isActivo());
            if (obj.getIdUsuario() == null) {
                ps.setNull(7, Types.INTEGER);
            } else {
                ps.setInt(7, obj.getIdUsuario());
            }
            ps.setBoolean(8, obj.isDisponible());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar repartidor: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(RepartidorDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Repartidor SET "
                + "dni=?, "
                + "nombre=?, "
                + "telefono=?, "
                + "vehiculo=?, "
                + "placa=?, "
                + "activo=?, "
                + "idUsuario=?, "
                + "disponible=? "
                + "WHERE idRepartidor=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getDni());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getTelefono());
            ps.setString(4, obj.getVehiculo());
            ps.setString(5, obj.getPlaca());
            ps.setBoolean(6, obj.isActivo());
            if (obj.getIdUsuario() == null) {
                ps.setNull(7, Types.INTEGER);
            } else {
                ps.setInt(7, obj.getIdUsuario());
            }
            ps.setBoolean(8, obj.isDisponible());
            ps.setInt(9, obj.getIdRepartidor());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar repartidor: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Repartidor WHERE idRepartidor=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar repartidor: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public RepartidorDTO buscar(int id) throws RemoteException {

        RepartidorDTO repartidor = null;

        String sql = "SELECT idRepartidor, dni, nombre, telefono, vehiculo, placa, activo, idUsuario, disponible "
                + "FROM Repartidor WHERE idRepartidor=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    repartidor = mapearRepartidor(rs);

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar repartidor: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return repartidor;
    }
    
    @Override
public RepartidorDTO obtenerDisponible() throws RemoteException {

    RepartidorDTO repartidor = null;

    String sql = "SELECT TOP 1 "
            + "r.idRepartidor, r.dni, r.nombre, r.telefono, r.vehiculo, r.placa, r.activo, "
            + "r.idUsuario, r.disponible, "
            + "COUNT(p.idPedido) AS pedidosActivos "
            + "FROM Repartidor r "
            + "LEFT JOIN PedidoDelivery p ON r.idRepartidor = p.idRepartidor "
            + "AND p.estadoPedido NOT IN ('Entregado', 'Cancelado') "
            + "WHERE r.activo = 1 AND r.disponible = 1 "
            + "GROUP BY r.idRepartidor, r.dni, r.nombre, r.telefono, r.vehiculo, r.placa, r.activo, "
            + "r.idUsuario, r.disponible "
            + "ORDER BY COUNT(p.idPedido) ASC, r.idRepartidor ASC";

    try (Connection conn = CON.conectar();
         PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            repartidor = mapearRepartidor(rs);
        }

    } catch (SQLException e) {

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al obtener repartidor disponible: " + e.getMessage(), e);

    } finally {

        CON.desconectar();

    }

    return repartidor;
}

public RepartidorDTO buscarPorUsuario(int idUsuario) throws RemoteException {

    RepartidorDTO repartidor = null;

    String sql = "SELECT idRepartidor, dni, nombre, telefono, vehiculo, placa, activo, idUsuario, disponible "
            + "FROM Repartidor "
            + "WHERE idUsuario = ?";

    try (Connection conn = CON.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, idUsuario);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                repartidor = mapearRepartidor(rs);
            }
        }

    } catch (SQLException e) {

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al buscar repartidor por usuario: " + e.getMessage(), e);

    } finally {
        CON.desconectar();
    }

    return repartidor;
}

@Override
public boolean actualizarDisponibilidad(int idRepartidor, boolean disponible) throws RemoteException {

    String sql = "UPDATE Repartidor SET disponible = ? WHERE idRepartidor = ?";

    try (Connection conn = CON.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setBoolean(1, disponible);
        ps.setInt(2, idRepartidor);
        return ps.executeUpdate() > 0;

    } catch (SQLException e) {

        System.err.println("Error en Servidor: " + e.getMessage());
        throw new RemoteException("Error al actualizar disponibilidad del repartidor: " + e.getMessage(), e);

    } finally {
        CON.desconectar();
    }
}

private RepartidorDTO mapearRepartidor(ResultSet rs) throws SQLException {
    Integer idUsuario = null;
    int valor = rs.getInt("idUsuario");
    if (!rs.wasNull()) {
        idUsuario = valor;
    }

    return new RepartidorDTO(
            rs.getInt("idRepartidor"),
            rs.getString("dni"),
            rs.getString("nombre"),
            rs.getString("telefono"),
            rs.getString("vehiculo"),
            rs.getString("placa"),
            rs.getBoolean("activo"),
            idUsuario,
            rs.getBoolean("disponible")
    );
}
}
