
package DTO;

import java.io.Serializable;

public class ProductoDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idProducto;
    private String codigo;
    private String nombre;
    private String descripcion;
    private double precioVenta;
    private double precioCompra;
    private boolean activo;
    private int idCategoria;
    private int idMarca;
    private int idUnidad;

    public ProductoDTO() {
    }

    public ProductoDTO(int idProducto, String codigo, String nombre,
            String descripcion, double precioVenta, double precioCompra,
            boolean activo, int idCategoria, int idMarca, int idUnidad) {
        this.idProducto = idProducto;
        this.codigo = codigo;
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.precioVenta = precioVenta;
        this.precioCompra = precioCompra;
        this.activo = activo;
        this.idCategoria = idCategoria;
        this.idMarca = idMarca;
        this.idUnidad = idUnidad;
    }

    public int getIdProducto() {
        return idProducto;
    }

    public void setIdProducto(int idProducto) {
        this.idProducto = idProducto;
    }

    public String getCodigo() {
        return codigo;
    }

    public void setCodigo(String codigo) {
        this.codigo = codigo;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public double getPrecioVenta() {
        return precioVenta;
    }

    public void setPrecioVenta(double precioVenta) {
        this.precioVenta = precioVenta;
    }

    public double getPrecioCompra() {
        return precioCompra;
    }

    public void setPrecioCompra(double precioCompra) {
        this.precioCompra = precioCompra;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }

    public int getIdCategoria() {
        return idCategoria;
    }

    public void setIdCategoria(int idCategoria) {
        this.idCategoria = idCategoria;
    }

    public int getIdMarca() {
        return idMarca;
    }

    public void setIdMarca(int idMarca) {
        this.idMarca = idMarca;
    }

    public int getIdUnidad() {
        return idUnidad;
    }

    public void setIdUnidad(int idUnidad) {
        this.idUnidad = idUnidad;
    }

    @Override
    public String toString() {
        return nombre;
    }

}