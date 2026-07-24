package Control;

import DTO.RepartidorDTO;
import Interfaces.IRepartidor;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class RepartidorControl {

    private IRepartidor DATOS;
    public RepartidorControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IRepartidor) registry.lookup("Repartidor");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Repartidor: " + e.getMessage());
            DATOS = null;
        }
    }

    public boolean estaConectado() {
        if (DATOS == null) conectar();
        return DATOS != null;
    }

    private void verificarConexion() throws RemoteException {
        if (!estaConectado()) {
            throw new RemoteException("Servidor RMI no disponible.");
        }
    }

    public List<RepartidorDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<RepartidorDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(RepartidorDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(RepartidorDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public RepartidorDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }
    public RepartidorDTO obtenerDisponible() throws RemoteException {
    verificarConexion();
    return DATOS.obtenerDisponible();
}
  public RepartidorDTO buscarPorUsuario(int idUsuario) throws RemoteException {
        verificarConexion();
        return DATOS.buscarPorUsuario(idUsuario);
    }

    public boolean actualizarDisponibilidad(int idRepartidor, boolean disponible) throws RemoteException {
        verificarConexion();
        return DATOS.actualizarDisponibilidad(idRepartidor, disponible);
    }
}


