
package DTO;

import java.io.Serializable;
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
    
    public PedidoDeliveryDTO() {
    }

    public PedidoDeliveryDTO(int idPedido, String direccionEntrega,
            String referencia, Timestamp fechaPedido,
            String estadoPedido, double costoEnvio,
            int idVenta, Integer idRepartidor) {
        this.idPedido = idPedido;
        this.direccionEntrega = direccionEntrega;
        this.referencia = referencia;
        this.fechaPedido = fechaPedido;
        this.estadoPedido = estadoPedido;
        this.costoEnvio = costoEnvio;
        this.idVenta = idVenta;
        this.idRepartidor = idRepartidor;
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

    @Override
    public String toString() {
        return "Pedido #" + idPedido;
    }

}