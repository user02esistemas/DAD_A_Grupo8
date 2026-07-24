
package DTO;
import java.io.Serializable;
import java.sql.Timestamp;

public class AuditoriaDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idAuditoria;
    private String usuario;
    private String accion;
    private String tablaAfectada;
    private Timestamp fechaHora;
    private String ipTerminal;

    public AuditoriaDTO() {
    }

    public AuditoriaDTO(int idAuditoria, String usuario, String accion,
            String tablaAfectada, Timestamp fechaHora, String ipTerminal) {
        this.idAuditoria = idAuditoria;
        this.usuario = usuario;
        this.accion = accion;
        this.tablaAfectada = tablaAfectada;
        this.fechaHora = fechaHora;
        this.ipTerminal = ipTerminal;
    }

    public int getIdAuditoria() {
        return idAuditoria;
    }

    public void setIdAuditoria(int idAuditoria) {
        this.idAuditoria = idAuditoria;
    }

    public String getUsuario() {
        return usuario;
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getAccion() {
        return accion;
    }

    public void setAccion(String accion) {
        this.accion = accion;
    }

    public String getTablaAfectada() {
        return tablaAfectada;
    }

    public void setTablaAfectada(String tablaAfectada) {
        this.tablaAfectada = tablaAfectada;
    }

    public Timestamp getFechaHora() {
        return fechaHora;
    }

    public void setFechaHora(Timestamp fechaHora) {
        this.fechaHora = fechaHora;
    }

    public String getIpTerminal() {
        return ipTerminal;
    }

    public void setIpTerminal(String ipTerminal) {
        this.ipTerminal = ipTerminal;
    }

    @Override
    public String toString() {
        return "Auditoria #" + idAuditoria;
    }

}