package Control;

import DTO.NotificacionDTO;
import Interfaces.INotificacion;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class NotificacionControl {

    private INotificacion DATOS;
    public NotificacionControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (INotificacion) registry.lookup("Notificacion");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Notificacion: " + e.getMessage());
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

    public List<NotificacionDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<NotificacionDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(NotificacionDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(NotificacionDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public NotificacionDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }
    public List<NotificacionDTO> listarPorRepartidor(String texto, int idRepartidor) throws RemoteException {
    verificarConexion();
    return DATOS.listarPorRepartidor(texto, idRepartidor);
}

}


