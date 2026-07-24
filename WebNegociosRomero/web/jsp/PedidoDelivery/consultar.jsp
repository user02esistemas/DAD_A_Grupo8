<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.net.URLEncoder"%>
<%@page import="DTO.PedidoDeliveryDTO"%>
<%@page import="DTO.RepartidorDTO"%>

<%
    request.setAttribute("tituloPagina", "Pedidos Delivery");
    request.setAttribute("subtituloPagina", "Gestión de pedidos y reparto");
    request.setAttribute("menuActivo", "delivery");

    List<PedidoDeliveryDTO> listaPedidosVista = (List<PedidoDeliveryDTO>) request.getAttribute("listaPedidos");
    List<RepartidorDTO> listaRepartidoresVista = (List<RepartidorDTO>) request.getAttribute("listaRepartidores");

    String buscarPedido = (String) request.getAttribute("buscar");

    if (buscarPedido == null) {
        buscarPedido = "";
    }

    int paginaActual = request.getAttribute("paginaActual") != null ? (Integer) request.getAttribute("paginaActual") : 1;
    int totalPaginas = request.getAttribute("totalPaginas") != null ? (Integer) request.getAttribute("totalPaginas") : 1;
    int totalRegistros = request.getAttribute("totalRegistros") != null ? (Integer) request.getAttribute("totalRegistros") : (listaPedidosVista != null ? listaPedidosVista.size() : 0);
    String buscarUrl = URLEncoder.encode(buscarPedido, "UTF-8");

    Map<Integer, String> mapaRepartidores = new HashMap<>();

    if (listaRepartidoresVista != null) {
        for (RepartidorDTO repartidorItem : listaRepartidoresVista) {
            mapaRepartidores.put(repartidorItem.getIdRepartidor(), repartidorItem.getNombre());
        }
    }
    int idRolVista = 0;

    try {
        Object rolObjVista = session.getAttribute("idRol");
        if (rolObjVista != null) {
            idRolVista = Integer.parseInt(rolObjVista.toString());
        }
    } catch (Exception e) {
        idRolVista = 0;
    }

    boolean esRepartidorVista = idRolVista == 3;
    
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Pedidos Delivery - Negocios Romero</title>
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
                            <i class="bi bi-truck-front"></i>
                        </div>

                        <div>
                            <h3>Gestión de Pedidos Delivery</h3>
                            <p>Consulte pedidos, repartidores, direcciones, costos y estados de entrega.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">

                        <a href="<%=request.getContextPath()%>/SrvNotificacionConsultar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-bell"></i> Notificaciones
                        </a>

                        <% if (!esRepartidorVista) { %>
                        <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
                           class="btn btn-primary">
                            <i class="bi bi-receipt"></i> Ir a Ventas
                        </a>
                    <% } %>

                    </div>

                </div>

                <% if ("registrado".equals(request.getParameter("mensaje"))) { %>
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="bi bi-check-circle"></i>
                        Pedido delivery registrado correctamente.

                        <% if (request.getParameter("repartidor") != null) { %>
                            <strong>Repartidor asignado:</strong>
                            <%=request.getParameter("repartidor")%>.
                        <% } %>

                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%= request.getAttribute("error") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if ("codigo".equals(request.getParameter("error"))) { %>
                    <div class="alert alert-warning alert-dismissible fade show" role="alert">
                        <i class="bi bi-key"></i>
                        Debe ingresar el código de confirmación para cerrar la entrega.
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if ("recibido".equals(request.getParameter("error"))) { %>
                    <div class="alert alert-warning alert-dismissible fade show" role="alert">
                        <i class="bi bi-person-check"></i>
                        Debe indicar quién recibió el pedido.
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvPedidoConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por estado del pedido..."
                                       value="<%=buscarPedido%>">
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
                            <h5>Listado de pedidos</h5>
                            <span>
                                <% if (listaPedidosVista != null) { %>
                                    <%=totalRegistros%> pedido(s) encontrado(s)
                                <% } else { %>
                                    0 pedidos encontrados
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID Pedido</th>
                                    <th>Venta</th>
                                    <th>Repartidor</th>
                                    <th>Dirección</th>
                                    <th>Referencia</th>
                                    <th>Programación</th>
                                    <th>Distancia</th>
                                    <th class="text-end">Costo</th>
                                    <th>Estado</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaPedidosVista != null && !listaPedidosVista.isEmpty()) { %>

                                    <% for (PedidoDeliveryDTO pedidoItem : listaPedidosVista) { %>

                                        <%
                                            Integer idRepartidorVista = pedidoItem.getIdRepartidor();

                                            String nombreRepartidor = "Sin asignar";

                                            if (idRepartidorVista != null) {
                                                nombreRepartidor = mapaRepartidores.get(idRepartidorVista);

                                                if (nombreRepartidor == null) {
                                                    nombreRepartidor = "ID " + idRepartidorVista;
                                                }
                                            }
                                        %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=pedidoItem.getIdPedido()%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-receipt"></i>
                                                    Venta #<%=pedidoItem.getIdVenta()%>
                                                </span>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-person-badge"></i>
                                                    <%=nombreRepartidor%>
                                                </span>
                                            </td>

                                            <td>
                                                <%=pedidoItem.getDireccionEntrega() != null ? pedidoItem.getDireccionEntrega() : "Sin dirección"%>
                                            </td>

                                            <td>
                                                <%=pedidoItem.getReferencia() != null && !pedidoItem.getReferencia().trim().isEmpty()
                                                        ? pedidoItem.getReferencia()
                                                        : "Sin referencia"%>
                                            </td>

                                            <td>
                                                <strong><%=pedidoItem.getFechaEntregaProgramada() != null ? pedidoItem.getFechaEntregaProgramada() : "Sin fecha"%></strong>
                                                <% if (pedidoItem.getFranjaHoraria() != null && !pedidoItem.getFranjaHoraria().trim().isEmpty()) { %>
                                                    <br><small class="text-muted"><%=pedidoItem.getFranjaHoraria()%></small>
                                                <% } %>
                                            </td>

                                            <td>
                                                <%=pedidoItem.getDistanciaKm() != null ? String.format("%.2f km", pedidoItem.getDistanciaKm()) : "No calculada"%>
                                            </td>

                                            <td class="text-end fw-bold">
                                                S/. <%=String.format("%.2f", pedidoItem.getCostoEnvio())%>
                                            </td>

                                            <td>
                                                <% if ("PENDIENTE".equalsIgnoreCase(pedidoItem.getEstadoPedido())) { %>
                                                    <span class="status-pill status-warning">
                                                        <i class="bi bi-clock"></i> PENDIENTE
                                                    </span>
                                                <% } else if ("ASIGNADO".equalsIgnoreCase(pedidoItem.getEstadoPedido())) { %>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-person-check"></i> ASIGNADO
                                                    </span>
                                                <% } else if ("EN CAMINO".equalsIgnoreCase(pedidoItem.getEstadoPedido())) { %>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-truck"></i> EN CAMINO
                                                    </span>
                                                <% } else if ("ENTREGADO".equalsIgnoreCase(pedidoItem.getEstadoPedido())) { %>
                                                    <span class="status-pill status-active">
                                                        <i class="bi bi-check-circle"></i> ENTREGADO
                                                    </span>
                                                <% } else if ("CANCELADO".equalsIgnoreCase(pedidoItem.getEstadoPedido())) { %>
                                                    <span class="status-pill status-inactive">
                                                        <i class="bi bi-x-circle"></i> CANCELADO
                                                    </span>
                                                <% } else { %>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-info-circle"></i>
                                                        <%=pedidoItem.getEstadoPedido()%>
                                                    </span>
                                                <% } %>
                                            </td>

                                            <td>
                                               <div class="action-buttons">

                                                    <a href="<%=request.getContextPath()%>/SrvPedidoVerPorVenta?idVenta=<%=pedidoItem.getIdVenta()%>"
                                                       class="btn btn-outline-primary btn-icon"
                                                       title="Ver detalle del pedido">
                                                        <i class="bi bi-eye"></i>
                                                    </a>

                                                    <% if ("Asignado".equalsIgnoreCase(pedidoItem.getEstadoPedido())) { %>

                                                        <a href="<%=request.getContextPath()%>/SrvPedidoCambiarEstado?idPedido=<%=pedidoItem.getIdPedido()%>&accion=aceptar"
                                                           class="btn btn-outline-success btn-icon"
                                                           title="Aceptar pedido">
                                                            <i class="bi bi-check-circle"></i>
                                                        </a>

                                                    <% } else if ("En camino".equalsIgnoreCase(pedidoItem.getEstadoPedido())) { %>

                                                        <button type="button"
                                                           class="btn btn-outline-warning btn-icon"
                                                           title="Marcar como entregado"
                                                           data-bs-toggle="modal"
                                                           data-bs-target="#modalEntregar<%=pedidoItem.getIdPedido()%>">
                                                            <i class="bi bi-check2-square"></i>
                                                        </button>

                                                    <% } %>

                                                    <% if (!esRepartidorVista
                                                            && !"Entregado".equalsIgnoreCase(pedidoItem.getEstadoPedido())
                                                            && !"Cancelado".equalsIgnoreCase(pedidoItem.getEstadoPedido())) { %>

                                                        <a href="<%=request.getContextPath()%>/SrvPedidoCambiarEstado?idPedido=<%=pedidoItem.getIdPedido()%>&accion=cancelar"
                                                           class="btn btn-outline-danger btn-icon"
                                                           title="Cancelar pedido"
                                                           onclick="return confirm('¿Está seguro de cancelar este pedido?');">
                                                            <i class="bi bi-x-circle"></i>
                                                        </a>

                                                    <% } %>

                                                </div>

                                                <% if ("En camino".equalsIgnoreCase(pedidoItem.getEstadoPedido())) { %>
                                                    <div class="modal fade" id="modalEntregar<%=pedidoItem.getIdPedido()%>" tabindex="-1">
                                                        <div class="modal-dialog modal-dialog-centered">
                                                            <div class="modal-content">
                                                                <form action="<%=request.getContextPath()%>/SrvPedidoCambiarEstado" method="POST">
                                                                    <input type="hidden" name="idPedido" value="<%=pedidoItem.getIdPedido()%>">
                                                                    <input type="hidden" name="accion" value="entregar">

                                                                    <div class="modal-header">
                                                                        <h5 class="modal-title">
                                                                            <i class="bi bi-check2-square"></i> Confirmar entrega
                                                                        </h5>
                                                                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                                    </div>

                                                                    <div class="modal-body">
                                                                        <div class="mb-3">
                                                                            <label class="form-label">Código de confirmación</label>
                                                                            <input type="text" name="txtCodigoConfirmacion" class="form-control" maxlength="10" required>
                                                                            <small class="text-muted">El cliente debe mostrar este código al recibir el pedido.</small>
                                                                        </div>

                                                                        <div class="mb-3">
                                                                            <label class="form-label">Recibido por</label>
                                                                            <input type="text" name="txtRecibidoPor" class="form-control" maxlength="150" required>
                                                                        </div>

                                                                        <div class="mb-3">
                                                                            <label class="form-label">Observación</label>
                                                                            <input type="text" name="txtObservacionEntrega" class="form-control" maxlength="255" placeholder="Ej. Entregado en puerta principal">
                                                                        </div>

                                                                        <div class="mb-0">
                                                                            <label class="form-label">Evidencia</label>
                                                                            <input type="text" name="txtEvidenciaEntrega" class="form-control" maxlength="255" placeholder="Referencia de foto, firma o comprobante">
                                                                        </div>
                                                                    </div>

                                                                    <div class="modal-footer">
                                                                        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
                                                                        <button type="submit" class="btn btn-warning">
                                                                            <i class="bi bi-check2-circle"></i> Confirmar entrega
                                                                        </button>
                                                                    </div>
                                                                </form>
                                                            </div>
                                                        </div>
                                                    </div>
                                                <% } %>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="10">
                                            <div class="empty-state">
                                                <i class="bi bi-truck-front"></i>
                                                <h5>No se encontraron pedidos delivery</h5>
                                                <p class="mb-3">
                                                    No hay pedidos registrados o la búsqueda no obtuvo resultados.
                                                </p>
                                                    <% if (!esRepartidorVista) { %>
                                                        <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
                                                           class="btn btn-primary">
                                                            <i class="bi bi-receipt"></i> Ir a ventas
                                                        </a>
                                                    <% } %>
                                            </div>
                                        </td>
                                    </tr>

                                <% } %>

                            </tbody>

                        </table>

                    </div>

                    <% if (totalPaginas > 1) { %>
                        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mt-3">
                            <span class="text-muted small">Pagina <%=paginaActual%> de <%=totalPaginas%></span>
                            <div class="btn-group">
                                <a class="btn btn-outline-secondary <%=paginaActual <= 1 ? "disabled" : ""%>"
                                   href="<%=request.getContextPath()%>/SrvPedidoConsultar?txtBuscar=<%=buscarUrl%>&pagina=<%=paginaActual - 1%>">
                                    <i class="bi bi-chevron-left"></i>
                                </a>
                                <a class="btn btn-outline-secondary <%=paginaActual >= totalPaginas ? "disabled" : ""%>"
                                   href="<%=request.getContextPath()%>/SrvPedidoConsultar?txtBuscar=<%=buscarUrl%>&pagina=<%=paginaActual + 1%>">
                                    <i class="bi bi-chevron-right"></i>
                                </a>
                            </div>
                        </div>
                    <% } %>

                </div>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>
