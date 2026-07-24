<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DTO.PedidoDeliveryDTO"%>

<%
    request.setAttribute("tituloPagina", "Pedidos Delivery");
    request.setAttribute("subtituloPagina", "Actualización de pedido");
    request.setAttribute("menuActivo", "delivery");

    PedidoDeliveryDTO pedidoEditar = (PedidoDeliveryDTO) request.getAttribute("pedido");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Editar Pedido Delivery - Negocios Romero</title>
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
                            <i class="bi bi-pencil-square"></i>
                        </div>

                        <div>
                            <h3>Editar Pedido Delivery</h3>
                            <p>Actualice la información del pedido seleccionado.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvPedidoConsultar"
                       class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%= request.getAttribute("error") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if (pedidoEditar == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-exclamation-circle"></i>
                            <h5>No se encontró el pedido</h5>
                            <p class="mb-3">
                                No fue posible cargar la información del pedido seleccionado.
                            </p>

                            <a href="<%=request.getContextPath()%>/SrvPedidoConsultar"
                               class="btn btn-primary">
                                <i class="bi bi-arrow-left"></i> Volver al listado
                            </a>
                        </div>
                    </div>

                <% } else { %>

                    <div class="row justify-content-center">

                        <div class="col-xl-10">

                            <div class="form-panel">

                                <div class="form-panel-header">
                                    <h5>Datos del pedido</h5>
                                    <p>
                                        Pedido seleccionado:
                                        <strong>#<%=pedidoEditar.getIdPedido()%></strong>
                                    </p>
                                </div>

                                <div class="form-panel-body">

                                    <form action="<%=request.getContextPath()%>/SrvPedidoEditar"
                                          method="POST"
                                          class="row g-3"
                                          autocomplete="off">

                                        <input type="hidden" name="txtId" value="<%=pedidoEditar.getIdPedido()%>">

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                ID Venta <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-receipt"></i>
                                                <input type="number"
                                                       name="txtIdVenta"
                                                       class="form-control"
                                                       value="<%=pedidoEditar.getIdVenta()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                ID Repartidor
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-person-badge"></i>
                                                <input type="number"
                                                       name="txtIdRepartidor"
                                                       class="form-control"
                                                       value="<%=pedidoEditar.getIdRepartidor()%>">
                                            </div>
                                        </div>

                                        <div class="col-md-12">
                                            <label class="form-label">
                                                Dirección <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-geo-alt"></i>
                                                <input type="text"
                                                       name="txtDireccion"
                                                       class="form-control"
                                                       value="<%=pedidoEditar.getDireccionEntrega() != null ? pedidoEditar.getDireccionEntrega() : ""%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-12">
                                            <label class="form-label">
                                                Referencia
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-pin-map"></i>
                                                <input type="text"
                                                       name="txtReferencia"
                                                       class="form-control"
                                                       value="<%=pedidoEditar.getReferencia() != null ? pedidoEditar.getReferencia() : ""%>">
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Fecha <span class="text-danger">*</span>
                                            </label>

                                            <input type="text"
                                                   name="txtFecha"
                                                   class="form-control"
                                                   value="<%=pedidoEditar.getFechaPedido()%>"
                                                   required>

                                            <small class="text-muted">
                                                Mantén el formato que aparece en la fecha.
                                            </small>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Costo Delivery <span class="text-danger">*</span>
                                            </label>

                                            <div class="input-group">
                                                <span class="input-group-text">S/.</span>
                                                <input type="number"
                                                       step="0.01"
                                                       min="0"
                                                       name="txtCosto"
                                                       class="form-control"
                                                       value="<%=pedidoEditar.getCostoEnvio()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Estado <span class="text-danger">*</span>
                                            </label>

                                            <select name="cboEstado" class="form-select" required>
                                                <option value="PENDIENTE" <%= "PENDIENTE".equalsIgnoreCase(pedidoEditar.getEstadoPedido()) ? "selected" : "" %>>PENDIENTE</option>
                                                <option value="EN CAMINO" <%= "EN CAMINO".equalsIgnoreCase(pedidoEditar.getEstadoPedido()) ? "selected" : "" %>>EN CAMINO</option>
                                                <option value="ENTREGADO" <%= "ENTREGADO".equalsIgnoreCase(pedidoEditar.getEstadoPedido()) ? "selected" : "" %>>ENTREGADO</option>
                                                <option value="CANCELADO" <%= "CANCELADO".equalsIgnoreCase(pedidoEditar.getEstadoPedido()) ? "selected" : "" %>>CANCELADO</option>
                                            </select>
                                        </div>

                                        <div class="col-12">
                                            <div class="mini-note mt-2">
                                                <i class="bi bi-info-circle"></i>
                                                Revise los datos antes de actualizar el pedido.
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="form-actions">

                                                <a href="<%=request.getContextPath()%>/SrvPedidoConsultar"
                                                   class="btn btn-outline-secondary">
                                                    <i class="bi bi-x-circle"></i> Cancelar
                                                </a>

                                                <button type="submit" class="btn btn-primary px-4">
                                                    <i class="bi bi-arrow-repeat"></i> Actualizar Pedido
                                                </button>

                                            </div>
                                        </div>

                                    </form>

                                </div>

                            </div>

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