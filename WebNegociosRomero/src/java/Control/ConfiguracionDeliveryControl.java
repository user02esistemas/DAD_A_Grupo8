package Control;

import DTO.ConfiguracionDeliveryDTO;
import Interfaces.IConfiguracionDelivery;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class ConfiguracionDeliveryControl {

    private IConfiguracionDelivery DATOS;

    public ConfiguracionDeliveryControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (IConfiguracionDelivery) registry.lookup("ConfiguracionDelivery");
        } catch (Exception e) {
            System.out.println("Error conectando RMI ConfiguracionDelivery: " + e.getMessage());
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

    public List<ConfiguracionDeliveryDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<ConfiguracionDeliveryDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(ConfiguracionDeliveryDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public boolean editar(ConfiguracionDeliveryDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.editar(obj);
    }

    public boolean eliminar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.eliminar(id);
    }

    public ConfiguracionDeliveryDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

    public ConfiguracionDeliveryDTO obtenerActiva() throws RemoteException {
        verificarConexion();
        return DATOS.obtenerActiva();
    }
}
