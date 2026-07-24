package Control;

import DTO.PedidoDeliveryDTO;
import DTO.VentaDTO;
import Interfaces.IPedidoDelivery;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class PedidoDeliveryControl {

    private IPedidoDelivery DATOS;
    public PedidoDeliveryControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IPedidoDelivery) registry.lookup("PedidoDelivery");
        } catch (Exception e) {
            System.out.println("Error conectando RMI PedidoDelivery: " + e.getMessage());
            DATOS = null;
        }
    }

    public boolean estaConectado() {
        if (DATOS == null) conectar();
        return DATOS != null;
    }

    private void verificarConexion() throws RemoteException {
        if (!estaConectado()) {
            throw new RemoteException("Servidor RMI no disponible.");
        }
    }

    public List<PedidoDeliveryDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<PedidoDeliveryDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public List<PedidoDeliveryDTO> listar(String texto, int pagina, int tamanio) throws RemoteException {
        verificarConexion();
        List<PedidoDeliveryDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto, pagina, tamanio));
        return lista;
    }

    public int contar(String texto) throws RemoteException {
        verificarConexion();
        return DATOS.contar(texto);
    }

    public boolean insertar(PedidoDeliveryDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(PedidoDeliveryDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public PedidoDeliveryDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }
    
    public PedidoDeliveryDTO buscarPorVenta(int idVenta) throws RemoteException {
    verificarConexion();
    return DATOS.buscarPorVenta(idVenta);
}
public List<PedidoDeliveryDTO> listarPorRepartidor(int idRepartidor) throws RemoteException {
    verificarConexion();
    return DATOS.listarPorRepartidor(idRepartidor);
}

public List<PedidoDeliveryDTO> listarPorCliente(int idCliente, List<VentaDTO> ventasCliente) throws RemoteException {
    verificarConexion();

    Set<Integer> idsVentaCliente = new HashSet<>();

    if (ventasCliente != null) {
        for (VentaDTO venta : ventasCliente) {
            if (venta.getIdCliente() == idCliente) {
                idsVentaCliente.add(venta.getIdVenta());
            }
        }
    }

    List<PedidoDeliveryDTO> lista = new ArrayList<>();

    for (PedidoDeliveryDTO pedido : DATOS.listar("")) {
        if (idsVentaCliente.contains(pedido.getIdVenta())) {
            lista.add(pedido);
        }
    }

    return lista;
}

public boolean actualizarEstado(int idPedido, String estadoPedido) throws RemoteException {
    verificarConexion();
    return DATOS.actualizarEstado(idPedido, estadoPedido);
}

public boolean asignarRepartidor(int idPedido, int idRepartidor) throws RemoteException {
    verificarConexion();
    return DATOS.asignarRepartidor(idPedido, idRepartidor);
}

public boolean registrarEntrega(
        int idPedido,
        String codigoConfirmacion,
        String recibidoPor,
        String observacionEntrega,
        String evidenciaEntrega
) throws RemoteException {
    verificarConexion();
    return DATOS.registrarEntrega(idPedido, codigoConfirmacion, recibidoPor, observacionEntrega, evidenciaEntrega);
}
}


