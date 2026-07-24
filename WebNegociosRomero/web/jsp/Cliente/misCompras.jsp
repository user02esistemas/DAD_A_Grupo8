<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="DTO.ClienteDTO"%>
<%@page import="DTO.PagoDTO"%>
<%@page import="DTO.PedidoDeliveryDTO"%>
<%@page import="DTO.VentaDTO"%>

<%
    request.setAttribute("tituloPagina", "Mis Compras");
    request.setAttribute("subtituloPagina", "Historial de compras realizadas");
    request.setAttribute("menuActivo", "cliente-compras");

    ClienteDTO cliente = (ClienteDTO) request.getAttribute("cliente");
    List<VentaDTO> listaVentas = (List<VentaDTO>) request.getAttribute("listaVentas");
    Map<Integer, PagoDTO> pagosPorVenta = (Map<Integer, PagoDTO>) request.getAttribute("pagosPorVenta");
    Map<Integer, PedidoDeliveryDTO> pedidosPorVenta = (Map<Integer, PedidoDeliveryDTO>) request.getAttribute("pedidosPorVenta");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Mis Compras - Negocios Romero</title>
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
                            <i class="bi bi-bag-check"></i>
                        </div>
                        <div>
                            <h3>Mis Compras</h3>
                            <p>Consulta tus comprobantes, importes y detalle de productos comprados.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%=request.getContextPath()%>/SrvClientePerfil" class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-left"></i> Volver al perfil
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvClienteMisPedidos" class="btn btn-outline-primary">
                            <i class="bi bi-truck-front"></i> Ver mis pedidos
                        </a>
                    </div>
                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle"></i>
                        <%=request.getAttribute("error")%>
                    </div>
                <% } %>

                <div class="data-card">
                    <div class="data-card-header">
                        <div>
                            <h5>Historial</h5>
                            <span><%=listaVentas != null ? listaVentas.size() : 0%> compra(s) encontrada(s)</span>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-professional align-middle">
                            <thead>
                                <tr>
                                    <th>Comprobante</th>
                                    <th>Fecha</th>
                                    <th>Tipo</th>
                                    <th>Estado</th>
                                    <th>Pago</th>
                                    <th class="text-end">Total</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (listaVentas != null && !listaVentas.isEmpty()) { %>
                                    <% for (VentaDTO venta : listaVentas) { %>
                                        <%
                                            String estadoVenta = venta.getEstadoVenta();

                                            if (estadoVenta == null || estadoVenta.trim().isEmpty()) {
                                                estadoVenta = "Registrada";
                                            }

                                            PagoDTO pago = pagosPorVenta != null ? pagosPorVenta.get(venta.getIdVenta()) : null;
                                            PedidoDeliveryDTO pedido = pedidosPorVenta != null ? pedidosPorVenta.get(venta.getIdVenta()) : null;
                                            String estadoPago = pago != null && pago.getEstado() != null ? pago.getEstado() : "No registrado";
                                            String etiquetaPago = "Procesado".equalsIgnoreCase(estadoPago) ? "Pagado" : estadoPago;
                                            String estadoMostrado = pedido != null && pedido.getEstadoPedido() != null
                                                    ? pedido.getEstadoPedido()
                                                    : estadoVenta;
                                            boolean estadoCerrado = "Entregado".equalsIgnoreCase(estadoMostrado)
                                                    || "Lista".equalsIgnoreCase(estadoMostrado);
                                            boolean estadoAnulado = "Anulada".equalsIgnoreCase(estadoMostrado)
                                                    || "Cancelado".equalsIgnoreCase(estadoMostrado);
                                        %>
                                        <tr>
                                            <td class="fw-bold">
                                                <%=venta.getSerieComprobante()%> - <%=venta.getNumComprobante()%>
                                            </td>
                                            <td><%=venta.getFecha()%></td>
                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-shop"></i> <%=venta.getTipoVenta()%>
                                                </span>
                                            </td>
                                            <td>
                                                <span class="status-pill <%= estadoAnulado ? "status-inactive" : (estadoCerrado ? "status-active" : "status-info") %>">
                                                    <%=estadoMostrado%>
                                                </span>
                                                <% if (pedido != null && pedido.getFechaEntregaProgramada() != null) { %>
                                                    <br><small class="text-muted"><%=pedido.getFechaEntregaProgramada()%> <%=pedido.getFranjaHoraria() != null ? pedido.getFranjaHoraria() : ""%></small>
                                                <% } %>
                                            </td>
                                            <td>
                                                <span class="status-pill <%= "Fallido".equalsIgnoreCase(estadoPago) ? "status-inactive" : "status-active" %>">
                                                    <%=etiquetaPago%>
                                                </span>
                                            </td>
                                            <td class="text-end fw-bold">S/. <%=String.format("%.2f", venta.getTotal())%></td>
                                            <td class="text-end">
                                                <a href="<%=request.getContextPath()%>/SrvVentaDetalle?idVenta=<%=venta.getIdVenta()%>"
                                                   class="btn btn-outline-primary btn-icon"
                                                   title="Ver detalle">
                                                    <i class="bi bi-eye"></i>
                                                </a>
                                                <a href="<%=request.getContextPath()%>/SrvVentaVoucher?idVenta=<%=venta.getIdVenta()%>"
                                                   class="btn btn-outline-dark btn-icon"
                                                   title="Ver voucher">
                                                    <i class="bi bi-printer"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    <% } %>
                                <% } else { %>
                                    <tr>
                                        <td colspan="7">
                                            <div class="empty-state">
                                                <i class="bi bi-bag"></i>
                                                <h5>Aun no tienes compras registradas</h5>
                                                <p>Cuando compres en la bodega, tus comprobantes apareceran aqui.</p>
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
