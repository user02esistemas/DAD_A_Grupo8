package Control;

import DTO.AuditoriaDTO;
import Interfaces.IAuditoria;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class AuditoriaControl {

    private IAuditoria DATOS;
    public AuditoriaControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IAuditoria) registry.lookup("Auditoria");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Auditoria: " + e.getMessage());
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

    public List<AuditoriaDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<AuditoriaDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(AuditoriaDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }


}


