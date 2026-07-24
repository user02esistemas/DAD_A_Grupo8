
package Interfaces;

import DTO.ReporteDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IReporte extends Remote {

    List<ReporteDTO> listar(String texto) throws RemoteException;

    boolean insertar(ReporteDTO obj) throws RemoteException;

    boolean eliminar(int idReporte) throws RemoteException;

    ReporteDTO buscar(int idReporte) throws RemoteException;
}