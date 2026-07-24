
package Interfaces;

import DTO.DetalleVentaDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IDetalleVenta extends Remote {

    List<DetalleVentaDTO> listar(int idVenta) throws RemoteException;

    boolean insertar(DetalleVentaDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;
}