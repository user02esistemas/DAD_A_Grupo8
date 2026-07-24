package Presentacion.PedidoDelivery;

import Control.NotificacionControl;
import Control.PedidoDeliveryControl;
import Control.RepartidorControl;

import DTO.NotificacionDTO;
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
import java.util.HashMap;
import java.util.Map;

@WebServlet(name = "SrvNotificacionConsultar", urlPatterns = {"/SrvNotificacionConsultar"})
public class SrvNotificacionConsultar extends HttpServlet {

    private final NotificacionControl control = new NotificacionControl();
    private final PedidoDeliveryControl pedidoControl = new PedidoDeliveryControl();
    private final RepartidorControl repartidorControl = new RepartidorControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String buscar = request.getParameter("txtBuscar");

            if (buscar == null) {
                buscar = "";
            }

            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("idRol") == null) {
                response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp");
                return;
            }

            int idRol = Integer.parseInt(session.getAttribute("idRol").toString());

            List<NotificacionDTO> lista;

            /*
             * Rol 3 = Repartidor
             * El repartidor solo ve notificaciones de pedidos asociados
             * a su idRepartidor.
             */
            if (idRol == 3) {

                Object idRepartidorObj = session.getAttribute("idRepartidor");

                if (idRepartidorObj == null) {
                    request.setAttribute("error", "No se encontró el repartidor asociado a la sesión.");
                    request.setAttribute("listaNotificaciones", null);
                    request.setAttribute("buscar", buscar);

                    request.getRequestDispatcher("/jsp/PedidoDelivery/notificaciones.jsp").forward(request, response);
                    return;
                }

                int idRepartidor = Integer.parseInt(idRepartidorObj.toString());

                lista = control.listarPorRepartidor(buscar, idRepartidor);
                marcarComoLeidas(lista);

            } else {

                /*
                 * Admin / Cajero ven todas las notificaciones.
                 */
                lista = control.listar(buscar);
            }

            Map<Integer, PedidoDeliveryDTO> pedidosPorId = new HashMap<>();
            Map<Integer, String> repartidoresPorId = new HashMap<>();

            if (lista != null) {
                for (NotificacionDTO notificacion : lista) {
                    try {
                        PedidoDeliveryDTO pedido = pedidoControl.buscar(notificacion.getIdPedido());

                        if (pedido != null) {
                            pedidosPorId.put(notificacion.getIdPedido(), pedido);
                        }
                    } catch (Exception ex) {
                        ex.printStackTrace();
                    }
                }
            }

            try {
                List<RepartidorDTO> repartidores = repartidorControl.listar("");

                if (repartidores != null) {
                    for (RepartidorDTO repartidor : repartidores) {
                        repartidoresPorId.put(repartidor.getIdRepartidor(), repartidor.getNombre());
                    }
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            request.setAttribute("listaNotificaciones", lista);
            request.setAttribute("pedidosPorId", pedidosPorId);
            request.setAttribute("repartidoresPorId", repartidoresPorId);
            request.setAttribute("idRolVista", idRol);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/PedidoDelivery/notificaciones.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("error", "Error RMI en Notificaciones: " + e.getMessage());
            request.getRequestDispatcher("/jsp/PedidoDelivery/notificaciones.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void marcarComoLeidas(List<NotificacionDTO> lista) {
        if (lista == null) {
            return;
        }

        for (NotificacionDTO notificacion : lista) {
            try {
                if (!notificacion.isLeido()) {
                    notificacion.setLeido(true);
                    control.editar(notificacion);
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}
