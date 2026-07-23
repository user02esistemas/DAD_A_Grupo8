
package Interfaces;

import DTO.UsuarioDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IUsuario extends Remote {

    List<UsuarioDTO> listar(String texto) throws RemoteException;

    boolean insertar(UsuarioDTO obj) throws RemoteException;

    boolean editar(UsuarioDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    UsuarioDTO buscar(int id) throws RemoteException;
    UsuarioDTO validarLogin(String username, String contrasenia) throws RemoteException;
}