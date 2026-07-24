package Control;

import DTO.UnidadMedidaDTO;
import Interfaces.IUnidadMedida;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class UnidadMedidaControl {

    private IUnidadMedida DATOS;
    public UnidadMedidaControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IUnidadMedida) registry.lookup("UnidadMedida");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Unidad de Medida: " + e.getMessage());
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

    public List<UnidadMedidaDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<UnidadMedidaDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(UnidadMedidaDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(UnidadMedidaDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public UnidadMedidaDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

}


