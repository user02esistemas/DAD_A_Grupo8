
package DTO;

import java.io.Serializable;

public class MarcaDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idMarca;
    private String nombre;

    public MarcaDTO() {
    }

    public MarcaDTO(int idMarca, String nombre) {
        this.idMarca = idMarca;
        this.nombre = nombre;
    }

    public int getIdMarca() {
        return idMarca;
    }

    public void setIdMarca(int idMarca) {
        this.idMarca = idMarca;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    @Override
    public String toString() {
        return nombre;
    }

}