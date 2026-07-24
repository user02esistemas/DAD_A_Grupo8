
package Interfaces;

import DTO.NotificacionDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface INotificacion extends Remote {

    List<NotificacionDTO> listar(String texto) throws RemoteException;

    boolean insertar(NotificacionDTO obj) throws RemoteException;
    boolean editar(NotificacionDTO obj) throws RemoteException;

    boolean eliminar(int idNotificacion) throws RemoteException;

    NotificacionDTO buscar(int idNotificacion) throws RemoteException;
    List<NotificacionDTO> listarPorRepartidor(String texto, int idRepartidor) throws RemoteException;
}