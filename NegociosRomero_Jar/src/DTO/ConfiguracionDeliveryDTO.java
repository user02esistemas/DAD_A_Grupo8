package DTO;

import java.io.Serializable;

public class ConfiguracionDeliveryDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idConfiguracion;
    private String nombreTienda;
    private String direccionTienda;
    private double latitud;
    private double longitud;
    private double radioMaximoKm;
    private double costoBase;
    private double costoPorKm;
    private int diasMinEntrega;
    private int diasMaxEntrega;
    private boolean activo;

    public ConfiguracionDeliveryDTO() {
    }

    public ConfiguracionDeliveryDTO(int idConfiguracion, String nombreTienda,
            String direccionTienda, double latitud, double longitud,
            double radioMaximoKm, double costoBase, double costoPorKm,
            int diasMinEntrega, int diasMaxEntrega, boolean activo) {
        this.idConfiguracion = idConfiguracion;
        this.nombreTienda = nombreTienda;
        this.direccionTienda = direccionTienda;
        this.latitud = latitud;
        this.longitud = longitud;
        this.radioMaximoKm = radioMaximoKm;
        this.costoBase = costoBase;
        this.costoPorKm = costoPorKm;
        this.diasMinEntrega = diasMinEntrega;
        this.diasMaxEntrega = diasMaxEntrega;
        this.activo = activo;
    }

    public int getIdConfiguracion() {
        return idConfiguracion;
    }

    public void setIdConfiguracion(int idConfiguracion) {
        this.idConfiguracion = idConfiguracion;
    }

    public String getNombreTienda() {
        return nombreTienda;
    }

    public void setNombreTienda(String nombreTienda) {
        this.nombreTienda = nombreTienda;
    }

    public String getDireccionTienda() {
        return direccionTienda;
    }

    public void setDireccionTienda(String direccionTienda) {
        this.direccionTienda = direccionTienda;
    }

    public double getLatitud() {
        return latitud;
    }

    public void setLatitud(double latitud) {
        this.latitud = latitud;
    }

    public double getLongitud() {
        return longitud;
    }

    public void setLongitud(double longitud) {
        this.longitud = longitud;
    }

    public double getRadioMaximoKm() {
        return radioMaximoKm;
    }

    public void setRadioMaximoKm(double radioMaximoKm) {
        this.radioMaximoKm = radioMaximoKm;
    }

    public double getCostoBase() {
        return costoBase;
    }

    public void setCostoBase(double costoBase) {
        this.costoBase = costoBase;
    }

    public double getCostoPorKm() {
        return costoPorKm;
    }

    public void setCostoPorKm(double costoPorKm) {
        this.costoPorKm = costoPorKm;
    }

    public int getDiasMinEntrega() {
        return diasMinEntrega;
    }

    public void setDiasMinEntrega(int diasMinEntrega) {
        this.diasMinEntrega = diasMinEntrega;
    }

    public int getDiasMaxEntrega() {
        return diasMaxEntrega;
    }

    public void setDiasMaxEntrega(int diasMaxEntrega) {
        this.diasMaxEntrega = diasMaxEntrega;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }

    @Override
    public String toString() {
        return nombreTienda;
    }

}
