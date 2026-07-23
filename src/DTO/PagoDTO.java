
package DTO;

import java.io.Serializable;
import java.sql.Timestamp;

public class PagoDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idPago;
    private double monto;
    private Timestamp fechaPago;
    private String estado;
    private int idVenta;
    private int idMetodoPago;

    public PagoDTO() {
    }

    public PagoDTO(int idPago, double monto, Timestamp fechaPago,
            String estado, int idVenta, int idMetodoPago) {
        this.idPago = idPago;
        this.monto = monto;
        this.fechaPago = fechaPago;
        this.estado = estado;
        this.idVenta = idVenta;
        this.idMetodoPago = idMetodoPago;
    }

    public int getIdPago() {
        return idPago;
    }

    public void setIdPago(int idPago) {
        this.idPago = idPago;
    }

    public double getMonto() {
        return monto;
    }

    public void setMonto(double monto) {
        this.monto = monto;
    }

    public Timestamp getFechaPago() {
        return fechaPago;
    }

    public void setFechaPago(Timestamp fechaPago) {
        this.fechaPago = fechaPago;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public int getIdVenta() {
        return idVenta;
    }

    public void setIdVenta(int idVenta) {
        this.idVenta = idVenta;
    }

    public int getIdMetodoPago() {
        return idMetodoPago;
    }

    public void setIdMetodoPago(int idMetodoPago) {
        this.idMetodoPago = idMetodoPago;
    }

    @Override
    public String toString() {
        return "Pago #" + idPago;
    }

}