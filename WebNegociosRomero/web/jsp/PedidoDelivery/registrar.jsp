<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DTO.VentaDTO"%>
<%@page import="DTO.ClienteDTO"%>

<%
    request.setAttribute("tituloPagina", "Pedidos Delivery");
    request.setAttribute("subtituloPagina", "Registro de nuevo pedido");
    request.setAttribute("menuActivo", "delivery");

    VentaDTO ventaVista = (VentaDTO) request.getAttribute("venta");
    ClienteDTO clienteVista = (ClienteDTO) request.getAttribute("cliente");

    Object idVentaObj = request.getAttribute("idVenta");
    String idVentaVista = "";

    if (idVentaObj != null) {
        idVentaVista = idVentaObj.toString();
    } else if (request.getParameter("idVenta") != null) {
        idVentaVista = request.getParameter("idVenta");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Registrar Pedido Delivery - Negocios Romero</title>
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
                            <h3>Registrar Pedido Delivery</h3>
                            <p>Complete la dirección de entrega. El repartidor será asignado automáticamente.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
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

                <div class="row justify-content-center">

                    <div class="col-xl-10">

                        <div class="data-card">

                            <div class="data-card-header">
                                <div>
                                    <h5>Datos del pedido</h5>
                                    <span>Información de la venta seleccionada y datos de entrega.</span>
                                </div>
                            </div>

                            <div class="p-4">

                                <% if (ventaVista != null) { %>

                                    <div class="venta-delivery-resumen mb-4">

                                        <div>
                                            <span>Venta seleccionada</span>
                                            <strong>
                                                #<%=ventaVista.getIdVenta()%> ·
                                                <%=ventaVista.getSerieComprobante()%> - <%=ventaVista.getNumComprobante()%>
                                            </strong>
                                        </div>

                                        <div>
                                            <span>Cliente</span>
                                            <strong>
                                                <%=clienteVista != null ? clienteVista.getNombre() : "Cliente ID " + ventaVista.getIdCliente()%>
                                            </strong>
                                        </div>

                                        <div>
                                            <span>Total</span>
                                            <strong class="total-delivery">
                                                S/. <%=String.format("%.2f", ventaVista.getTotal())%>
                                            </strong>
                                        </div>

                                    </div>

                                <% } %>

                                <div class="auto-repartidor-simple mb-4">
                                    <i class="bi bi-truck"></i>
                                    <span>El repartidor será asignado automáticamente según disponibilidad.</span>
                                </div>

                                <form action="<%=request.getContextPath()%>/SrvPedidoRegistrar"
                                      method="POST"
                                      autocomplete="off">

                                    <input type="hidden"
                                           name="txtIdVenta"
                                           value="<%=idVentaVista%>">

                                    <div class="row g-3">

                                        <div class="col-md-12">
                                            <label class="form-label">
                                                Dirección de entrega <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-geo-alt"></i>
                                                <input type="text"
                                                       name="txtDireccion"
                                                       class="form-control"
                                                       placeholder="Ingrese la dirección de entrega"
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
                                                       placeholder="Ej. Frente al parque, casa azul, segundo piso...">
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">
                                                Costo delivery <span class="text-danger">*</span>
                                            </label>

                                            <div class="input-group">
                                                <span class="input-group-text">S/.</span>
                                                <input type="number"
                                                       name="txtCostoEnvio"
                                                       class="form-control"
                                                       step="0.01"
                                                       min="0"
                                                       value="5.00"
                                                       required>
                                            </div>

                                            <small class="text-muted">
                                                Tarifa sugerida: S/. 5.00. Puede modificarse según distancia o zona de entrega.
                                            </small>
                                        </div>

                                        <div class="col-md-8 d-flex align-items-end">
                                            <div class="mini-note w-100">
                                                <i class="bi bi-info-circle"></i>
                                                Al guardar, el sistema buscará automáticamente al repartidor activo con menor carga de pedidos.
                                            </div>
                                        </div>

                                    </div>

                                    <div class="form-actions mt-4">

                                        <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
                                           class="btn btn-outline-secondary">
                                            <i class="bi bi-x-circle"></i> Cancelar
                                        </a>

                                        <button type="submit"
                                                class="btn btn-primary px-4">
                                            <i class="bi bi-save"></i> Registrar Delivery
                                        </button>

                                    </div>

                                </form>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>