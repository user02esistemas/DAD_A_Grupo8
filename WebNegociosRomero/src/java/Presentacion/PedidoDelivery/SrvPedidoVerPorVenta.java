package Presentacion.PedidoDelivery;

import Control.PedidoDeliveryControl;
import Control.RepartidorControl;
import Control.VentaControl;
import Control.ClienteControl;
import Control.HistorialPedidoDeliveryControl;

import DTO.HistorialPedidoDeliveryDTO;
import DTO.PedidoDeliveryDTO;
import DTO.RepartidorDTO;
import DTO.VentaDTO;
import DTO.ClienteDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvPedidoVerPorVenta", urlPatterns = {"/SrvPedidoVerPorVenta"})
public class SrvPedidoVerPorVenta extends HttpServlet {

    private final PedidoDeliveryControl controlPedido = new PedidoDeliveryControl();
    private final RepartidorControl controlRepartidor = new RepartidorControl();
    private final VentaControl controlVenta = new VentaControl();
    private final ClienteControl controlCliente = new ClienteControl();
    private final HistorialPedidoDeliveryControl controlHistorial = new HistorialPedidoDeliveryControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idVentaParam = request.getParameter("idVenta");
            HttpSession session = request.getSession(false);
            boolean esCliente = false;

            if (session != null && session.getAttribute("idRol") != null) {
                esCliente = Integer.parseInt(session.getAttribute("idRol").toString()) == 4;
            }

            if (idVentaParam == null || idVentaParam.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + (esCliente ? "/SrvClienteMisPedidos" : "/SrvVentaConsultar"));
                return;
            }

            int idVenta = Integer.parseInt(idVentaParam);

            VentaDTO venta = controlVenta.buscar(idVenta);

            if (venta == null) {
                request.setAttribute("error", "No se encontró la venta seleccionada.");
                request.getRequestDispatcher("/jsp/PedidoDelivery/verPorVenta.jsp").forward(request, response);
                return;
            }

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

            PedidoDeliveryDTO pedido = controlPedido.buscarPorVenta(idVenta);

            RepartidorDTO repartidor = null;

            if (pedido != null && pedido.getIdRepartidor() != null) {
                repartidor = controlRepartidor.buscar(pedido.getIdRepartidor());
            }

            List<HistorialPedidoDeliveryDTO> historial = null;

            if (pedido != null) {
                historial = controlHistorial.listarPorPedido(pedido.getIdPedido());
            }

            request.setAttribute("venta", venta);
            request.setAttribute("cliente", cliente);
            request.setAttribute("pedido", pedido);
            request.setAttribute("repartidor", repartidor);
            request.setAttribute("historial", historial);

            request.getRequestDispatcher("/jsp/PedidoDelivery/verPorVenta.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("error", "Error al cargar seguimiento delivery: " + e.getMessage());
            request.getRequestDispatcher("/jsp/PedidoDelivery/verPorVenta.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
