package Servicio;

import DAO.*;
import Interfaces.*;
import java.net.InetAddress;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;

public class ServidorSistema {

    public static void main(String[] args) {

        int PUERTO = 3239;

        try {

            // ======= Crear los objetos remotos =======
            RolDAO rolDAO = new RolDAO();
            UsuarioDAO usuarioDAO = new UsuarioDAO();
            AuditoriaDAO auditoriaDAO = new AuditoriaDAO();

            CategoriaDAO categoriaDAO = new CategoriaDAO();
            MarcaDAO marcaDAO = new MarcaDAO();
            UnidadMedidaDAO unidadDAO = new UnidadMedidaDAO();
            ProductoDAO productoDAO = new ProductoDAO();
            InventarioDAO inventarioDAO = new InventarioDAO();
            MovimientoInventarioDAO movimientoDAO = new MovimientoInventarioDAO();

            ProveedorDAO proveedorDAO = new ProveedorDAO();
            CompraDAO compraDAO = new CompraDAO();
            DetalleCompraDAO detalleCompraDAO = new DetalleCompraDAO();

            ClienteDAO clienteDAO = new ClienteDAO();
            VentaDAO ventaDAO = new VentaDAO();
            DetalleVentaDAO detalleVentaDAO = new DetalleVentaDAO();

            MetodoPagoDAO metodoPagoDAO = new MetodoPagoDAO();
            PagoDAO pagoDAO = new PagoDAO();

            RepartidorDAO repartidorDAO = new RepartidorDAO();
            PedidoDeliveryDAO pedidoDAO = new PedidoDeliveryDAO();
            ConfiguracionDeliveryDAO configuracionDeliveryDAO = new ConfiguracionDeliveryDAO();
            HistorialPedidoDeliveryDAO historialPedidoDeliveryDAO = new HistorialPedidoDeliveryDAO();

            NotificacionDAO notificacionDAO = new NotificacionDAO();
            ReporteDAO reporteDAO = new ReporteDAO();

            // ======= Crear Registro RMI =======
            Registry registry = LocateRegistry.createRegistry(PUERTO);

            // ======= Registrar Servicios =======
            registry.rebind("Rol", (IRol) rolDAO);
            registry.rebind("Usuario", (IUsuario) usuarioDAO);
            registry.rebind("Auditoria", (IAuditoria) auditoriaDAO);

            registry.rebind("Categoria", (ICategoria) categoriaDAO);
            registry.rebind("Marca", (IMarca) marcaDAO);
            registry.rebind("UnidadMedida", (IUnidadMedida) unidadDAO);
            registry.rebind("Producto", (IProducto) productoDAO);
            registry.rebind("Inventario", (IInventario) inventarioDAO);
            registry.rebind("MovimientoInventario", (IMovimientoInventario) movimientoDAO);

            registry.rebind("Proveedor", (IProveedor) proveedorDAO);
            registry.rebind("Compra", (ICompra) compraDAO);
            registry.rebind("DetalleCompra", (IDetalleCompra) detalleCompraDAO);

            registry.rebind("Cliente", (ICliente) clienteDAO);
            registry.rebind("Venta", (IVenta) ventaDAO);
            registry.rebind("DetalleVenta", (IDetalleVenta) detalleVentaDAO);

            registry.rebind("MetodoPago", (IMetodoPago) metodoPagoDAO);
            registry.rebind("Pago", (IPago) pagoDAO);

            registry.rebind("Repartidor", (IRepartidor) repartidorDAO);
            registry.rebind("PedidoDelivery", (IPedidoDelivery) pedidoDAO);
            registry.rebind("ConfiguracionDelivery", (IConfiguracionDelivery) configuracionDeliveryDAO);
            registry.rebind("HistorialPedidoDelivery", (IHistorialPedidoDelivery) historialPedidoDeliveryDAO);

            registry.rebind("Notificacion", (INotificacion) notificacionDAO);
            registry.rebind("Reporte", (IReporte) reporteDAO);

            // ======= Mensajes =======
            String dirIP = InetAddress.getLocalHost().getHostAddress();

            System.out.println("============================================");
            System.out.println("   SERVIDOR RMI - NEGOCIOS ROMERO");
            System.out.println("============================================");
            System.out.println("Servidor iniciado correctamente.");
            System.out.println("IP      : " + dirIP);
            System.out.println("Puerto  : " + PUERTO);
            System.out.println("Servicios registrados: 23");
            System.out.println("============================================");

        } catch (Exception e) {

            System.out.println("Error al iniciar el servidor.");
            e.printStackTrace();

        }

    }

}
