package Control;

import DTO.PagoDTO;
import Interfaces.IPago;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class PagoControl {

    private IPago DATOS;
    public PagoControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IPago) registry.lookup("Pago");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Pago: " + e.getMessage());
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

    public List<PagoDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<PagoDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(PagoDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(PagoDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public PagoDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }
    
    public PagoDTO buscarPorVenta(int idVenta) throws RemoteException {
    verificarConexion();
    return DATOS.buscarPorVenta(idVenta);
}
}


