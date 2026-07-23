package DTO;

import java.io.Serializable;
import java.sql.Timestamp;

public class HistorialPedidoDeliveryDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idHistorial;
    private int idPedido;
    private String estadoAnterior;
    private String estadoNuevo;
    private Timestamp fechaCambio;
    private int idUsuario;
    private String observacion;

    public HistorialPedidoDeliveryDTO() {
    }

    public HistorialPedidoDeliveryDTO(int idHistorial, int idPedido,
            String estadoAnterior, String estadoNuevo, Timestamp fechaCambio,
            int idUsuario, String observacion) {
        this.idHistorial = idHistorial;
        this.idPedido = idPedido;
        this.estadoAnterior = estadoAnterior;
        this.estadoNuevo = estadoNuevo;
        this.fechaCambio = fechaCambio;
        this.idUsuario = idUsuario;
        this.observacion = observacion;
    }

    public int getIdHistorial() {
        return idHistorial;
    }

    public void setIdHistorial(int idHistorial) {
        this.idHistorial = idHistorial;
    }

    public int getIdPedido() {
        return idPedido;
    }

    public void setIdPedido(int idPedido) {
        this.idPedido = idPedido;
    }

    public String getEstadoAnterior() {
        return estadoAnterior;
    }

    public void setEstadoAnterior(String estadoAnterior) {
        this.estadoAnterior = estadoAnterior;
    }

    public String getEstadoNuevo() {
        return estadoNuevo;
    }

    public void setEstadoNuevo(String estadoNuevo) {
        this.estadoNuevo = estadoNuevo;
    }

    public Timestamp getFechaCambio() {
        return fechaCambio;
    }

    public void setFechaCambio(Timestamp fechaCambio) {
        this.fechaCambio = fechaCambio;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getObservacion() {
        return observacion;
    }

    public void setObservacion(String observacion) {
        this.observacion = observacion;
    }

    @Override
    public String toString() {
        return "Historial Pedido #" + idHistorial;
    }

}
