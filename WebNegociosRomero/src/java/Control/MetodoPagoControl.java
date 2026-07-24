package Control;

import DTO.MetodoPagoDTO;
import Interfaces.IMetodoPago;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class MetodoPagoControl {

    private IMetodoPago DATOS;
    public MetodoPagoControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IMetodoPago) registry.lookup("MetodoPago");
        } catch (Exception e) {
            System.out.println("Error conectando RMI MetodoPago: " + e.getMessage());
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

    public List<MetodoPagoDTO> listar(String texto) throws RemoteException {
        verificarConexion();

        List<MetodoPagoDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));

        return lista;
    }

    public boolean insertar(MetodoPagoDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(MetodoPagoDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public MetodoPagoDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

}


