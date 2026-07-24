
package Interfaces;

import DTO.MarcaDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IMarca extends Remote {

    List<MarcaDTO> listar(String texto) throws RemoteException;

    boolean insertar(MarcaDTO obj) throws RemoteException;

    boolean editar(MarcaDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    MarcaDTO buscar(int id) throws RemoteException;

}