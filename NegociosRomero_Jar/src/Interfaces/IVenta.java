
package Interfaces;

import DTO.VentaDTO;
import DTO.DetalleVentaDTO;
import DTO.PedidoDeliveryDTO;
import DTO.PagoDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IVenta extends Remote {

    List<VentaDTO> listar(String texto) throws RemoteException;

    List<VentaDTO> listar(String texto, int pagina, int tamanio) throws RemoteException;

    int contar(String texto) throws RemoteException;

    boolean insertar(VentaDTO obj) throws RemoteException;

    VentaDTO buscar(int id) throws RemoteException;
    boolean registrarVentaConDetalle(VentaDTO venta, List<DetalleVentaDTO> detalles, PagoDTO pago) throws RemoteException;
        boolean registrarVentaCompletaConDelivery(
            VentaDTO venta,
            List<DetalleVentaDTO> detalles,
            PagoDTO pago,
            PedidoDeliveryDTO pedidoDelivery
    ) throws RemoteException;
}
