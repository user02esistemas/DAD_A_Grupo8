
package DTO;

import java.io.Serializable;

public class RepartidorDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idRepartidor;
    private String dni;
    private String nombre;
    private String telefono;
    private String vehiculo;
    private String placa;
    private boolean activo;
    private Integer idUsuario;
    private boolean disponible;

    public RepartidorDTO() {
    }

    public RepartidorDTO(int idRepartidor, String dni, String nombre,
            String telefono, String vehiculo, String placa,
            boolean activo) {
        this(idRepartidor, dni, nombre, telefono, vehiculo, placa, activo,
                null, true);
    }

    public RepartidorDTO(int idRepartidor, String dni, String nombre,
        String telefono, String vehiculo, String placa,
        boolean activo, Integer idUsuario) {
        this(idRepartidor, dni, nombre, telefono, vehiculo, placa, activo,
                idUsuario, true);
    }

    public RepartidorDTO(int idRepartidor, String dni, String nombre,
            String telefono, String vehiculo, String placa,
            boolean activo, Integer idUsuario, boolean disponible) {
        this.idRepartidor = idRepartidor;
        this.dni = dni;
        this.nombre = nombre;
        this.telefono = telefono;
        this.vehiculo = vehiculo;
        this.placa = placa;
        this.activo = activo;
        this.idUsuario = idUsuario;
        this.disponible = disponible;
    }

    public int getIdRepartidor() {
        return idRepartidor;
    }

    public void setIdRepartidor(int idRepartidor) {
        this.idRepartidor = idRepartidor;
    }

    public String getDni() {
        return dni;
    }

    public void setDni(String dni) {
        this.dni = dni;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getVehiculo() {
        return vehiculo;
    }

    public void setVehiculo(String vehiculo) {
        this.vehiculo = vehiculo;
    }

    public String getPlaca() {
        return placa;
    }

    public void setPlaca(String placa) {
        this.placa = placa;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }

    public boolean isDisponible() {
        return disponible;
    }

    public void setDisponible(boolean disponible) {
        this.disponible = disponible;
    }

    @Override
    public String toString() {
        return nombre;
    }
    public Integer getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(Integer idUsuario) {
        this.idUsuario = idUsuario;
    }

}
