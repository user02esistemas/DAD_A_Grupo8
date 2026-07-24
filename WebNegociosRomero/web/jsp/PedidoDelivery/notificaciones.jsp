<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="Control.NotificacionControl"%>
<%@page import="Control.RepartidorControl"%>
<%@page import="DTO.NotificacionDTO"%>
<%@page import="DTO.PedidoDeliveryDTO"%>
<%@page import="DTO.RepartidorDTO"%>

<%
    request.setAttribute("tituloPagina", "Notificaciones");
    request.setAttribute("subtituloPagina", "Avisos y seguimiento de pedidos delivery");
    request.setAttribute("menuActivo", "notificaciones");

    List<NotificacionDTO> listaNotificacionesVista = (List<NotificacionDTO>) request.getAttribute("listaNotificaciones");
    Map<Integer, PedidoDeliveryDTO> pedidosPorId = (Map<Integer, PedidoDeliveryDTO>) request.getAttribute("pedidosPorId");
    Map<Integer, String> repartidoresPorId = (Map<Integer, String>) request.getAttribute("repartidoresPorId");
    int idRolVista = 0;

    try {
        Object idRolObj = request.getAttribute("idRolVista") != null
                ? request.getAttribute("idRolVista")
                : session.getAttribute("idRol");

        if (idRolObj != null) {
            idRolVista = Integer.parseInt(idRolObj.toString());
        }
    } catch (Exception ex) {
        idRolVista = 0;
    }

    boolean esRepartidorVista = idRolVista == 3;
    String buscarNotificacion = (String) request.getAttribute("buscar");

    if (buscarNotificacion == null) {
        buscarNotificacion = "";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Notificaciones - Negocios Romero</title>
</head>

<body>

<div class="app-layout">

    <%@ include file="/WEB-INF/jspf/sidebar.jspf" %>

    <main class="app-main">

        <%@ include file="/WEB-INF/jspf/topbar.jspf" %>

        <section class="app-content">

            <div class="internal-page">

                <div class="internal-header">

                    <div class="internal-title-group">
                        <div class="internal-header-icon">
                            <i class="bi bi-bell"></i>
                        </div>

                        <div>
                            <h3>Notificaciones de Pedidos</h3>
                            <p>Consulte mensajes, estado real del pedido y lectura de la notificación.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvPedidoConsultar"
                       class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver a Pedidos
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%= request.getAttribute("error") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvNotificacionConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar notificación por mensaje o estado..."
                                       value="<%=buscarNotificacion%>">
                            </div>
                        </div>

                        <div class="col-lg-3 col-md-4 d-grid">
                            <button type="submit" class="btn btn-dark">
                                <i class="bi bi-search"></i> Buscar
                            </button>
                        </div>

                    </form>

                </div>

                <div class="data-card">

                    <div class="data-card-header">
                        <div>
                            <h5>Listado de notificaciones</h5>
                            <span>
                                <% if (listaNotificacionesVista != null) { %>
                                    <%=listaNotificacionesVista.size()%> notificación(es) encontrada(s)
                                <% } else { %>
                                    0 notificaciones encontradas
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Mensaje</th>
                                    <th>Fecha Envío</th>
                                    <th>Tipo</th>
                                    <th>Lectura</th>
                                    <th>Estado pedido</th>
                                    <th>Pedido</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaNotificacionesVista != null && !listaNotificacionesVista.isEmpty()) { %>

                                    <% for (NotificacionDTO notificacionItem : listaNotificacionesVista) { %>
                                        <%
                                            if (esRepartidorVista && !notificacionItem.isLeido()) {
                                                try {
                                                    notificacionItem.setLeido(true);
                                                    new NotificacionControl().editar(notificacionItem);
                                                } catch (Exception ex) {
                                                    ex.printStackTrace();
                                                }
                                            }

                                            PedidoDeliveryDTO pedidoNotificacion = pedidosPorId != null
                                                    ? pedidosPorId.get(notificacionItem.getIdPedido())
                                                    : null;
                                            String estadoPedido = pedidoNotificacion != null && pedidoNotificacion.getEstadoPedido() != null
                                                    ? pedidoNotificacion.getEstadoPedido()
                                                    : "Sin estado";
                                            String mensajeVista = notificacionItem.getMensaje();

                                            if (!esRepartidorVista && pedidoNotificacion != null
                                                    && mensajeVista != null
                                                    && mensajeVista.toLowerCase().contains("se te ha asignado")) {

                                                Integer idRepartidor = pedidoNotificacion.getIdRepartidor();
                                                String nombreRepartidor = idRepartidor != null
                                                        ? "repartidor ID " + idRepartidor
                                                        : "repartidor sin asignar";

                                                if (idRepartidor != null && repartidoresPorId != null && repartidoresPorId.get(idRepartidor) != null) {
                                                    nombreRepartidor = repartidoresPorId.get(idRepartidor);
                                                } else if (idRepartidor != null) {
                                                    try {
                                                        RepartidorDTO repartidorMensaje = new RepartidorControl().buscar(idRepartidor);

                                                        if (repartidorMensaje != null && repartidorMensaje.getNombre() != null) {
                                                            nombreRepartidor = repartidorMensaje.getNombre();
                                                        }
                                                    } catch (Exception ex) {
                                                        nombreRepartidor = "repartidor ID " + idRepartidor;
                                                    }
                                                }

                                                mensajeVista = "Pedido delivery #" + pedidoNotificacion.getIdPedido()
                                                        + " asignado a " + nombreRepartidor
                                                        + " correspondiente a la venta #" + pedidoNotificacion.getIdVenta() + ".";
                                            }
                                        %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=notificacionItem.getIdNotificacion()%>
                                            </td>

                                            <td class="fw-bold text-dark">
                                                <%=mensajeVista%>
                                            </td>

                                            <td>
                                                <%=notificacionItem.getFechaEnvio()%>
                                            </td>

                                            <td>
                                                <% if ("PEDIDO".equalsIgnoreCase(notificacionItem.getTipoNotificacion())) { %>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-box-seam"></i> PEDIDO
                                                    </span>
                                                <% } else if ("DELIVERY".equalsIgnoreCase(notificacionItem.getTipoNotificacion())) { %>
                                                    <span class="status-pill status-warning">
                                                        <i class="bi bi-truck"></i> DELIVERY
                                                    </span>
                                                <% } else if ("PAGO".equalsIgnoreCase(notificacionItem.getTipoNotificacion())) { %>
                                                    <span class="status-pill status-active">
                                                        <i class="bi bi-credit-card"></i> PAGO
                                                    </span>
                                                <% } else { %>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-info-circle"></i>
                                                        <%=notificacionItem.getTipoNotificacion()%>
                                                    </span>
                                                <% } %>
                                            </td>

                                            <td>
                                                <% if (notificacionItem.isLeido()) { %>
                                                    <span class="status-pill status-active">
                                                        <i class="bi bi-check-circle"></i> Leída
                                                    </span>
                                                <% } else { %>
                                                    <span class="status-pill status-warning">
                                                        <i class="bi bi-clock"></i> Pendiente
                                                    </span>
                                                <% } %>
                                            </td>

                                            <td>
                                                <% if ("Entregado".equalsIgnoreCase(estadoPedido)) { %>
                                                    <span class="status-pill status-active">
                                                        <i class="bi bi-check-circle"></i> ENTREGADO
                                                    </span>
                                                <% } else if ("En camino".equalsIgnoreCase(estadoPedido)) { %>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-truck"></i> EN CAMINO
                                                    </span>
                                                <% } else if ("Cancelado".equalsIgnoreCase(estadoPedido)) { %>
                                                    <span class="status-pill status-inactive">
                                                        <i class="bi bi-x-circle"></i> CANCELADO
                                                    </span>
                                                <% } else { %>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-info-circle"></i> <%=estadoPedido%>
                                                    </span>
                                                <% } %>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-truck-front"></i>
                                                    ID <%=notificacionItem.getIdPedido()%>
                                                </span>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="7">
                                            <div class="empty-state">
                                                <i class="bi bi-bell-slash"></i>
                                                <h5>No se encontraron notificaciones</h5>
                                                <p class="mb-0">
                                                    No hay notificaciones registradas o la búsqueda no obtuvo resultados.
                                                </p>
                                            </div>
                                        </td>
                                    </tr>

                                <% } %>

                            </tbody>

                        </table>

                    </div>

                </div>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>
