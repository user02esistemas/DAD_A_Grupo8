
package Interfaces;

import DTO.ProveedorDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IProveedor extends Remote {

    List<ProveedorDTO> listar(String texto) throws RemoteException;

    boolean insertar(ProveedorDTO obj) throws RemoteException;

    boolean editar(ProveedorDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    ProveedorDTO buscar(int id) throws RemoteException;

}