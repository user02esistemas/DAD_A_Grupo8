
package Interfaces;
import DTO.PedidoDeliveryDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IPedidoDelivery extends Remote {

    List<PedidoDeliveryDTO> listar(String texto) throws RemoteException;

    List<PedidoDeliveryDTO> listar(String texto, int pagina, int tamanio) throws RemoteException;

    int contar(String texto) throws RemoteException;

    boolean insertar(PedidoDeliveryDTO obj) throws RemoteException;

    boolean editar(PedidoDeliveryDTO obj) throws RemoteException;

    boolean eliminar(int idPedido) throws RemoteException;

    PedidoDeliveryDTO buscar(int idPedido) throws RemoteException;
    
    PedidoDeliveryDTO buscarPorVenta(int idVenta) throws RemoteException;
    List<PedidoDeliveryDTO> listarPorRepartidor(int idRepartidor) throws RemoteException;

    boolean actualizarEstado(int idPedido, String estadoPedido) throws RemoteException;

    boolean asignarRepartidor(int idPedido, int idRepartidor)
            throws RemoteException;

    boolean registrarEntrega(int idPedido, String codigoConfirmacion,
            String recibidoPor, String observacionEntrega,
            String evidenciaEntrega) throws RemoteException;

}
