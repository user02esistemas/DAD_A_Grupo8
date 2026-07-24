
package Interfaces;

import DTO.ClienteDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface ICliente extends Remote {

    List<ClienteDTO> listar(String texto) throws RemoteException;

    boolean insertar(ClienteDTO obj) throws RemoteException;

    boolean editar(ClienteDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    ClienteDTO buscar(int id) throws RemoteException;

}