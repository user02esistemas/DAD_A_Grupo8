
package Interfaces;

import DTO.DetalleCompraDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IDetalleCompra extends Remote {

    List<DetalleCompraDTO> listar(int idCompra) throws RemoteException;

    boolean insertar(DetalleCompraDTO obj) throws RemoteException;
    
    boolean eliminar(int id) throws RemoteException;
}