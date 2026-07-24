
package DTO;

import java.io.Serializable;

public class MetodoPagoDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idMetodoPago;
    private String nombre;
    private boolean activo;

    public MetodoPagoDTO() {
    }

    public MetodoPagoDTO(int idMetodoPago, String nombre, boolean activo) {
        this.idMetodoPago = idMetodoPago;
        this.nombre = nombre;
        this.activo = activo;
    }

    public int getIdMetodoPago() {
        return idMetodoPago;
    }

    public void setIdMetodoPago(int idMetodoPago) {
        this.idMetodoPago = idMetodoPago;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }

    @Override
    public String toString() {
        return nombre;
    }

}