package Presentacion.PedidoDelivery;

import Control.HistorialPedidoDeliveryControl;
import Control.NotificacionControl;
import Control.PedidoDeliveryControl;
import Control.RepartidorControl;

import DTO.HistorialPedidoDeliveryDTO;
import DTO.NotificacionDTO;
import DTO.PedidoDeliveryDTO;

import Util.AuditoriaHelper;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "SrvPedidoCambiarEstado", urlPatterns = {"/SrvPedidoCambiarEstado"})
public class SrvPedidoCambiarEstado extends HttpServlet {

    private final PedidoDeliveryControl controlPedido = new PedidoDeliveryControl();
    private final HistorialPedidoDeliveryControl controlHistorial = new HistorialPedidoDeliveryControl();
    private final RepartidorControl controlRepartidor = new RepartidorControl();
    private final NotificacionControl controlNotificacion = new NotificacionControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("idRol") == null) {
                response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp");
                return;
            }

            String idPedidoParam = request.getParameter("idPedido");
            String accion = request.getParameter("accion");

            if (idPedidoParam == null || idPedidoParam.trim().isEmpty()
                    || accion == null || accion.trim().isEmpty()) {

                response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=datos");
                return;
            }

            int idPedido = Integer.parseInt(idPedidoParam);
            int idRol = Integer.parseInt(session.getAttribute("idRol").toString());
            int idUsuario = session.getAttribute("idUsuario") != null
                    ? Integer.parseInt(session.getAttribute("idUsuario").toString())
                    : 0;

            PedidoDeliveryDTO pedido = controlPedido.buscar(idPedido);

            if (pedido == null) {
                response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=noexiste");
                return;
            }

            /*
             * Seguridad:
             * Si es repartidor, solo puede cambiar pedidos asignados a él.
             */
            if (idRol == 3) {

                Object idRepartidorObj = session.getAttribute("idRepartidor");

                if (idRepartidorObj == null) {
                    response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=sinrepartidor");
                    return;
                }

                int idRepartidorSesion = Integer.parseInt(idRepartidorObj.toString());

                if (pedido.getIdRepartidor() == null
                        || pedido.getIdRepartidor() != idRepartidorSesion) {

                    response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=sinpermiso");
                    return;
                }
            }

            String estadoActual = pedido.getEstadoPedido();
            String nuevoEstado = "";
            boolean actualizado = false;
            String observacionHistorial = request.getParameter("txtObservacionEntrega");

            if ("aceptar".equalsIgnoreCase(accion)) {

                if (!"Asignado".equalsIgnoreCase(estadoActual)) {
                    response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=estadoinvalido");
                    return;
                }

                nuevoEstado = "En camino";
                pedido.setEstadoPedido(nuevoEstado);
                pedido.setFechaAceptado(new java.sql.Timestamp(System.currentTimeMillis()));
                pedido.setFechaEnCamino(new java.sql.Timestamp(System.currentTimeMillis()));
                actualizado = controlPedido.editar(pedido);

                if (actualizado && pedido.getIdRepartidor() != null) {
                    try {
                        controlRepartidor.actualizarDisponibilidad(pedido.getIdRepartidor(), false);
                    } catch (Exception ex) {
                        ex.printStackTrace();
                    }
                }

            } else if ("entregar".equalsIgnoreCase(accion)) {

                if (!"En camino".equalsIgnoreCase(estadoActual)) {
                    response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=estadoinvalido");
                    return;
                }

                nuevoEstado = "Entregado";
                String codigoConfirmacion = request.getParameter("txtCodigoConfirmacion");
                String recibidoPor = request.getParameter("txtRecibidoPor");
                String evidenciaEntrega = request.getParameter("txtEvidenciaEntrega");

                if (codigoConfirmacion == null || codigoConfirmacion.trim().isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=codigo");
                    return;
                }

                if (recibidoPor == null || recibidoPor.trim().isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=recibido");
                    return;
                }

                actualizado = controlPedido.registrarEntrega(
                        idPedido,
                        codigoConfirmacion.trim(),
                        recibidoPor.trim(),
                        observacionHistorial != null ? observacionHistorial.trim() : "",
                        evidenciaEntrega != null ? evidenciaEntrega.trim() : ""
                );

                if (actualizado && pedido.getIdRepartidor() != null) {
                    try {
                        controlRepartidor.actualizarDisponibilidad(pedido.getIdRepartidor(), true);
                    } catch (Exception ex) {
                        ex.printStackTrace();
                    }
                }

            } else if ("cancelar".equalsIgnoreCase(accion)) {

                /*
                 * Solo admin o cajero deberían cancelar.
                 * Repartidor no cancela pedidos desde su panel.
                 */
                if (idRol == 3) {
                    response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=sinpermiso");
                    return;
                }

                if ("Entregado".equalsIgnoreCase(estadoActual)) {
                    response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=estadoinvalido");
                    return;
                }

                nuevoEstado = "Cancelado";
                pedido.setEstadoPedido(nuevoEstado);
                actualizado = controlPedido.editar(pedido);

                if (actualizado && pedido.getIdRepartidor() != null) {
                    try {
                        controlRepartidor.actualizarDisponibilidad(pedido.getIdRepartidor(), true);
                    } catch (Exception ex) {
                        ex.printStackTrace();
                    }
                }

            } else {
                response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=accion");
                return;
            }

            if (actualizado) {
                marcarNotificacionesLeidas(idPedido);

                try {
                    controlHistorial.insertar(new HistorialPedidoDeliveryDTO(
                            0,
                            idPedido,
                            estadoActual,
                            nuevoEstado,
                            new java.sql.Timestamp(System.currentTimeMillis()),
                            idUsuario,
                            observacionHistorial != null ? observacionHistorial.trim() : null
                    ));
                } catch (Exception ex) {
                    ex.printStackTrace();
                }

                try {
                    AuditoriaHelper.registrar(
                            request,
                            "Cambió estado de pedido delivery #" + idPedido + " a " + nuevoEstado,
                            "PedidoDelivery"
                    );
                } catch (Exception ex) {
                    ex.printStackTrace();
                }

                response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?mensaje=estado");
                return;

            } else {
                response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=actualizar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar?error=excepcion");
        }
    }

    private void marcarNotificacionesLeidas(int idPedido) {
        try {
            for (NotificacionDTO notificacion : controlNotificacion.listar("")) {
                if (notificacion.getIdPedido() == idPedido && !notificacion.isLeido()) {
                    notificacion.setLeido(true);
                    controlNotificacion.editar(notificacion);
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
