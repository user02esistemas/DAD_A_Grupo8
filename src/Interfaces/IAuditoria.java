
package Interfaces;

import DTO.AuditoriaDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IAuditoria extends Remote {

    List<AuditoriaDTO> listar(String texto) throws RemoteException;

    boolean insertar(AuditoriaDTO obj) throws RemoteException;

}