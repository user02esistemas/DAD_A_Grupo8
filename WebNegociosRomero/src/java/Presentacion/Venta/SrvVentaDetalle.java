package Presentacion.Venta;

import Control.VentaControl;
import Control.ClienteControl;
import Control.UsuarioControl;
import Control.DetalleVentaControl;
import Control.ProductoControl;
import Control.PagoControl;
import Control.MetodoPagoControl;
import Control.PedidoDeliveryControl;
import Control.RepartidorControl;
import Control.HistorialPedidoDeliveryControl;

import DTO.VentaDTO;
import DTO.ClienteDTO;
import DTO.UsuarioDTO;
import DTO.DetalleVentaDTO;
import DTO.ProductoDTO;
import DTO.PagoDTO;
import DTO.MetodoPagoDTO;
import DTO.HistorialPedidoDeliveryDTO;
import DTO.PedidoDeliveryDTO;
import DTO.RepartidorDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvVentaDetalle", urlPatterns = {"/SrvVentaDetalle"})
public class SrvVentaDetalle extends HttpServlet {

    private final VentaControl controlVenta = new VentaControl();
    private final ClienteControl controlCliente = new ClienteControl();
    private final UsuarioControl controlUsuario = new UsuarioControl();
    private final DetalleVentaControl controlDetalle = new DetalleVentaControl();
    private final ProductoControl controlProducto = new ProductoControl();
    private final PagoControl controlPago = new PagoControl();
    private final MetodoPagoControl controlMetodoPago = new MetodoPagoControl();
    private final PedidoDeliveryControl controlPedido = new PedidoDeliveryControl();
    private final RepartidorControl controlRepartidor = new RepartidorControl();
    private final HistorialPedidoDeliveryControl controlHistorial = new HistorialPedidoDeliveryControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idVentaParam = request.getParameter("idVenta");

            if (idVentaParam == null || idVentaParam.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/SrvVentaConsultar");
                return;
            }

            int idVenta = Integer.parseInt(idVentaParam);

            VentaDTO venta = controlVenta.buscar(idVenta);

            if (venta == null) {
                request.setAttribute("error", "No se encontró la venta seleccionada.");
                request.getRequestDispatcher("/jsp/Venta/detalleCompleto.jsp").forward(request, response);
                return;
            }

            HttpSession session = request.getSession(false);

            if (session != null && session.getAttribute("idRol") != null) {
                int idRol = Integer.parseInt(session.getAttribute("idRol").toString());

                if (idRol == 4) {
                    Object idClienteObj = session.getAttribute("idCliente");

                    if (idClienteObj == null
                            || venta.getIdCliente() != Integer.parseInt(idClienteObj.toString())) {
                        response.sendRedirect(request.getContextPath() + "/SrvDashboard?permiso=denegado");
                        return;
                    }
                }
            }
            ClienteDTO cliente = controlCliente.buscar(venta.getIdCliente());
            UsuarioDTO usuario = controlUsuario.buscar(venta.getIdUsuario());

            List<DetalleVentaDTO> listaDetalles = controlDetalle.listar(idVenta);
            List<ProductoDTO> listaProductos = controlProducto.listar("");

            PagoDTO pago = controlPago.buscarPorVenta(idVenta);

            MetodoPagoDTO metodoPago = null;

            if (pago != null) {
                metodoPago = controlMetodoPago.buscar(pago.getIdMetodoPago());
            }

            PedidoDeliveryDTO pedidoDelivery = controlPedido.buscarPorVenta(idVenta);

            RepartidorDTO repartidor = null;

            if (pedidoDelivery != null && pedidoDelivery.getIdRepartidor() != null) {
                repartidor = controlRepartidor.buscar(pedidoDelivery.getIdRepartidor());
            }

            List<HistorialPedidoDeliveryDTO> historialPedido = null;

            if (pedidoDelivery != null) {
                historialPedido = controlHistorial.listarPorPedido(pedidoDelivery.getIdPedido());
            }

            request.setAttribute("venta", venta);
            request.setAttribute("cliente", cliente);
            request.setAttribute("usuario", usuario);
            request.setAttribute("listaDetalles", listaDetalles);
            request.setAttribute("listaProductos", listaProductos);
            request.setAttribute("pago", pago);
            request.setAttribute("metodoPago", metodoPago);
            request.setAttribute("pedidoDelivery", pedidoDelivery);
            request.setAttribute("repartidor", repartidor);
            request.setAttribute("historialPedido", historialPedido);

            request.getRequestDispatcher("/jsp/Venta/detalleCompleto.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("error", "Error al cargar detalle completo de venta: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Venta/detalleCompleto.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
