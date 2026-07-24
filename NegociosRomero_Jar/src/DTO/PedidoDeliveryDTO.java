
package DTO;

import java.io.Serializable;
import java.sql.Date;
import java.sql.Timestamp;

public class PedidoDeliveryDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idPedido;
    private String direccionEntrega;
    private String referencia;
    private Timestamp fechaPedido;
    private String estadoPedido;
    private double costoEnvio;
    private int idVenta;
    private Integer idRepartidor;
    private Double latitudEntrega;
    private Double longitudEntrega;
    private Double distanciaKm;
    private Timestamp fechaEntregaEstimada;
    private Date fechaEntregaProgramada;
    private String franjaHoraria;
    private Timestamp fechaAceptado;
    private Timestamp fechaEnCamino;
    private Timestamp fechaEntregado;
    private String codigoConfirmacion;
    private String recibidoPor;
    private String observacionEntrega;
    private String evidenciaEntrega;
    
    public PedidoDeliveryDTO() {
    }

    public PedidoDeliveryDTO(int idPedido, String direccionEntrega,
            String referencia, Timestamp fechaPedido,
            String estadoPedido, double costoEnvio,
            int idVenta, Integer idRepartidor) {
        this(idPedido, direccionEntrega, referencia, fechaPedido,
                estadoPedido, costoEnvio, idVenta, idRepartidor, null, null,
                null, null, null, null, null, null, null, null, null, null,
                null);
    }

    public PedidoDeliveryDTO(int idPedido, String direccionEntrega,
            String referencia, Timestamp fechaPedido,
            String estadoPedido, double costoEnvio,
            int idVenta, Integer idRepartidor, Double latitudEntrega,
            Double longitudEntrega, Double distanciaKm,
            Timestamp fechaEntregaEstimada, Date fechaEntregaProgramada,
            String franjaHoraria, Timestamp fechaAceptado,
            Timestamp fechaEnCamino, Timestamp fechaEntregado,
            String codigoConfirmacion, String recibidoPor,
            String observacionEntrega, String evidenciaEntrega) {
        this.idPedido = idPedido;
        this.direccionEntrega = direccionEntrega;
        this.referencia = referencia;
        this.fechaPedido = fechaPedido;
        this.estadoPedido = estadoPedido;
        this.costoEnvio = costoEnvio;
        this.idVenta = idVenta;
        this.idRepartidor = idRepartidor;
        this.latitudEntrega = latitudEntrega;
        this.longitudEntrega = longitudEntrega;
        this.distanciaKm = distanciaKm;
        this.fechaEntregaEstimada = fechaEntregaEstimada;
        this.fechaEntregaProgramada = fechaEntregaProgramada;
        this.franjaHoraria = franjaHoraria;
        this.fechaAceptado = fechaAceptado;
        this.fechaEnCamino = fechaEnCamino;
        this.fechaEntregado = fechaEntregado;
        this.codigoConfirmacion = codigoConfirmacion;
        this.recibidoPor = recibidoPor;
        this.observacionEntrega = observacionEntrega;
        this.evidenciaEntrega = evidenciaEntrega;
    }

    public int getIdPedido() {
        return idPedido;
    }

    public void setIdPedido(int idPedido) {
        this.idPedido = idPedido;
    }

    public String getDireccionEntrega() {
        return direccionEntrega;
    }

    public void setDireccionEntrega(String direccionEntrega) {
        this.direccionEntrega = direccionEntrega;
    }

    public String getReferencia() {
        return referencia;
    }

    public void setReferencia(String referencia) {
        this.referencia = referencia;
    }

    public Timestamp getFechaPedido() {
        return fechaPedido;
    }

    public void setFechaPedido(Timestamp fechaPedido) {
        this.fechaPedido = fechaPedido;
    }

    public String getEstadoPedido() {
        return estadoPedido;
    }

    public void setEstadoPedido(String estadoPedido) {
        this.estadoPedido = estadoPedido;
    }

    public double getCostoEnvio() {
        return costoEnvio;
    }

    public void setCostoEnvio(double costoEnvio) {
        this.costoEnvio = costoEnvio;
    }

    public int getIdVenta() {
        return idVenta;
    }

    public void setIdVenta(int idVenta) {
        this.idVenta = idVenta;
    }

    public Integer getIdRepartidor() {
        return idRepartidor;
    }

    public void setIdRepartidor(Integer idRepartidor) {
        this.idRepartidor = idRepartidor;
    }

    public Double getLatitudEntrega() {
        return latitudEntrega;
    }

    public void setLatitudEntrega(Double latitudEntrega) {
        this.latitudEntrega = latitudEntrega;
    }

    public Double getLongitudEntrega() {
        return longitudEntrega;
    }

    public void setLongitudEntrega(Double longitudEntrega) {
        this.longitudEntrega = longitudEntrega;
    }

    public Double getDistanciaKm() {
        return distanciaKm;
    }

    public void setDistanciaKm(Double distanciaKm) {
        this.distanciaKm = distanciaKm;
    }

    public Timestamp getFechaEntregaEstimada() {
        return fechaEntregaEstimada;
    }

    public void setFechaEntregaEstimada(Timestamp fechaEntregaEstimada) {
        this.fechaEntregaEstimada = fechaEntregaEstimada;
    }

    public Date getFechaEntregaProgramada() {
        return fechaEntregaProgramada;
    }

    public void setFechaEntregaProgramada(Date fechaEntregaProgramada) {
        this.fechaEntregaProgramada = fechaEntregaProgramada;
    }

    public String getFranjaHoraria() {
        return franjaHoraria;
    }

    public void setFranjaHoraria(String franjaHoraria) {
        this.franjaHoraria = franjaHoraria;
    }

    public Timestamp getFechaAceptado() {
        return fechaAceptado;
    }

    public void setFechaAceptado(Timestamp fechaAceptado) {
        this.fechaAceptado = fechaAceptado;
    }

    public Timestamp getFechaEnCamino() {
        return fechaEnCamino;
    }

    public void setFechaEnCamino(Timestamp fechaEnCamino) {
        this.fechaEnCamino = fechaEnCamino;
    }

    public Timestamp getFechaEntregado() {
        return fechaEntregado;
    }

    public void setFechaEntregado(Timestamp fechaEntregado) {
        this.fechaEntregado = fechaEntregado;
    }

    public String getCodigoConfirmacion() {
        return codigoConfirmacion;
    }

    public void setCodigoConfirmacion(String codigoConfirmacion) {
        this.codigoConfirmacion = codigoConfirmacion;
    }

    public String getRecibidoPor() {
        return recibidoPor;
    }

    public void setRecibidoPor(String recibidoPor) {
        this.recibidoPor = recibidoPor;
    }

    public String getObservacionEntrega() {
        return observacionEntrega;
    }

    public void setObservacionEntrega(String observacionEntrega) {
        this.observacionEntrega = observacionEntrega;
    }

    public String getEvidenciaEntrega() {
        return evidenciaEntrega;
    }

    public void setEvidenciaEntrega(String evidenciaEntrega) {
        this.evidenciaEntrega = evidenciaEntrega;
    }

    @Override
    public String toString() {
        return "Pedido #" + idPedido;
    }

}
