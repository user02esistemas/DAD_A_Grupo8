<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="DTO.ClienteDTO"%>
<%@page import="DTO.PedidoDeliveryDTO"%>
<%@page import="DTO.RepartidorDTO"%>

<%
    request.setAttribute("tituloPagina", "Mis Pedidos");
    request.setAttribute("subtituloPagina", "Seguimiento de pedidos delivery");
    request.setAttribute("menuActivo", "cliente-pedidos");

    ClienteDTO cliente = (ClienteDTO) request.getAttribute("cliente");
    List<PedidoDeliveryDTO> listaPedidos = (List<PedidoDeliveryDTO>) request.getAttribute("listaPedidos");
    List<RepartidorDTO> listaRepartidores = (List<RepartidorDTO>) request.getAttribute("listaRepartidores");

    Map<Integer, String> mapaRepartidores = new HashMap<>();

    if (listaRepartidores != null) {
        for (RepartidorDTO repartidor : listaRepartidores) {
            mapaRepartidores.put(repartidor.getIdRepartidor(), repartidor.getNombre());
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Mis Pedidos - Negocios Romero</title>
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
                            <h3>Mis Pedidos Delivery</h3>
                            <p>Revisa el estado de entrega, dirección, costo, repartidor asignado y código de recepción.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%=request.getContextPath()%>/SrvClientePerfil" class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-left"></i> Volver al perfil
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvClienteMisCompras" class="btn btn-outline-primary">
                            <i class="bi bi-bag-check"></i> Ver mis compras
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
                            <h5>Seguimiento</h5>
                            <span><%=listaPedidos != null ? listaPedidos.size() : 0%> pedido(s) encontrado(s)</span>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-professional align-middle">
                            <thead>
                                <tr>
                                    <th>Pedido</th>
                                    <th>Venta</th>
                                    <th>Repartidor</th>
                                    <th>Direccion</th>
                                    <th>Programación</th>
                                    <th>Distancia</th>
                                    <th>Código</th>
                                    <th class="text-end">Costo</th>
                                    <th>Estado</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (listaPedidos != null && !listaPedidos.isEmpty()) { %>
                                    <% for (PedidoDeliveryDTO pedido : listaPedidos) { %>
                                        <%
                                            String nombreRepartidor = "Sin asignar";

                                            if (pedido.getIdRepartidor() != null && mapaRepartidores.get(pedido.getIdRepartidor()) != null) {
                                                nombreRepartidor = mapaRepartidores.get(pedido.getIdRepartidor());
                                            }
                                        %>
                                        <tr>
                                            <td class="fw-bold">#<%=pedido.getIdPedido()%></td>
                                            <td>Venta #<%=pedido.getIdVenta()%></td>
                                            <td><%=nombreRepartidor%></td>
                                            <td>
                                                <%=pedido.getDireccionEntrega()%>
                                                <% if (pedido.getReferencia() != null && !pedido.getReferencia().trim().isEmpty()) { %>
                                                    <br><small class="text-muted"><%=pedido.getReferencia()%></small>
                                                <% } %>
                                            </td>
                                            <td>
                                                <strong><%=pedido.getFechaEntregaProgramada() != null ? pedido.getFechaEntregaProgramada() : "Sin fecha"%></strong>
                                                <% if (pedido.getFranjaHoraria() != null && !pedido.getFranjaHoraria().trim().isEmpty()) { %>
                                                    <br><small class="text-muted"><%=pedido.getFranjaHoraria()%></small>
                                                <% } %>
                                                <% if (pedido.getFechaEntregaEstimada() != null) { %>
                                                    <br><small class="text-muted">Aprox: <%=pedido.getFechaEntregaEstimada()%></small>
                                                <% } %>
                                            </td>
                                            <td><%=pedido.getDistanciaKm() != null ? String.format("%.2f km", pedido.getDistanciaKm()) : "No calculada"%></td>
                                            <td>
                                                <% if (!"Entregado".equalsIgnoreCase(pedido.getEstadoPedido()) && pedido.getCodigoConfirmacion() != null) { %>
                                                    <span class="status-pill status-warning">
                                                        <i class="bi bi-key"></i> <%=pedido.getCodigoConfirmacion()%>
                                                    </span>
                                                <% } else { %>
                                                    <span class="text-muted">Cerrado</span>
                                                <% } %>
                                            </td>
                                            <td class="text-end fw-bold">S/. <%=String.format("%.2f", pedido.getCostoEnvio())%></td>
                                            <td>
                                                <span class="status-pill status-info">
                                                    <%=pedido.getEstadoPedido()%>
                                                </span>
                                            </td>
                                            <td class="text-end">
                                                <a href="<%=request.getContextPath()%>/SrvPedidoVerPorVenta?idVenta=<%=pedido.getIdVenta()%>&origen=cliente"
                                                   class="btn btn-outline-primary btn-icon"
                                                   title="Ver seguimiento">
                                                    <i class="bi bi-eye"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    <% } %>
                                <% } else { %>
                                    <tr>
                                        <td colspan="10">
                                            <div class="empty-state">
                                                <i class="bi bi-truck"></i>
                                                <h5>No tienes pedidos delivery</h5>
                                                <p>Cuando una compra sea enviada por delivery, podras seguirla aqui.</p>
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
