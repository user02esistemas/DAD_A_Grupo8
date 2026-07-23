
package DTO;

import java.io.Serializable;

public class InventarioDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idInventario;
    private int stockActual;
    private int stockMinimo;
    private String ubicacion;
    private int idProducto;

    public InventarioDTO() {
    }

    public InventarioDTO(int idInventario, int stockActual, int stockMinimo,
            String ubicacion, int idProducto) {
        this.idInventario = idInventario;
        this.stockActual = stockActual;
        this.stockMinimo = stockMinimo;
        this.ubicacion = ubicacion;
        this.idProducto = idProducto;
    }

    public int getIdInventario() {
        return idInventario;
    }

    public void setIdInventario(int idInventario) {
        this.idInventario = idInventario;
    }

    public int getStockActual() {
        return stockActual;
    }

    public void setStockActual(int stockActual) {
        this.stockActual = stockActual;
    }

    public int getStockMinimo() {
        return stockMinimo;
    }

    public void setStockMinimo(int stockMinimo) {
        this.stockMinimo = stockMinimo;
    }

    public String getUbicacion() {
        return ubicacion;
    }

    public void setUbicacion(String ubicacion) {
        this.ubicacion = ubicacion;
    }

    public int getIdProducto() {
        return idProducto;
    }

    public void setIdProducto(int idProducto) {
        this.idProducto = idProducto;
    }

    @Override
    public String toString() {
        return "Inventario Producto ID: " + idProducto;
    }

}