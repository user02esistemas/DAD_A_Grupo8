<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DTO.VentaDTO"%>
<%@page import="DTO.ClienteDTO"%>
<%@page import="DTO.PedidoDeliveryDTO"%>
<%@page import="DTO.RepartidorDTO"%>
<%@page import="DTO.HistorialPedidoDeliveryDTO"%>
<%@page import="java.util.List"%>

<%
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
    boolean esClienteVista = idRolVista == 4;
    String rutaVolverVista = esClienteVista ? "SrvClienteMisPedidos" : (esRepartidorVista ? "SrvPedidoConsultar" : "SrvVentaConsultar");
    String textoVolverVista = esClienteVista ? "Volver a mis pedidos" : (esRepartidorVista ? "Volver a pedidos" : "Volver a ventas");

    request.setAttribute("tituloPagina", "Seguimiento Delivery");
    request.setAttribute("subtituloPagina", "Detalle del reparto asociado a la venta");
    request.setAttribute("menuActivo", esClienteVista ? "cliente-pedidos" : "delivery");

    VentaDTO ventaVista = (VentaDTO) request.getAttribute("venta");
    ClienteDTO clienteVista = (ClienteDTO) request.getAttribute("cliente");
    PedidoDeliveryDTO pedidoVista = (PedidoDeliveryDTO) request.getAttribute("pedido");
    RepartidorDTO repartidorVista = (RepartidorDTO) request.getAttribute("repartidor");
    List<HistorialPedidoDeliveryDTO> historialVista = (List<HistorialPedidoDeliveryDTO>) request.getAttribute("historial");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Seguimiento Delivery - Negocios Romero</title>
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
                            <h3>Seguimiento Delivery</h3>
                            <p>Consulte dirección, repartidor, costo y estado del pedido.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">

                        <% if (ventaVista != null && !esRepartidorVista) { %>
                            <a href="<%=request.getContextPath()%>/SrvVentaDetalle?idVenta=<%=ventaVista.getIdVenta()%>"
                               class="btn btn-outline-primary">
                                <i class="bi bi-receipt"></i> <%=esClienteVista ? "Ver compra" : "Ver venta"%>
                            </a>
                        <% } %>

                        <a href="<%=request.getContextPath()%>/<%=rutaVolverVista%>"
                           class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-left"></i> Volver
                        </a>

                    </div>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%=request.getAttribute("error")%>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if (ventaVista == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-truck-front"></i>
                            <h5>No se encontró información</h5>
                            <p>No fue posible cargar la venta seleccionada.</p>

                            <a href="<%=request.getContextPath()%>/<%=rutaVolverVista%>"
                               class="btn btn-primary">
                                <i class="bi bi-arrow-left"></i> <%=textoVolverVista%>
                            </a>
                        </div>
                    </div>

                <% } else if (pedidoVista == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-truck-front"></i>
                            <h5>Esta venta no tiene pedido delivery registrado</h5>
                            <p>
                                La venta seleccionada no cuenta con información de reparto asociada.
                            </p>

                            <a href="<%=request.getContextPath()%>/<%=rutaVolverVista%>"
                               class="btn btn-primary">
                                <i class="bi bi-arrow-left"></i> <%=textoVolverVista%>
                            </a>
                        </div>
                    </div>

                <% } else { %>

                    <div class="data-card mb-4">

                        <div class="data-card-header">
                            <div>
                                <h5>Venta asociada</h5>
                                <span>Datos generales de la venta delivery.</span>
                            </div>
                        </div>

                        <div class="p-4">

                            <div class="row g-3">

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">VENTA</small>
                                        <div class="fw-bold fs-5">
                                            #<%=ventaVista.getIdVenta()%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">COMPROBANTE</small>
                                        <div class="fw-bold fs-5">
                                            <%=ventaVista.getSerieComprobante()%> - <%=ventaVista.getNumComprobante()%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">CLIENTE</small>
                                        <div class="fw-bold fs-5">
                                            <%=clienteVista != null ? clienteVista.getNombre() : "Cliente ID " + ventaVista.getIdCliente()%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">TOTAL VENTA</small>
                                        <div class="fw-bold fs-5 text-success">
                                            S/. <%=String.format("%.2f", ventaVista.getTotal())%>
                                        </div>
                                    </div>
                                </div>

                            </div>

                        </div>

                    </div>

                    <div class="data-card">

                        <div class="data-card-header">
                            <div>
                                <h5>Datos del delivery</h5>
                                <span>Información de entrega y repartidor asignado.</span>
                            </div>
                        </div>

                        <div class="p-4">

                            <div class="row g-4">

                                <div class="col-md-4">
                                    <small class="text-muted fw-bold">ID PEDIDO</small>
                                    <div class="fw-bold fs-5">
                                        #<%=pedidoVista.getIdPedido()%>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <small class="text-muted fw-bold">FECHA PEDIDO</small>
                                    <div class="fw-bold">
                                        <%=pedidoVista.getFechaPedido()%>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <small class="text-muted fw-bold">ESTADO</small>
                                    <div>
                                        <% if ("Asignado".equalsIgnoreCase(pedidoVista.getEstadoPedido())) { %>
                                            <span class="status-pill status-info">
                                                <i class="bi bi-person-check"></i> ASIGNADO
                                            </span>
                                        <% } else if ("En camino".equalsIgnoreCase(pedidoVista.getEstadoPedido())) { %>
                                            <span class="status-pill status-info">
                                                <i class="bi bi-truck"></i> EN CAMINO
                                            </span>
                                        <% } else if ("Entregado".equalsIgnoreCase(pedidoVista.getEstadoPedido())) { %>
                                            <span class="status-pill status-active">
                                                <i class="bi bi-check-circle"></i> ENTREGADO
                                            </span>
                                        <% } else if ("Cancelado".equalsIgnoreCase(pedidoVista.getEstadoPedido())) { %>
                                            <span class="status-pill status-inactive">
                                                <i class="bi bi-x-circle"></i> CANCELADO
                                            </span>
                                        <% } else { %>
                                            <span class="status-pill status-warning">
                                                <i class="bi bi-clock"></i>
                                                <%=pedidoVista.getEstadoPedido()%>
                                            </span>
                                        <% } %>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <small class="text-muted fw-bold">REPARTIDOR ASIGNADO</small>
                                    <div class="fw-bold fs-5">
                                        <%=repartidorVista != null ? repartidorVista.getNombre() : "Sin asignar"%>
                                    </div>

                                    <% if (repartidorVista != null) { %>
                                        <small class="text-muted">
                                            <%=repartidorVista.getTelefono()%> ·
                                            <%=repartidorVista.getVehiculo()%> ·
                                            <%=repartidorVista.getPlaca()%>
                                        </small>
                                    <% } %>
                                </div>

                                <div class="col-md-6">
                                    <small class="text-muted fw-bold">COSTO DELIVERY</small>
                                    <div class="fw-bold fs-5 text-success">
                                        S/. <%=String.format("%.2f", pedidoVista.getCostoEnvio())%>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <small class="text-muted fw-bold">FECHA PROGRAMADA</small>
                                    <div class="fw-bold">
                                        <%=pedidoVista.getFechaEntregaProgramada() != null ? pedidoVista.getFechaEntregaProgramada() : "Sin fecha"%>
                                    </div>
                                    <% if (pedidoVista.getFranjaHoraria() != null) { %>
                                        <small class="text-muted"><%=pedidoVista.getFranjaHoraria()%></small>
                                    <% } %>
                                </div>

                                <div class="col-md-4">
                                    <small class="text-muted fw-bold">DISTANCIA</small>
                                    <div class="fw-bold">
                                        <%=pedidoVista.getDistanciaKm() != null ? String.format("%.2f km", pedidoVista.getDistanciaKm()) : "No calculada"%>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <small class="text-muted fw-bold">CÓDIGO DE CONFIRMACIÓN</small>
                                    <div class="fw-bold">
                                        <% if (!"Entregado".equalsIgnoreCase(pedidoVista.getEstadoPedido()) && pedidoVista.getCodigoConfirmacion() != null) { %>
                                            <span class="status-pill status-warning">
                                                <i class="bi bi-key"></i> <%=pedidoVista.getCodigoConfirmacion()%>
                                            </span>
                                        <% } else { %>
                                            <span class="text-muted">Entrega cerrada</span>
                                        <% } %>
                                    </div>
                                </div>

                                <div class="col-md-12">
                                    <small class="text-muted fw-bold">DIRECCIÓN DE ENTREGA</small>
                                    <div class="fw-bold fs-5">
                                        <%=pedidoVista.getDireccionEntrega()%>
                                    </div>
                                </div>

                                <div class="col-md-12">
                                    <small class="text-muted fw-bold">REFERENCIA</small>
                                    <div>
                                        <%=pedidoVista.getReferencia() != null && !pedidoVista.getReferencia().trim().isEmpty()
                                                ? pedidoVista.getReferencia()
                                                : "Sin referencia"%>
                                    </div>
                                </div>

                                <% if (pedidoVista.getFechaEntregado() != null || pedidoVista.getRecibidoPor() != null) { %>
                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">FECHA ENTREGADO</small>
                                        <div class="fw-bold"><%=pedidoVista.getFechaEntregado() != null ? pedidoVista.getFechaEntregado() : "Pendiente"%></div>
                                    </div>

                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">RECIBIDO POR</small>
                                        <div class="fw-bold"><%=pedidoVista.getRecibidoPor() != null ? pedidoVista.getRecibidoPor() : "Sin registrar"%></div>
                                    </div>

                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">EVIDENCIA</small>
                                        <div><%=pedidoVista.getEvidenciaEntrega() != null && !pedidoVista.getEvidenciaEntrega().trim().isEmpty() ? pedidoVista.getEvidenciaEntrega() : "Sin evidencia"%></div>
                                    </div>

                                    <div class="col-md-12">
                                        <small class="text-muted fw-bold">OBSERVACIÓN DE ENTREGA</small>
                                        <div><%=pedidoVista.getObservacionEntrega() != null && !pedidoVista.getObservacionEntrega().trim().isEmpty() ? pedidoVista.getObservacionEntrega() : "Sin observación"%></div>
                                    </div>
                                <% } %>

                            </div>

                        </div>

                    </div>

                    <div class="data-card mt-4">
                        <div class="data-card-header">
                            <div>
                                <h5>Historial del pedido</h5>
                                <span>Registro de cambios de estado y responsables.</span>
                            </div>
                        </div>

                        <div class="table-responsive">
                            <table class="table table-professional align-middle">
                                <thead>
                                    <tr>
                                        <th>Fecha</th>
                                        <th>Estado anterior</th>
                                        <th>Estado nuevo</th>
                                        <th>Usuario</th>
                                        <th>Observación</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if (historialVista != null && !historialVista.isEmpty()) {
                                        for (HistorialPedidoDeliveryDTO item : historialVista) { %>
                                            <tr>
                                                <td><%=item.getFechaCambio()%></td>
                                                <td><%=item.getEstadoAnterior() != null ? item.getEstadoAnterior() : "Inicio"%></td>
                                                <td><%=item.getEstadoNuevo()%></td>
                                                <td>Usuario #<%=item.getIdUsuario()%></td>
                                                <td><%=item.getObservacion() != null && !item.getObservacion().trim().isEmpty() ? item.getObservacion() : "Sin observación"%></td>
                                            </tr>
                                    <%  }
                                    } else { %>
                                        <tr>
                                            <td colspan="5">
                                                <div class="empty-state py-4">
                                                    <i class="bi bi-clock-history"></i>
                                                    <h5>Sin historial registrado</h5>
                                                    <p>Los cambios de estado aparecerán aquí.</p>
                                                </div>
                                            </td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    </div>

                <% } %>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>
