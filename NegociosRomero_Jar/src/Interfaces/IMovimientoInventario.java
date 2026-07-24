
package Interfaces;

import DTO.MovimientoInventarioDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IMovimientoInventario extends Remote {

    List<MovimientoInventarioDTO> listar(String texto) throws RemoteException;

    boolean insertar(MovimientoInventarioDTO obj) throws RemoteException;

    MovimientoInventarioDTO buscar(int id) throws RemoteException;

}