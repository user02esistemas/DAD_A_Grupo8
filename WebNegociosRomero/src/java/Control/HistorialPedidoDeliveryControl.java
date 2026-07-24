package Control;

import DTO.HistorialPedidoDeliveryDTO;
import Interfaces.IHistorialPedidoDelivery;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class HistorialPedidoDeliveryControl {

    private IHistorialPedidoDelivery DATOS;

    public HistorialPedidoDeliveryControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IHistorialPedidoDelivery) registry.lookup("HistorialPedidoDelivery");
        } catch (Exception e) {
            System.out.println("Error conectando RMI HistorialPedidoDelivery: " + e.getMessage());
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

    public List<HistorialPedidoDeliveryDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<HistorialPedidoDeliveryDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public List<HistorialPedidoDeliveryDTO> listarPorPedido(int idPedido) throws RemoteException {
        verificarConexion();
        List<HistorialPedidoDeliveryDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listarPorPedido(idPedido));
        return lista;
    }

    public boolean insertar(HistorialPedidoDeliveryDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public HistorialPedidoDeliveryDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }
}
