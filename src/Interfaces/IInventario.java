
package Interfaces;

import DTO.InventarioDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IInventario extends Remote {

    List<InventarioDTO> listar(String texto) throws RemoteException;

    boolean insertar(InventarioDTO obj) throws RemoteException;

    boolean editar(InventarioDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    InventarioDTO buscar(int id) throws RemoteException;

}
