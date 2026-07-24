
package DTO;

import java.io.Serializable;

public class DetalleVentaDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idDetalle;
    private int cantidad;
    private double precioUnitario;
    private double subtotal;
    private int idProducto;
    private int idVenta;

    public DetalleVentaDTO() {
    }

    public DetalleVentaDTO(int idDetalle, int cantidad,
            double precioUnitario, double subtotal,
            int idProducto, int idVenta) {
        this.idDetalle = idDetalle;
        this.cantidad = cantidad;
        this.precioUnitario = precioUnitario;
        this.subtotal = subtotal;
        this.idProducto = idProducto;
        this.idVenta = idVenta;
    }

    public int getIdDetalle() {
        return idDetalle;
    }

    public void setIdDetalle(int idDetalle) {
        this.idDetalle = idDetalle;
    }

    public int getCantidad() {
        return cantidad;
    }

    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
    }

    public double getPrecioUnitario() {
        return precioUnitario;
    }

    public void setPrecioUnitario(double precioUnitario) {
        this.precioUnitario = precioUnitario;
    }

    public double getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(double subtotal) {
        this.subtotal = subtotal;
    }

    public int getIdProducto() {
        return idProducto;
    }

    public void setIdProducto(int idProducto) {
        this.idProducto = idProducto;
    }

    public int getIdVenta() {
        return idVenta;
    }

    public void setIdVenta(int idVenta) {
        this.idVenta = idVenta;
    }

    @Override
    public String toString() {
        return "Detalle Venta #" + idDetalle;
    }

}