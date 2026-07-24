package Control;

import DTO.CompraDTO;
import Interfaces.ICompra;
import DTO.DetalleCompraDTO;
import java.rmi.RemoteException;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class CompraControl {

    private ICompra DATOS;
    public CompraControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = RmiConfig.getRegistry();
            DATOS = (ICompra) registry.lookup("Compra");
        } catch (Exception e) {
            System.out.println("Error conectando RMI Compra: " + e.getMessage());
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

    public List<CompraDTO> listar(String texto) throws RemoteException {
        verificarConexion();
        List<CompraDTO> lista = new ArrayList<>();
        lista.addAll(DATOS.listar(texto));
        return lista;
    }

    public boolean insertar(CompraDTO obj) throws RemoteException {
        verificarConexion();
        return DATOS.insertar(obj);
    }

    public CompraDTO buscar(int id) throws RemoteException {
        verificarConexion();
        return DATOS.buscar(id);
    }

    public boolean eliminar(int id) throws RemoteException {
    verificarConexion();
    return DATOS.eliminar(id);
}
    public boolean registrarCompraCompleta(
        CompraDTO compra,
        List<DetalleCompraDTO> detalles
) throws RemoteException {

    verificarConexion();
    return DATOS.registrarCompraCompleta(compra, detalles);
}
}


