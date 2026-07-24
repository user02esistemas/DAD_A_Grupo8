package Control;

import DTO.ProveedorDTO;
import Interfaces.IProveedor;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class ProveedorControl {

    private IProveedor DATOS;
    public ProveedorControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IProveedor) registry.lookup("Proveedor");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Proveedor: " + e.getMessage());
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

    public List<ProveedorDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<ProveedorDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(ProveedorDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(ProveedorDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public ProveedorDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

}


