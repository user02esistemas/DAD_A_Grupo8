package Control;

import DTO.DetalleVentaDTO;
import Interfaces.IDetalleVenta;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class DetalleVentaControl {

    private IDetalleVenta DATOS;
    public DetalleVentaControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IDetalleVenta) registry.lookup("DetalleVenta");
        } catch (Exception e) {
            System.out.println("Error conectando RMI DetalleVenta: " + e.getMessage());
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

    public List<DetalleVentaDTO> listar(int idVenta) throws RemoteException {
        verificarConexion();

        List<DetalleVentaDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(idVenta));

        return lista;
    }

    public boolean insertar(DetalleVentaDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }
    
    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

}


