
package Interfaces;

import DTO.CompraDTO;
import DTO.DetalleCompraDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface ICompra extends Remote {

    List<CompraDTO> listar(String texto) throws RemoteException;

    boolean insertar(CompraDTO obj) throws RemoteException;

    CompraDTO buscar(int id) throws RemoteException;
    
    boolean eliminar(int id) throws RemoteException;
    boolean registrarCompraCompleta(
            CompraDTO compra,
            List<DetalleCompraDTO> detalles
    ) throws RemoteException;
}