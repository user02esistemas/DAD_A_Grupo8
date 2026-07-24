package Control;

import DTO.DetalleCompraDTO;
import Interfaces.IDetalleCompra;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class DetalleCompraControl {

    private IDetalleCompra DATOS;
    public DetalleCompraControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IDetalleCompra) registry.lookup("DetalleCompra");
        } catch (Exception e) {
            System.out.println("Error conectando RMI DetalleCompra: " + e.getMessage());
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

    public List<DetalleCompraDTO> listar(int idCompra) throws RemoteException {
        verificarConexion();

        List<DetalleCompraDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(idCompra));

        return lista;
    }

    public boolean insertar(DetalleCompraDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }


}


