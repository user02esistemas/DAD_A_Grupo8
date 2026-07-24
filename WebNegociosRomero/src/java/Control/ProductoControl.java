package Control;

import DTO.ProductoDTO;
import Interfaces.IProducto;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class ProductoControl {

    private IProducto DATOS;
    public ProductoControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IProducto) registry.lookup("Producto");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Producto: " + e.getMessage());
            DATOS = null;
        }
    }

    public boolean estaConectado() {
        if (DATOS == null) {
            conectar();
        }
        return DATOS != null;
    }

    private void verificarConexion() throws RemoteException {
        if (!estaConectado()) {
            throw new RemoteException("Servidor RMI no disponible.");
        }
    }

    public List<ProductoDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<ProductoDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public List<ProductoDTO> listar(String texto, int pagina, int tamanio) throws RemoteException {
        verificarConexion();
        List<ProductoDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto, pagina, tamanio));
        return lista;
    }

    public int contar(String texto) throws RemoteException {
        verificarConexion();
        return DATOS.contar(texto);
    }

    public boolean insertar(ProductoDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(ProductoDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public ProductoDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

    public ProductoDTO buscarPorCodigo(String codigo) throws RemoteException {
        verificarConexion();

        if (codigo == null) {
            return null;
        }

        for (ProductoDTO producto : listar("")) {
            if (producto.getCodigo() != null
                    && producto.getCodigo().equalsIgnoreCase(codigo.trim())) {
                return producto;
            }
        }

        return null;
    }

}


