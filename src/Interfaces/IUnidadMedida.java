
package Interfaces;

import DTO.UnidadMedidaDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IUnidadMedida extends Remote {

    List<UnidadMedidaDTO> listar(String texto) throws RemoteException;

    boolean insertar(UnidadMedidaDTO obj) throws RemoteException;

    boolean editar(UnidadMedidaDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    UnidadMedidaDTO buscar(int id) throws RemoteException;

}