
package DTO;

import java.io.Serializable;
import java.sql.Timestamp;

public class CompraDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idCompra;
    private String serieComprobante;
    private String numeroComprobante;
    private Timestamp fechaCompra;
    private double subtotal;
    private double igv;
    private double total;
    private int idProveedor;
    private int idUsuario;

    public CompraDTO() {
    }

    public CompraDTO(int idCompra, String serieComprobante,
            String numeroComprobante, Timestamp fechaCompra,
            double subtotal, double igv, double total,
            int idProveedor, int idUsuario) {
        this.idCompra = idCompra;
        this.serieComprobante = serieComprobante;
        this.numeroComprobante = numeroComprobante;
        this.fechaCompra = fechaCompra;
        this.subtotal = subtotal;
        this.igv = igv;
        this.total = total;
        this.idProveedor = idProveedor;
        this.idUsuario = idUsuario;
    }

    public int getIdCompra() {
        return idCompra;
    }

    public void setIdCompra(int idCompra) {
        this.idCompra = idCompra;
    }

    public String getSerieComprobante() {
        return serieComprobante;
    }

    public void setSerieComprobante(String serieComprobante) {
        this.serieComprobante = serieComprobante;
    }

    public String getNumeroComprobante() {
        return numeroComprobante;
    }

    public void setNumeroComprobante(String numeroComprobante) {
        this.numeroComprobante = numeroComprobante;
    }

    public Timestamp getFechaCompra() {
        return fechaCompra;
    }

    public void setFechaCompra(Timestamp fechaCompra) {
        this.fechaCompra = fechaCompra;
    }

    public double getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(double subtotal) {
        this.subtotal = subtotal;
    }

    public double getIgv() {
        return igv;
    }

    public void setIgv(double igv) {
        this.igv = igv;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }

    public int getIdProveedor() {
        return idProveedor;
    }

    public void setIdProveedor(int idProveedor) {
        this.idProveedor = idProveedor;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    @Override
    public String toString() {
        return serieComprobante + "-" + numeroComprobante;
    }

}