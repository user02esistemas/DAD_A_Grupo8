
package DTO;

import java.io.Serializable;
import java.sql.Date;

public class DetalleCompraDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idDetalleCompra;
    private int cantidad;
    private double precioCosto;
    private Date fechaVencimiento;
    private double subtotal;
    private int idProducto;
    private int idCompra;

    public DetalleCompraDTO() {
    }

    public DetalleCompraDTO(int idDetalleCompra, int cantidad,
            double precioCosto, Date fechaVencimiento,
            double subtotal, int idProducto, int idCompra) {
        this.idDetalleCompra = idDetalleCompra;
        this.cantidad = cantidad;
        this.precioCosto = precioCosto;
        this.fechaVencimiento = fechaVencimiento;
        this.subtotal = subtotal;
        this.idProducto = idProducto;
        this.idCompra = idCompra;
    }

    public int getIdDetalleCompra() {
        return idDetalleCompra;
    }

    public void setIdDetalleCompra(int idDetalleCompra) {
        this.idDetalleCompra = idDetalleCompra;
    }

    public int getCantidad() {
        return cantidad;
    }

    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
    }

    public double getPrecioCosto() {
        return precioCosto;
    }

    public void setPrecioCosto(double precioCosto) {
        this.precioCosto = precioCosto;
    }

    public Date getFechaVencimiento() {
        return fechaVencimiento;
    }

    public void setFechaVencimiento(Date fechaVencimiento) {
        this.fechaVencimiento = fechaVencimiento;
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

    public int getIdCompra() {
        return idCompra;
    }

    public void setIdCompra(int idCompra) {
        this.idCompra = idCompra;
    }

    @Override
    public String toString() {
        return "Detalle Compra #" + idDetalleCompra;
    }

}