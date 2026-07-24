package DTO;

import java.io.Serializable;
import java.sql.Timestamp;

public class VentaDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idVenta;
    private String serieComprobante;
    private String numComprobante;
    private String tipoComprobante;
    private String tipoVenta;
    private Timestamp fecha;
    private double subtotal;
    private double igv;
    private double total;
    private int idCliente;
    private int idUsuario;
    private String origenVenta;
    private String estadoVenta;

    public VentaDTO() {
    }

    public VentaDTO(int idVenta, String serieComprobante,
            String numComprobante, String tipoComprobante,
            String tipoVenta, Timestamp fecha,
            double subtotal, double igv, double total,
            int idCliente, int idUsuario) {
        this(idVenta, serieComprobante, numComprobante, tipoComprobante,
                tipoVenta, fecha, subtotal, igv, total, idCliente, idUsuario,
                "Caja", "Registrada");
    }

    public VentaDTO(int idVenta, String serieComprobante,
            String numComprobante, String tipoComprobante,
            String tipoVenta, Timestamp fecha,
            double subtotal, double igv, double total,
            int idCliente, int idUsuario, String origenVenta,
            String estadoVenta) {
        this.idVenta = idVenta;
        this.serieComprobante = serieComprobante;
        this.numComprobante = numComprobante;
        this.tipoComprobante = tipoComprobante;
        this.tipoVenta = tipoVenta;
        this.fecha = fecha;
        this.subtotal = subtotal;
        this.igv = igv;
        this.total = total;
        this.idCliente = idCliente;
        this.idUsuario = idUsuario;
        this.origenVenta = origenVenta;
        this.estadoVenta = estadoVenta;
    }

    public int getIdVenta() {
        return idVenta;
    }

    public void setIdVenta(int idVenta) {
        this.idVenta = idVenta;
    }

    public String getSerieComprobante() {
        return serieComprobante;
    }

    public void setSerieComprobante(String serieComprobante) {
        this.serieComprobante = serieComprobante;
    }

    public String getNumComprobante() {
        return numComprobante;
    }

    public void setNumComprobante(String numComprobante) {
        this.numComprobante = numComprobante;
    }

    public String getTipoComprobante() {
        return tipoComprobante;
    }

    public void setTipoComprobante(String tipoComprobante) {
        this.tipoComprobante = tipoComprobante;
    }

    public String getTipoVenta() {
        return tipoVenta;
    }

    public void setTipoVenta(String tipoVenta) {
        this.tipoVenta = tipoVenta;
    }

    public Timestamp getFecha() {
        return fecha;
    }

    public void setFecha(Timestamp fecha) {
        this.fecha = fecha;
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

    public int getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getOrigenVenta() {
        return origenVenta;
    }

    public void setOrigenVenta(String origenVenta) {
        this.origenVenta = origenVenta;
    }

    public String getEstadoVenta() {
        return estadoVenta;
    }

    public void setEstadoVenta(String estadoVenta) {
        this.estadoVenta = estadoVenta;
    }

    @Override
    public String toString() {
        return serieComprobante + "-" + numComprobante;
    }

}