
package Interfaces;

import DTO.RepartidorDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IRepartidor extends Remote {

    List<RepartidorDTO> listar(String texto) throws RemoteException;

    boolean insertar(RepartidorDTO obj) throws RemoteException;

    boolean editar(RepartidorDTO obj) throws RemoteException;

    boolean eliminar(int idRepartidor) throws RemoteException;

    RepartidorDTO buscar(int idRepartidor) throws RemoteException;
    
    RepartidorDTO obtenerDisponible() throws RemoteException;
    RepartidorDTO buscarPorUsuario(int idUsuario) throws RemoteException;

    boolean actualizarDisponibilidad(int idRepartidor, boolean disponible)
            throws RemoteException;
}
