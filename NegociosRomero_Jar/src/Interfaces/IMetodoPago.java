
package Interfaces;

import DTO.MetodoPagoDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IMetodoPago extends Remote {

    List<MetodoPagoDTO> listar(String texto) throws RemoteException;

    boolean insertar(MetodoPagoDTO obj) throws RemoteException;

    boolean editar(MetodoPagoDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    MetodoPagoDTO buscar(int id) throws RemoteException;

}