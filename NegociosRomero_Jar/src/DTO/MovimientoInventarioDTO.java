
package DTO;

import java.io.Serializable;
import java.sql.Timestamp;

public class MovimientoInventarioDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idMovimiento;
    private String tipoMovimiento;
    private int cantidad;
    private String motivo;
    private Timestamp fecha;
    private int idProducto;

    public MovimientoInventarioDTO() {
    }

    public MovimientoInventarioDTO(int idMovimiento, String tipoMovimiento,
            int cantidad, String motivo, Timestamp fecha, int idProducto) {
        this.idMovimiento = idMovimiento;
        this.tipoMovimiento = tipoMovimiento;
        this.cantidad = cantidad;
        this.motivo = motivo;
        this.fecha = fecha;
        this.idProducto = idProducto;
    }

    public int getIdMovimiento() {
        return idMovimiento;
    }

    public void setIdMovimiento(int idMovimiento) {
        this.idMovimiento = idMovimiento;
    }

    public String getTipoMovimiento() {
        return tipoMovimiento;
    }

    public void setTipoMovimiento(String tipoMovimiento) {
        this.tipoMovimiento = tipoMovimiento;
    }

    public int getCantidad() {
        return cantidad;
    }

    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
    }

    public String getMotivo() {
        return motivo;
    }

    public void setMotivo(String motivo) {
        this.motivo = motivo;
    }

    public Timestamp getFecha() {
        return fecha;
    }

    public void setFecha(Timestamp fecha) {
        this.fecha = fecha;
    }

    public int getIdProducto() {
        return idProducto;
    }

    public void setIdProducto(int idProducto) {
        this.idProducto = idProducto;
    }

    @Override
    public String toString() {
        return "Movimiento #" + idMovimiento;
    }

}