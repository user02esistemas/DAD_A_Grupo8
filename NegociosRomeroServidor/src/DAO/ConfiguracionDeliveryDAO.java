package DAO;

import DTO.ConfiguracionDeliveryDTO;
import Interfaces.IConfiguracionDelivery;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ConfiguracionDeliveryDAO extends UnicastRemoteObject implements IConfiguracionDelivery {

    private final Conexion CON;

    public ConfiguracionDeliveryDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<ConfiguracionDeliveryDTO> listar(String texto) throws RemoteException {
        List<ConfiguracionDeliveryDTO> lista = new ArrayList<>();
        String sql = "SELECT idConfiguracion, nombreTienda, direccionTienda, latitud, longitud, "
                + "radioMaximoKm, costoBase, costoPorKm, diasMinEntrega, diasMaxEntrega, activo "
                + "FROM ConfiguracionDelivery WHERE nombreTienda LIKE ? ORDER BY activo DESC, idConfiguracion DESC";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearConfiguracion(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar configuraciones delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return lista;
    }

    @Override
    public boolean insertar(ConfiguracionDeliveryDTO obj) throws RemoteException {
        String sql = "INSERT INTO ConfiguracionDelivery(nombreTienda, direccionTienda, latitud, longitud, "
                + "radioMaximoKm, costoBase, costoPorKm, diasMinEntrega, diasMaxEntrega, activo) "
                + "VALUES(?,?,?,?,?,?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombreTienda());
            ps.setString(2, obj.getDireccionTienda());
            ps.setDouble(3, obj.getLatitud());
            ps.setDouble(4, obj.getLongitud());
            ps.setDouble(5, obj.getRadioMaximoKm());
            ps.setDouble(6, obj.getCostoBase());
            ps.setDouble(7, obj.getCostoPorKm());
            ps.setInt(8, obj.getDiasMinEntrega());
            ps.setInt(9, obj.getDiasMaxEntrega());
            ps.setBoolean(10, obj.isActivo());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar configuracion delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    @Override
    public boolean editar(ConfiguracionDeliveryDTO obj) throws RemoteException {
        String sql = "UPDATE ConfiguracionDelivery SET nombreTienda=?, direccionTienda=?, latitud=?, "
                + "longitud=?, radioMaximoKm=?, costoBase=?, costoPorKm=?, diasMinEntrega=?, "
                + "diasMaxEntrega=?, activo=? WHERE idConfiguracion=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getNombreTienda());
            ps.setString(2, obj.getDireccionTienda());
            ps.setDouble(3, obj.getLatitud());
            ps.setDouble(4, obj.getLongitud());
            ps.setDouble(5, obj.getRadioMaximoKm());
            ps.setDouble(6, obj.getCostoBase());
            ps.setDouble(7, obj.getCostoPorKm());
            ps.setInt(8, obj.getDiasMinEntrega());
            ps.setInt(9, obj.getDiasMaxEntrega());
            ps.setBoolean(10, obj.isActivo());
            ps.setInt(11, obj.getIdConfiguracion());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar configuracion delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {
        String sql = "DELETE FROM ConfiguracionDelivery WHERE idConfiguracion=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar configuracion delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }
    }

    @Override
    public ConfiguracionDeliveryDTO buscar(int id) throws RemoteException {
        String sql = "SELECT idConfiguracion, nombreTienda, direccionTienda, latitud, longitud, "
                + "radioMaximoKm, costoBase, costoPorKm, diasMinEntrega, diasMaxEntrega, activo "
                + "FROM ConfiguracionDelivery WHERE idConfiguracion=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearConfiguracion(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar configuracion delivery: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return null;
    }

    @Override
    public ConfiguracionDeliveryDTO obtenerActiva() throws RemoteException {
        String sql = "SELECT TOP 1 idConfiguracion, nombreTienda, direccionTienda, latitud, longitud, "
                + "radioMaximoKm, costoBase, costoPorKm, diasMinEntrega, diasMaxEntrega, activo "
                + "FROM ConfiguracionDelivery WHERE activo = 1 ORDER BY idConfiguracion DESC";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return mapearConfiguracion(rs);
            }
        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al obtener configuracion delivery activa: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return null;
    }

    private ConfiguracionDeliveryDTO mapearConfiguracion(ResultSet rs) throws SQLException {
        return new ConfiguracionDeliveryDTO(
                rs.getInt("idConfiguracion"),
                rs.getString("nombreTienda"),
                rs.getString("direccionTienda"),
                rs.getDouble("latitud"),
                rs.getDouble("longitud"),
                rs.getDouble("radioMaximoKm"),
                rs.getDouble("costoBase"),
                rs.getDouble("costoPorKm"),
                rs.getInt("diasMinEntrega"),
                rs.getInt("diasMaxEntrega"),
                rs.getBoolean("activo")
        );
    }
}
