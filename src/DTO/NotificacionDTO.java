
package DTO;

import java.io.Serializable;
import java.sql.Timestamp;

public class NotificacionDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idNotificacion;
    private String mensaje;
    private Timestamp fechaEnvio;
    private boolean leido;
    private String tipoNotificacion;
    private int idPedido;

    public NotificacionDTO() {
    }

    public NotificacionDTO(int idNotificacion, String mensaje,
            Timestamp fechaEnvio, boolean leido,
            String tipoNotificacion, int idPedido) {
        this.idNotificacion = idNotificacion;
        this.mensaje = mensaje;
        this.fechaEnvio = fechaEnvio;
        this.leido = leido;
        this.tipoNotificacion = tipoNotificacion;
        this.idPedido = idPedido;
    }

    public int getIdNotificacion() {
        return idNotificacion;
    }

    public void setIdNotificacion(int idNotificacion) {
        this.idNotificacion = idNotificacion;
    }

    public String getMensaje() {
        return mensaje;
    }

    public void setMensaje(String mensaje) {
        this.mensaje = mensaje;
    }

    public Timestamp getFechaEnvio() {
        return fechaEnvio;
    }

    public void setFechaEnvio(Timestamp fechaEnvio) {
        this.fechaEnvio = fechaEnvio;
    }

    public boolean isLeido() {
        return leido;
    }

    public void setLeido(boolean leido) {
        this.leido = leido;
    }

    public String getTipoNotificacion() {
        return tipoNotificacion;
    }

    public void setTipoNotificacion(String tipoNotificacion) {
        this.tipoNotificacion = tipoNotificacion;
    }

    public int getIdPedido() {
        return idPedido;
    }

    public void setIdPedido(int idPedido) {
        this.idPedido = idPedido;
    }

    @Override
    public String toString() {
        return "Notificación #" + idNotificacion;
    }

}