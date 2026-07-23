
package Interfaces;

import DTO.PagoDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IPago extends Remote {

    List<PagoDTO> listar(String texto) throws RemoteException;

    boolean insertar(PagoDTO obj) throws RemoteException;

    boolean editar(PagoDTO obj) throws RemoteException;

    boolean eliminar(int idPago) throws RemoteException;

    PagoDTO buscar(int idPago) throws RemoteException;
    PagoDTO buscarPorVenta(int idVenta) throws RemoteException;
}