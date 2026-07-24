package DTO;

import java.io.Serializable;

public class ClienteDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idCliente;
    private String dniRuc;
    private String nombre;
    private String direccion;
    private String telefono;
    private String correo;
    private Integer idUsuario;

    public ClienteDTO() {
    }

    public ClienteDTO(int idCliente, String dniRuc, String nombre,
            String direccion, String telefono, String correo) {
        this(idCliente, dniRuc, nombre, direccion, telefono, correo, 0);
    }

    public ClienteDTO(int idCliente, String dniRuc, String nombre,
            String direccion, String telefono, String correo,
            Integer idUsuario) {
        this.idCliente = idCliente;
        this.dniRuc = dniRuc;
        this.nombre = nombre;
        this.direccion = direccion;
        this.telefono = telefono;
        this.correo = correo;
        this.idUsuario = idUsuario;
    }

    public int getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }

    public String getDniRuc() {
        return dniRuc;
    }

    public void setDniRuc(String dniRuc) {
        this.dniRuc = dniRuc;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public Integer getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(Integer idUsuario) {
        this.idUsuario = idUsuario;
    }

    @Override
    public String toString() {
        return nombre;
    }

}
