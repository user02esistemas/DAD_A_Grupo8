
package Interfaces;

import DTO.ProductoDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IProducto extends Remote {

    List<ProductoDTO> listar(String texto) throws RemoteException;

    List<ProductoDTO> listar(String texto, int pagina, int tamanio) throws RemoteException;

    int contar(String texto) throws RemoteException;

    boolean insertar(ProductoDTO obj) throws RemoteException;

    boolean editar(ProductoDTO obj) throws RemoteException;

    boolean eliminar(int id) throws RemoteException;

    ProductoDTO buscar(int id) throws RemoteException;

}
