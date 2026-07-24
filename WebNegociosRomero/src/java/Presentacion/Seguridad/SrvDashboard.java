package Presentacion.Seguridad;

import Control.ClienteControl;
import Control.ProductoControl;
import Control.VentaControl;
import Control.PagoControl;
import Control.PedidoDeliveryControl;
import Control.NotificacionControl;
import Control.UsuarioControl;
import Control.CompraControl;
import Control.InventarioControl;

import DTO.PagoDTO;
import DTO.PedidoDeliveryDTO;
import DTO.NotificacionDTO;
import DTO.ClienteDTO;
import DTO.InventarioDTO;
import DTO.VentaDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvDashboard", urlPatterns = {"/SrvDashboard"})
public class SrvDashboard extends HttpServlet {

    private final ClienteControl clienteControl = new ClienteControl();
    private final ProductoControl productoControl = new ProductoControl();
    private final VentaControl ventaControl = new VentaControl();
    private final PagoControl pagoControl = new PagoControl();
    private final PedidoDeliveryControl pedidoControl = new PedidoDeliveryControl();
    private final NotificacionControl notificacionControl = new NotificacionControl();
    private final UsuarioControl usuarioControl = new UsuarioControl();
    private final CompraControl compraControl = new CompraControl();
    private final InventarioControl inventarioControl = new InventarioControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp?sesion=expirada");
            return;
        }

        int idRol = 0;

        try {
            Object rolObj = session.getAttribute("idRol");
            if (rolObj != null) {
                idRol = Integer.parseInt(rolObj.toString());
            }
        } catch (Exception e) {
            idRol = 0;
        }

        int totalClientes = 0;
        int totalProductos = 0;
        int totalVentas = 0;
        int totalPagos = 0;
        int totalUsuarios = 0;
        int totalCompras = 0;
        int totalInventario = 0;
        int totalPedidos = 0;
        int unidadesInventario = 0;
        int stockBajo = 0;
        int stockCritico = 0;
        int productosSinInventario = 0;

        int pagosPendientes = 0;
        int pagosFallidos = 0;
        int pedidosPendientes = 0;
        int pedidosEnCamino = 0;
        int pedidosEntregados = 0;
        int notificacionesNoLeidas = 0;
        ClienteDTO clienteSesion = null;

        try {
            if (idRol == 1 || idRol == 2) {
                totalClientes = clienteControl.listar("").size();
                totalProductos = productoControl.listar("").size();
                totalVentas = ventaControl.listar("").size();

                List<PagoDTO> pagos = pagoControl.listar("");
                totalPagos = pagos.size();

                for (PagoDTO p : pagos) {
                    if ("PENDIENTE".equalsIgnoreCase(p.getEstado())) {
                        pagosPendientes++;
                    } else if ("FALLIDO".equalsIgnoreCase(p.getEstado())) {
                        pagosFallidos++;
                    }
                }
            }

            if (idRol == 1) {
                totalUsuarios = usuarioControl.listar("").size();
                totalCompras = compraControl.listar("").size();

                List<InventarioDTO> inventario = inventarioControl.listar("");
                totalInventario = inventario.size();

                for (InventarioDTO item : inventario) {
                    unidadesInventario += item.getStockActual();

                    if (item.getStockActual() <= 0) {
                        stockCritico++;
                    } else if (item.getStockActual() <= item.getStockMinimo()) {
                        stockBajo++;
                    }
                }

                productosSinInventario = Math.max(0, totalProductos - totalInventario);
            }

            if (idRol == 1 || idRol == 3) {
                List<PedidoDeliveryDTO> pedidos;

                if (idRol == 3 && session.getAttribute("idRepartidor") != null) {
                    int idRepartidor = Integer.parseInt(session.getAttribute("idRepartidor").toString());
                    pedidos = pedidoControl.listarPorRepartidor(idRepartidor);
                } else {
                    pedidos = pedidoControl.listar("");
                }

                totalPedidos = pedidos.size();

                for (PedidoDeliveryDTO p : pedidos) {
                    if ("PENDIENTE".equalsIgnoreCase(p.getEstadoPedido())
                            || "ASIGNADO".equalsIgnoreCase(p.getEstadoPedido())) {
                        pedidosPendientes++;
                    } else if ("EN CAMINO".equalsIgnoreCase(p.getEstadoPedido())) {
                        pedidosEnCamino++;
                    } else if ("ENTREGADO".equalsIgnoreCase(p.getEstadoPedido())) {
                        pedidosEntregados++;
                    }
                }

                List<NotificacionDTO> notificaciones;

                if (idRol == 3 && session.getAttribute("idRepartidor") != null) {
                    int idRepartidor = Integer.parseInt(session.getAttribute("idRepartidor").toString());
                    notificaciones = notificacionControl.listarPorRepartidor("", idRepartidor);
                } else {
                    notificaciones = notificacionControl.listar("");
                }

                for (NotificacionDTO n : notificaciones) {
                    if (!n.isLeido()) {
                        notificacionesNoLeidas++;
                    }
                }
            }

            if (idRol == 4) {
                Object idUsuarioObj = session.getAttribute("idUsuario");

                if (idUsuarioObj != null) {
                    int idUsuario = Integer.parseInt(idUsuarioObj.toString());
                    String correo = session.getAttribute("correo") != null
                            ? session.getAttribute("correo").toString()
                            : null;

                    clienteSesion = clienteControl.buscarPorUsuarioOCorreo(idUsuario, correo);
                }

                if (clienteSesion != null) {
                    List<VentaDTO> ventasCliente = ventaControl.listarPorCliente(clienteSesion.getIdCliente());
                    List<PedidoDeliveryDTO> pedidosCliente = pedidoControl.listarPorCliente(
                            clienteSesion.getIdCliente(),
                            ventasCliente
                    );

                    totalVentas = ventasCliente.size();
                    totalPedidos = pedidosCliente.size();

                    for (PedidoDeliveryDTO p : pedidosCliente) {
                        if ("PENDIENTE".equalsIgnoreCase(p.getEstadoPedido())) {
                            pedidosPendientes++;
                        } else if ("EN CAMINO".equalsIgnoreCase(p.getEstadoPedido())
                                || "ASIGNADO".equalsIgnoreCase(p.getEstadoPedido())) {
                            pedidosEnCamino++;
                        } else if ("ENTREGADO".equalsIgnoreCase(p.getEstadoPedido())) {
                            pedidosEntregados++;
                        }
                    }

                    session.setAttribute("idCliente", clienteSesion.getIdCliente());
                    session.setAttribute("nombreCliente", clienteSesion.getNombre());
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorDashboard", "No se pudieron cargar algunas estadísticas: " + e.getMessage());
        }

        request.setAttribute("totalClientes", totalClientes);
        request.setAttribute("totalProductos", totalProductos);
        request.setAttribute("totalVentas", totalVentas);
        request.setAttribute("totalPagos", totalPagos);
        request.setAttribute("totalUsuarios", totalUsuarios);
        request.setAttribute("totalCompras", totalCompras);
        request.setAttribute("totalInventario", totalInventario);
        request.setAttribute("totalPedidos", totalPedidos);
        request.setAttribute("unidadesInventario", unidadesInventario);
        request.setAttribute("stockBajo", stockBajo);
        request.setAttribute("stockCritico", stockCritico);
        request.setAttribute("productosSinInventario", productosSinInventario);

        request.setAttribute("pagosPendientes", pagosPendientes);
        request.setAttribute("pagosFallidos", pagosFallidos);
        request.setAttribute("pedidosPendientes", pedidosPendientes);
        request.setAttribute("pedidosEnCamino", pedidosEnCamino);
        request.setAttribute("pedidosEntregados", pedidosEntregados);
        request.setAttribute("notificacionesNoLeidas", notificacionesNoLeidas);
        request.setAttribute("clienteSesion", clienteSesion);

        request.getRequestDispatcher("/jsp/Seguridad/dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
