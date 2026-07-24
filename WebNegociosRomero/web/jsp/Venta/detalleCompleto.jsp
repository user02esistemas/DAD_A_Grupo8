<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>

<%@page import="DTO.VentaDTO"%>
<%@page import="DTO.ClienteDTO"%>
<%@page import="DTO.UsuarioDTO"%>
<%@page import="DTO.DetalleVentaDTO"%>
<%@page import="DTO.ProductoDTO"%>
<%@page import="DTO.PagoDTO"%>
<%@page import="DTO.MetodoPagoDTO"%>
<%@page import="DTO.PedidoDeliveryDTO"%>
<%@page import="DTO.RepartidorDTO"%>
<%@page import="DTO.HistorialPedidoDeliveryDTO"%>

<%
    request.setAttribute("tituloPagina", "Detalle de Venta");
    request.setAttribute("subtituloPagina", "Información completa de la venta");
    request.setAttribute("menuActivo", "ventas");

    VentaDTO ventaVista = (VentaDTO) request.getAttribute("venta");
    ClienteDTO clienteVista = (ClienteDTO) request.getAttribute("cliente");
    UsuarioDTO usuarioVista = (UsuarioDTO) request.getAttribute("usuario");

    List<DetalleVentaDTO> listaDetallesVista = (List<DetalleVentaDTO>) request.getAttribute("listaDetalles");
    List<ProductoDTO> listaProductosVista = (List<ProductoDTO>) request.getAttribute("listaProductos");

    PagoDTO pagoVista = (PagoDTO) request.getAttribute("pago");
    MetodoPagoDTO metodoPagoVista = (MetodoPagoDTO) request.getAttribute("metodoPago");

    PedidoDeliveryDTO pedidoDeliveryVista = (PedidoDeliveryDTO) request.getAttribute("pedidoDelivery");
    RepartidorDTO repartidorVista = (RepartidorDTO) request.getAttribute("repartidor");
    List<HistorialPedidoDeliveryDTO> historialPedidoVista = (List<HistorialPedidoDeliveryDTO>) request.getAttribute("historialPedido");

    Map<Integer, String> mapaProductos = new HashMap<>();

    if (listaProductosVista != null) {
        for (ProductoDTO productoItem : listaProductosVista) {
            mapaProductos.put(productoItem.getIdProducto(), productoItem.getNombre());
        }
    }

    double costoDelivery = 0.00;

    if (pedidoDeliveryVista != null) {
        costoDelivery = pedidoDeliveryVista.getCostoEnvio();
    }

    String estadoVentaVista = "Registrada";
    String origenVentaVista = "Caja";

    if (ventaVista != null) {
        if (ventaVista.getEstadoVenta() != null && !ventaVista.getEstadoVenta().trim().isEmpty()) {
            estadoVentaVista = ventaVista.getEstadoVenta();
        }

        if (ventaVista.getOrigenVenta() != null && !ventaVista.getOrigenVenta().trim().isEmpty()) {
            origenVentaVista = ventaVista.getOrigenVenta();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Detalle de Venta - Negocios Romero</title>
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
                            <i class="bi bi-receipt-cutoff"></i>
                        </div>

                        <div>
                            <h3>Detalle de Venta</h3>
                            <p>Consulte comprobante, cliente, productos, pago y delivery asociado.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">

                        <% if (ventaVista != null) { %>
                            <a href="<%=request.getContextPath()%>/SrvVentaVoucher?idVenta=<%=ventaVista.getIdVenta()%>"
                               class="btn btn-outline-dark">
                                <i class="bi bi-printer"></i> Voucher
                            </a>
                        <% } %>

                        <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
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
                            <i class="bi bi-receipt"></i>
                            <h5>No se encontró la venta</h5>
                            <p>No fue posible cargar la información de la venta seleccionada.</p>

                            <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
                               class="btn btn-primary">
                                <i class="bi bi-arrow-left"></i> Volver a ventas
                            </a>
                        </div>
                    </div>

                <% } else { %>

                    <div class="data-card mb-4">

                        <div class="data-card-header">
                            <div>
                                <h5>Información general</h5>
                                <span>Datos principales de la venta registrada.</span>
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
                                        <small class="text-muted">
                                            <%=ventaVista.getTipoComprobante()%>
                                        </small>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">FECHA</small>
                                        <div class="fw-bold">
                                            <%=ventaVista.getFecha()%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">TIPO DE VENTA</small>
                                        <div>
                                            <% if ("DELIVERY".equalsIgnoreCase(ventaVista.getTipoVenta())) { %>
                                                <span class="status-pill status-active">
                                                    <i class="bi bi-truck"></i> DELIVERY
                                                </span>
                                            <% } else { %>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-shop"></i> <%=ventaVista.getTipoVenta()%>
                                                </span>
                                            <% } %>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">ESTADO VENTA</small>
                                        <div>
                                            <span class="status-pill <%= "Anulada".equalsIgnoreCase(estadoVentaVista) ? "status-inactive" : "status-active" %>">
                                                <i class="bi bi-check2-circle"></i> <%=estadoVentaVista%>
                                            </span>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">ORIGEN</small>
                                        <div class="fw-bold">
                                            <%=origenVentaVista%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">CLIENTE</small>
                                        <div class="fw-bold fs-5">
                                            <%=clienteVista != null ? clienteVista.getNombre() : "Cliente ID " + ventaVista.getIdCliente()%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">USUARIO / VENDEDOR</small>
                                        <div class="fw-bold fs-5">
                                            <%=usuarioVista != null ? usuarioVista.getUsername() : "Usuario ID " + ventaVista.getIdUsuario()%>
                                        </div>
                                    </div>
                                </div>

                            </div>

                        </div>

                    </div>

                    <div class="data-card mb-4">

                        <div class="data-card-header">
                            <div>
                                <h5>Productos vendidos</h5>
                                <span>
                                    <% if (listaDetallesVista != null) { %>
                                        <%=listaDetallesVista.size()%> producto(s) en esta venta
                                    <% } else { %>
                                        0 productos
                                    <% } %>
                                </span>
                            </div>
                        </div>

                        <div class="table-responsive">

                            <table class="table table-professional align-middle">

                                <thead>
                                    <tr>
                                        <th>Producto</th>
                                        <th class="text-center">Cantidad</th>
                                        <th class="text-end">Precio unitario</th>
                                        <th class="text-end">Subtotal</th>
                                    </tr>
                                </thead>

                                <tbody>

                                    <% if (listaDetallesVista != null && !listaDetallesVista.isEmpty()) { %>

                                        <% for (DetalleVentaDTO detalleItem : listaDetallesVista) { %>

                                            <%
                                                String nombreProducto = mapaProductos.get(detalleItem.getIdProducto());

                                                if (nombreProducto == null) {
                                                    nombreProducto = "Producto ID " + detalleItem.getIdProducto();
                                                }
                                            %>

                                            <tr>
                                                <td>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-box-seam"></i>
                                                        <%=nombreProducto%>
                                                    </span>
                                                </td>

                                                <td class="text-center fw-bold">
                                                    <%=detalleItem.getCantidad()%>
                                                </td>

                                                <td class="text-end">
                                                    S/. <%=String.format("%.2f", detalleItem.getPrecioUnitario())%>
                                                </td>

                                                <td class="text-end fw-bold text-success">
                                                    S/. <%=String.format("%.2f", detalleItem.getSubtotal())%>
                                                </td>
                                            </tr>

                                        <% } %>

                                    <% } else { %>

                                        <tr>
                                            <td colspan="4">
                                                <div class="empty-state py-4">
                                                    <i class="bi bi-cart"></i>
                                                    <h5>No hay productos en esta venta</h5>
                                                    <p>No se encontraron detalles registrados.</p>
                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                </tbody>

                            </table>

                        </div>

                    </div>

                    <div class="row g-4">

                        <div class="col-xl-6">

                            <div class="data-card h-100">

                                <div class="data-card-header">
                                    <div>
                                        <h5>Resumen de importes</h5>
                                        <span>Montos registrados en la venta.</span>
                                    </div>
                                </div>

                                <div class="p-4">

                                    <div class="d-flex justify-content-between border-bottom py-2">
                                        <span class="text-muted fw-bold">Subtotal productos</span>
                                        <strong>S/. <%=String.format("%.2f", ventaVista.getSubtotal())%></strong>
                                    </div>

                                    <div class="d-flex justify-content-between border-bottom py-2">
                                        <span class="text-muted fw-bold">IGV 18%</span>
                                        <strong>S/. <%=String.format("%.2f", ventaVista.getIgv())%></strong>
                                    </div>

                                    <% if (pedidoDeliveryVista != null) { %>
                                        <div class="d-flex justify-content-between border-bottom py-2">
                                            <span class="text-muted fw-bold">Costo delivery</span>
                                            <strong>S/. <%=String.format("%.2f", costoDelivery)%></strong>
                                        </div>
                                    <% } %>

                                    <div class="d-flex justify-content-between pt-3">
                                        <span class="fw-bold fs-5">Total pagado</span>
                                        <strong class="fs-4 text-success">
                                            S/. <%=String.format("%.2f", ventaVista.getTotal())%>
                                        </strong>
                                    </div>

                                </div>

                            </div>

                        </div>

                        <div class="col-xl-6">

                            <div class="data-card h-100">

                                <div class="data-card-header">
                                    <div>
                                        <h5>Pago</h5>
                                        <span>Información del pago asociado.</span>
                                    </div>
                                </div>

                                <div class="p-4">

                                    <% if (pagoVista != null) { %>

                                        <div class="row g-3">

                                            <div class="col-md-6">
                                                <small class="text-muted fw-bold">MÉTODO</small>
                                                <div class="fw-bold fs-5">
                                                    <%=metodoPagoVista != null ? metodoPagoVista.getNombre() : "Método ID " + pagoVista.getIdMetodoPago()%>
                                                </div>
                                            </div>

                                            <div class="col-md-6">
                                                <small class="text-muted fw-bold">ESTADO</small>
                                                <div>
                                                    <% if ("Procesado".equalsIgnoreCase(pagoVista.getEstado())) { %>
                                                        <span class="status-pill status-active">
                                                            <i class="bi bi-check-circle"></i> PAGADO
                                                        </span>
                                                    <% } else if ("Fallido".equalsIgnoreCase(pagoVista.getEstado())) { %>
                                                        <span class="status-pill status-inactive">
                                                            <i class="bi bi-x-circle"></i> FALLIDO
                                                        </span>
                                                    <% } else { %>
                                                        <span class="status-pill status-info">
                                                            <i class="bi bi-info-circle"></i>
                                                            <%=pagoVista.getEstado()%>
                                                        </span>
                                                    <% } %>
                                                </div>
                                            </div>

                                            <div class="col-md-6">
                                                <small class="text-muted fw-bold">MONTO</small>
                                                <div class="fw-bold fs-5 text-success">
                                                    S/. <%=String.format("%.2f", pagoVista.getMonto())%>
                                                </div>
                                            </div>

                                            <div class="col-md-6">
                                                <small class="text-muted fw-bold">FECHA PAGO</small>
                                                <div class="fw-bold">
                                                    <%=pagoVista.getFechaPago()%>
                                                </div>
                                            </div>

                                        </div>

                                    <% } else { %>

                                        <div class="empty-state py-4">
                                            <i class="bi bi-credit-card"></i>
                                            <h5>Sin pago registrado</h5>
                                            <p>No se encontró pago asociado a esta venta.</p>
                                        </div>

                                    <% } %>

                                </div>

                            </div>

                        </div>

                    </div>

                    <% if (pedidoDeliveryVista != null) { %>

                        <div class="data-card mt-4">

                            <div class="data-card-header">
                                <div>
                                    <h5>Seguimiento delivery</h5>
                                    <span>Datos de reparto asociados a esta venta.</span>
                                </div>
                            </div>

                            <div class="p-4">

                                <div class="row g-3">

                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">REPARTIDOR</small>
                                        <div class="fw-bold fs-5">
                                            <%=repartidorVista != null ? repartidorVista.getNombre() : "Sin asignar"%>
                                        </div>

                                        <% if (repartidorVista != null) { %>
                                            <small class="text-muted">
                                                <%=repartidorVista.getVehiculo()%> · <%=repartidorVista.getPlaca()%>
                                            </small>
                                        <% } %>
                                    </div>

                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">ESTADO DEL PEDIDO</small>
                                        <div>
                                            <% if ("Asignado".equalsIgnoreCase(pedidoDeliveryVista.getEstadoPedido())) { %>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-person-check"></i> ASIGNADO
                                                </span>
                                            <% } else if ("En camino".equalsIgnoreCase(pedidoDeliveryVista.getEstadoPedido())) { %>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-truck"></i> EN CAMINO
                                                </span>
                                            <% } else if ("Entregado".equalsIgnoreCase(pedidoDeliveryVista.getEstadoPedido())) { %>
                                                <span class="status-pill status-active">
                                                    <i class="bi bi-check-circle"></i> ENTREGADO
                                                </span>
                                            <% } else { %>
                                                <span class="status-pill status-warning">
                                                    <i class="bi bi-clock"></i>
                                                    <%=pedidoDeliveryVista.getEstadoPedido()%>
                                                </span>
                                            <% } %>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">FECHA PEDIDO</small>
                                        <div class="fw-bold">
                                            <%=pedidoDeliveryVista.getFechaPedido()%>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">FECHA PROGRAMADA</small>
                                        <div class="fw-bold">
                                            <%=pedidoDeliveryVista.getFechaEntregaProgramada() != null ? pedidoDeliveryVista.getFechaEntregaProgramada() : "Sin fecha"%>
                                        </div>
                                        <% if (pedidoDeliveryVista.getFranjaHoraria() != null) { %>
                                            <small class="text-muted"><%=pedidoDeliveryVista.getFranjaHoraria()%></small>
                                        <% } %>
                                    </div>

                                    <div class="col-md-8">
                                        <small class="text-muted fw-bold">DIRECCIÓN</small>
                                        <div class="fw-bold">
                                            <%=pedidoDeliveryVista.getDireccionEntrega()%>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">COSTO ENVÍO</small>
                                        <div class="fw-bold text-success fs-5">
                                            S/. <%=String.format("%.2f", pedidoDeliveryVista.getCostoEnvio())%>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">DISTANCIA</small>
                                        <div class="fw-bold">
                                            <%=pedidoDeliveryVista.getDistanciaKm() != null ? String.format("%.2f km", pedidoDeliveryVista.getDistanciaKm()) : "No calculada"%>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <small class="text-muted fw-bold">CÓDIGO CONFIRMACIÓN</small>
                                        <div class="fw-bold">
                                            <%=pedidoDeliveryVista.getCodigoConfirmacion() != null ? pedidoDeliveryVista.getCodigoConfirmacion() : "Sin código"%>
                                        </div>
                                    </div>

                                    <div class="col-md-12">
                                        <small class="text-muted fw-bold">REFERENCIA</small>
                                        <div>
                                            <%=pedidoDeliveryVista.getReferencia() != null && !pedidoDeliveryVista.getReferencia().trim().isEmpty()
                                                    ? pedidoDeliveryVista.getReferencia()
                                                    : "Sin referencia"%>
                                        </div>
                                    </div>

                                    <% if (pedidoDeliveryVista.getFechaEntregado() != null || pedidoDeliveryVista.getRecibidoPor() != null) { %>
                                        <div class="col-md-4">
                                            <small class="text-muted fw-bold">FECHA ENTREGADO</small>
                                            <div class="fw-bold"><%=pedidoDeliveryVista.getFechaEntregado() != null ? pedidoDeliveryVista.getFechaEntregado() : "Pendiente"%></div>
                                        </div>

                                        <div class="col-md-4">
                                            <small class="text-muted fw-bold">RECIBIDO POR</small>
                                            <div class="fw-bold"><%=pedidoDeliveryVista.getRecibidoPor() != null ? pedidoDeliveryVista.getRecibidoPor() : "Sin registrar"%></div>
                                        </div>

                                        <div class="col-md-4">
                                            <small class="text-muted fw-bold">EVIDENCIA</small>
                                            <div><%=pedidoDeliveryVista.getEvidenciaEntrega() != null && !pedidoDeliveryVista.getEvidenciaEntrega().trim().isEmpty() ? pedidoDeliveryVista.getEvidenciaEntrega() : "Sin evidencia"%></div>
                                        </div>
                                    <% } %>

                                </div>

                            </div>

                        </div>

                        <div class="data-card mt-4">
                            <div class="data-card-header">
                                <div>
                                    <h5>Historial delivery</h5>
                                    <span>Cambios de estado registrados para auditoría operativa.</span>
                                </div>
                            </div>

                            <div class="table-responsive">
                                <table class="table table-professional align-middle">
                                    <thead>
                                        <tr>
                                            <th>Fecha</th>
                                            <th>Anterior</th>
                                            <th>Nuevo</th>
                                            <th>Usuario</th>
                                            <th>Observación</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% if (historialPedidoVista != null && !historialPedidoVista.isEmpty()) {
                                            for (HistorialPedidoDeliveryDTO item : historialPedidoVista) { %>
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
                                                <td colspan="5" class="text-muted">Sin historial registrado.</td>
                                            </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                    <% } %>

                <% } %>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>
