package Control;

import DTO.VentaDTO;
import DTO.DetalleVentaDTO;
import DTO.PagoDTO;
import DTO.PedidoDeliveryDTO;
import Interfaces.IVenta;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class VentaControl {

    private IVenta DATOS;
    public VentaControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IVenta) registry.lookup("Venta");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Venta: " + e.getMessage());
            DATOS = null;
        }
    }

    public boolean estaConectado() {
        if (DATOS == null) {
            conectar();
        }
        return DATOS != null;
    }

    private void verificarConexion() throws RemoteException {
        if (!estaConectado()) {
            throw new RemoteException("Servidor RMI no disponible.");
        }
    }

    public List<VentaDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<VentaDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public List<VentaDTO> listar(String texto, int pagina, int tamanio) throws RemoteException {
        verificarConexion();
        List<VentaDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto, pagina, tamanio));
        return lista;
    }

    public int contar(String texto) throws RemoteException {
        verificarConexion();
        return DATOS.contar(texto);
    }

    public List<VentaDTO> listarPorCliente(int idCliente) throws RemoteException {
        verificarConexion();
        List<VentaDTO> lista = new ArrayList<>();

        for (VentaDTO venta : DATOS.listar("")) {
            if (venta.getIdCliente() == idCliente) {
                lista.add(venta);
            }
        }

        return lista;
    }

    public boolean insertar(VentaDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean registrarVentaConDetalle(VentaDTO venta, List<DetalleVentaDTO> detalles,PagoDTO pago) throws RemoteException {
        verificarConexion();
        return DATOS.registrarVentaConDetalle(venta, detalles,pago);
    }

    public VentaDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }
        public boolean registrarVentaCompletaConDelivery(
            VentaDTO venta,
            List<DetalleVentaDTO> detalles,
            PagoDTO pago,
            PedidoDeliveryDTO pedidoDelivery
    ) throws RemoteException {

        verificarConexion();
        return DATOS.registrarVentaCompletaConDelivery(
                venta,
                detalles,
                pago,
                pedidoDelivery
        );
    }
}

