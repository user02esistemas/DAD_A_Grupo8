package Interfaces;

import DTO.ConfiguracionDeliveryDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IConfiguracionDelivery extends Remote {

    List<ConfiguracionDeliveryDTO> listar(String texto)
            throws RemoteException;

    boolean insertar(ConfiguracionDeliveryDTO obj) throws RemoteException;

    boolean editar(ConfiguracionDeliveryDTO obj) throws RemoteException;

    boolean eliminar(int idConfiguracion) throws RemoteException;

    ConfiguracionDeliveryDTO buscar(int idConfiguracion)
            throws RemoteException;

    ConfiguracionDeliveryDTO obtenerActiva() throws RemoteException;
}
