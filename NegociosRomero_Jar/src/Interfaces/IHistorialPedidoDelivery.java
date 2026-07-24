package Interfaces;

import DTO.HistorialPedidoDeliveryDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IHistorialPedidoDelivery extends Remote {

    List<HistorialPedidoDeliveryDTO> listar(String texto)
            throws RemoteException;

    List<HistorialPedidoDeliveryDTO> listarPorPedido(int idPedido)
            throws RemoteException;

    boolean insertar(HistorialPedidoDeliveryDTO obj) throws RemoteException;

    HistorialPedidoDeliveryDTO buscar(int idHistorial)
            throws RemoteException;
}
