package Control;

import DTO.MovimientoInventarioDTO;
import Interfaces.IMovimientoInventario;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class MovimientoInventarioControl {

    private IMovimientoInventario DATOS;
    public MovimientoInventarioControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IMovimientoInventario) registry.lookup("MovimientoInventario");
        } catch (Exception e) {
            System.out.println("Error conectando RMI MovimientoInventario: " + e.getMessage());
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

    public List<MovimientoInventarioDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<MovimientoInventarioDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(MovimientoInventarioDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public MovimientoInventarioDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

}


