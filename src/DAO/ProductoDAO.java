package DAO;

import DTO.ProductoDTO;
import Interfaces.IProducto;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductoDAO extends UnicastRemoteObject implements IProducto {

    private final Conexion CON;

    public ProductoDAO() throws RemoteException {
        CON = Conexion.getInstancia();
    }

    @Override
    public List<ProductoDTO> listar(String texto) throws RemoteException {

        List<ProductoDTO> lista = new ArrayList<>();

        String sql = "SELECT idProducto, codigo, nombre, descripcion, precioVenta, "
                + "precioCompra, activo, idCategoria, idMarca, idUnidad "
                + "FROM Producto WHERE nombre LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    lista.add(new ProductoDTO(
                            rs.getInt("idProducto"),
                            rs.getString("codigo"),
                            rs.getString("nombre"),
                            rs.getString("descripcion"),
                            rs.getDouble("precioVenta"),
                            rs.getDouble("precioCompra"),
                            rs.getBoolean("activo"),
                            rs.getInt("idCategoria"),
                            rs.getInt("idMarca"),
                            rs.getInt("idUnidad")
                    ));

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar productos: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return lista;
    }

    @Override
    public List<ProductoDTO> listar(String texto, int pagina, int tamanio) throws RemoteException {

        List<ProductoDTO> lista = new ArrayList<>();
        int paginaSegura = Math.max(1, pagina);
        int tamanioSeguro = Math.max(1, Math.min(tamanio, 100));
        int offset = (paginaSegura - 1) * tamanioSeguro;

        String sql = "SELECT idProducto, codigo, nombre, descripcion, precioVenta, "
                + "precioCompra, activo, idCategoria, idMarca, idUnidad "
                + "FROM Producto WHERE nombre LIKE ? "
                + "ORDER BY idProducto DESC "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");
            ps.setInt(2, offset);
            ps.setInt(3, tamanioSeguro);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(new ProductoDTO(
                            rs.getInt("idProducto"),
                            rs.getString("codigo"),
                            rs.getString("nombre"),
                            rs.getString("descripcion"),
                            rs.getDouble("precioVenta"),
                            rs.getDouble("precioCompra"),
                            rs.getBoolean("activo"),
                            rs.getInt("idCategoria"),
                            rs.getInt("idMarca"),
                            rs.getInt("idUnidad")
                    ));
                }
            }

        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al listar productos paginados: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return lista;
    }

    @Override
    public int contar(String texto) throws RemoteException {

        String sql = "SELECT COUNT(*) AS total FROM Producto WHERE nombre LIKE ?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("total");
                }
            }

        } catch (SQLException e) {
            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al contar productos: " + e.getMessage(), e);
        } finally {
            CON.desconectar();
        }

        return 0;
    }

    @Override
    public boolean insertar(ProductoDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "INSERT INTO Producto(codigo, nombre, descripcion, precioVenta, "
                + "precioCompra, activo, idCategoria, idMarca, idUnidad) "
                + "VALUES(?,?,?,?,?,?,?,?,?)";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getCodigo());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getDescripcion());
            ps.setDouble(4, obj.getPrecioVenta());
            ps.setDouble(5, obj.getPrecioCompra());
            ps.setBoolean(6, obj.isActivo());
            ps.setInt(7, obj.getIdCategoria());
            ps.setInt(8, obj.getIdMarca());
            ps.setInt(9, obj.getIdUnidad());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al insertar producto: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean editar(ProductoDTO obj) throws RemoteException {

        boolean resp = false;

        String sql = "UPDATE Producto SET "
                + "codigo=?, "
                + "nombre=?, "
                + "descripcion=?, "
                + "precioVenta=?, "
                + "precioCompra=?, "
                + "activo=?, "
                + "idCategoria=?, "
                + "idMarca=?, "
                + "idUnidad=? "
                + "WHERE idProducto=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, obj.getCodigo());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getDescripcion());
            ps.setDouble(4, obj.getPrecioVenta());
            ps.setDouble(5, obj.getPrecioCompra());
            ps.setBoolean(6, obj.isActivo());
            ps.setInt(7, obj.getIdCategoria());
            ps.setInt(8, obj.getIdMarca());
            ps.setInt(9, obj.getIdUnidad());
            ps.setInt(10, obj.getIdProducto());

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al editar producto: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public boolean eliminar(int id) throws RemoteException {

        boolean resp = false;

        String sql = "DELETE FROM Producto WHERE idProducto=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                resp = true;
            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al eliminar producto: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return resp;
    }

    @Override
    public ProductoDTO buscar(int id) throws RemoteException {

        ProductoDTO producto = null;

        String sql = "SELECT idProducto, codigo, nombre, descripcion, precioVenta, "
                + "precioCompra, activo, idCategoria, idMarca, idUnidad "
                + "FROM Producto WHERE idProducto=?";

        try (Connection conn = CON.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    producto = new ProductoDTO(
                            rs.getInt("idProducto"),
                            rs.getString("codigo"),
                            rs.getString("nombre"),
                            rs.getString("descripcion"),
                            rs.getDouble("precioVenta"),
                            rs.getDouble("precioCompra"),
                            rs.getBoolean("activo"),
                            rs.getInt("idCategoria"),
                            rs.getInt("idMarca"),
                            rs.getInt("idUnidad")
                    );

                }

            }

        } catch (SQLException e) {

            System.err.println("Error en Servidor: " + e.getMessage());
            throw new RemoteException("Error al buscar producto: " + e.getMessage(), e);

        } finally {

            CON.desconectar();

        }

        return producto;
    }

}
