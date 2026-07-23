
package DTO;

import java.io.Serializable;
import java.sql.Timestamp;

public class ReporteDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idReporte;
    private String tipoReporte;
    private Timestamp fechaGeneracion;
    private String datos;

    public ReporteDTO() {
    }

    public ReporteDTO(int idReporte, String tipoReporte,
            Timestamp fechaGeneracion, String datos) {
        this.idReporte = idReporte;
        this.tipoReporte = tipoReporte;
        this.fechaGeneracion = fechaGeneracion;
        this.datos = datos;
    }

    public int getIdReporte() {
        return idReporte;
    }

    public void setIdReporte(int idReporte) {
        this.idReporte = idReporte;
    }

    public String getTipoReporte() {
        return tipoReporte;
    }

    public void setTipoReporte(String tipoReporte) {
        this.tipoReporte = tipoReporte;
    }

    public Timestamp getFechaGeneracion() {
        return fechaGeneracion;
    }

    public void setFechaGeneracion(Timestamp fechaGeneracion) {
        this.fechaGeneracion = fechaGeneracion;
    }

    public String getDatos() {
        return datos;
    }

    public void setDatos(String datos) {
        this.datos = datos;
    }

    @Override
    public String toString() {
        return tipoReporte;
    }

}