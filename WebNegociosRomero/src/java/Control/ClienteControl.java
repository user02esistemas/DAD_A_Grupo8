package Control;

import DTO.ClienteDTO;
import Interfaces.ICliente;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class ClienteControl {

    private ICliente DATOS;
    public ClienteControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (ICliente) registry.lookup("Cliente");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Cliente: " + e.getMessage());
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

    public List<ClienteDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<ClienteDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(ClienteDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(ClienteDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public ClienteDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

    public ClienteDTO buscarPorUsuario(int idUsuario) throws RemoteException {
        verificarConexion();

        for (ClienteDTO cliente : listar("")) {
            if (cliente.getIdUsuario() == idUsuario) {
                return cliente;
            }
        }

        return null;
    }

    public ClienteDTO buscarPorUsuarioOCorreo(int idUsuario, String correo) throws RemoteException {
        verificarConexion();

        ClienteDTO clientePorCorreo = null;

        for (ClienteDTO cliente : listar("")) {
            if (cliente.getIdUsuario() == idUsuario) {
                return cliente;
            }

            if (correo != null
                    && cliente.getCorreo() != null
                    && cliente.getCorreo().equalsIgnoreCase(correo.trim())) {
                clientePorCorreo = cliente;
            }
        }

        return clientePorCorreo;
    }

}


