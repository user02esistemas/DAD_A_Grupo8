package Control;

import DTO.ReporteDTO;
import Interfaces.IReporte;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class ReporteControl {

    private IReporte DATOS;
    public ReporteControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IReporte) registry.lookup("Reporte");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Reporte: " + e.getMessage());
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

    public List<ReporteDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<ReporteDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(ReporteDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public ReporteDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

}


