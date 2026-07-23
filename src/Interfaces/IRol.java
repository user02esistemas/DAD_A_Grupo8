
package Interfaces;
import DTO.RolDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IRol extends Remote {

    List<RolDTO> listar(String texto) throws RemoteException;

    boolean insertar(RolDTO obj) throws RemoteException;

    boolean editar(RolDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    RolDTO buscar(int id) throws RemoteException;

}