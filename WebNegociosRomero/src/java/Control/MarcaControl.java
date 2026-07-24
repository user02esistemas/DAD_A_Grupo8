package Control;

import DTO.MarcaDTO;
import Interfaces.IMarca;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class MarcaControl {

    private IMarca DATOS;
    public MarcaControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IMarca) registry.lookup("Marca");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Marca: " + e.getMessage());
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

    public List<MarcaDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<MarcaDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(MarcaDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(MarcaDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public MarcaDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

}


