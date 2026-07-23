
package Interfaces;

import DTO.CategoriaDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface ICategoria extends Remote {

    List<CategoriaDTO> listar(String texto) throws RemoteException;

    boolean insertar(CategoriaDTO obj) throws RemoteException;

    boolean editar(CategoriaDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    CategoriaDTO buscar(int id) throws RemoteException;

}