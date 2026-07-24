package Control;

import DTO.UsuarioDTO;
import Interfaces.IUsuario;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class UsuarioControl {

    private IUsuario DATOS;
    public UsuarioControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IUsuario) registry.lookup("Usuario");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Usuario: " + e.getMessage());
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

    public List<UsuarioDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<UsuarioDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(UsuarioDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(UsuarioDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public UsuarioDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

    public UsuarioDTO validarLogin(String username, String contrasenia) throws Exception {
        return DATOS.validarLogin(username, contrasenia);
    }
}


