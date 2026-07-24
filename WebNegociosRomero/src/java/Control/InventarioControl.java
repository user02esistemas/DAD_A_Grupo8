package Control;

import DTO.InventarioDTO;
import Interfaces.IInventario;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class InventarioControl {

    private IInventario DATOS;
    public InventarioControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IInventario) registry.lookup("Inventario");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Inventario: " + e.getMessage());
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

    public List<InventarioDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<InventarioDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(InventarioDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(InventarioDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public InventarioDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

    public InventarioDTO buscarPorProducto(int idProducto) throws RemoteException {
        verificarConexion();

        for (InventarioDTO item : listar("")) {
            if (item.getIdProducto() == idProducto) {
                return item;
            }
        }

        return null;
    }

}


