<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>

<%@page import="DTO.CompraDTO"%>
<%@page import="DTO.DetalleCompraDTO"%>
<%@page import="DTO.ProductoDTO"%>
<%@page import="DTO.ProveedorDTO"%>
<%@page import="DTO.UsuarioDTO"%>

<%
    request.setAttribute("tituloPagina", "Detalle de Compra");
    request.setAttribute("subtituloPagina", "Productos asociados a la compra");
    request.setAttribute("menuActivo", "compras");

    CompraDTO compraVista = (CompraDTO) request.getAttribute("compra");

    List<DetalleCompraDTO> listaDetallesVista = (List<DetalleCompraDTO>) request.getAttribute("listaDetalles");
    List<ProductoDTO> listaProductosVista = (List<ProductoDTO>) request.getAttribute("listaProductos");
    List<ProveedorDTO> listaProveedoresVista = (List<ProveedorDTO>) request.getAttribute("listaProveedores");
    List<UsuarioDTO> listaUsuariosVista = (List<UsuarioDTO>) request.getAttribute("listaUsuarios");

    Map<Integer, String> mapaProductos = new HashMap<>();
    Map<Integer, String> mapaProveedores = new HashMap<>();
    Map<Integer, String> mapaUsuarios = new HashMap<>();

    if (listaProductosVista != null) {
        for (ProductoDTO productoItem : listaProductosVista) {
            mapaProductos.put(productoItem.getIdProducto(), productoItem.getNombre());
        }
    }

    if (listaProveedoresVista != null) {
        for (ProveedorDTO proveedorItem : listaProveedoresVista) {
            mapaProveedores.put(proveedorItem.getIdProveedor(), proveedorItem.getRazonSocial());
        }
    }

    if (listaUsuariosVista != null) {
        for (UsuarioDTO usuarioItem : listaUsuariosVista) {
            mapaUsuarios.put(usuarioItem.getIdUsuario(), usuarioItem.getUsername());
        }
    }

    String nombreProveedor = "";
    String nombreUsuario = "";

    if (compraVista != null) {
        nombreProveedor = mapaProveedores.get(compraVista.getIdProveedor());
        nombreUsuario = mapaUsuarios.get(compraVista.getIdUsuario());

        if (nombreProveedor == null) {
            nombreProveedor = "Proveedor ID " + compraVista.getIdProveedor();
        }

        if (nombreUsuario == null) {
            nombreUsuario = "Usuario ID " + compraVista.getIdUsuario();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Detalle de Compra - Negocios Romero</title>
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
                            <i class="bi bi-list-check"></i>
                        </div>

                        <div>
                            <h3>Detalle de Compra</h3>

                            <% if (compraVista != null) { %>
                                <p>
                                    Compra:
                                    <strong>
                                        <%=compraVista.getSerieComprobante()%>-<%=compraVista.getNumeroComprobante()%>
                                    </strong>
                                </p>
                            <% } else { %>
                                <p>Información de la compra seleccionada.</p>
                            <% } %>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvCompraConsultar"
                       class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver a Compras
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%=request.getAttribute("error")%>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if (compraVista == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-bag-x"></i>
                            <h5>No se encontró la compra</h5>
                            <p>No fue posible cargar la compra seleccionada.</p>
                        </div>
                    </div>

                <% } else { %>

                    <div class="data-card mb-4">

                        <div class="data-card-header">
                            <div>
                                <h5>Información de la compra</h5>
                                <span>Datos generales del comprobante, proveedor y usuario.</span>
                            </div>
                        </div>

                        <div class="p-4">

                            <div class="row g-3">

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">COMPROBANTE</small>
                                        <div class="fw-bold fs-5">
                                            <%=compraVista.getSerieComprobante()%> - <%=compraVista.getNumeroComprobante()%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">FECHA</small>
                                        <div class="fw-bold">
                                            <%=compraVista.getFechaCompra()%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">PROVEEDOR</small>
                                        <div class="fw-bold">
                                            <%=nombreProveedor%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-3">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">USUARIO</small>
                                        <div class="fw-bold">
                                            <i class="bi bi-person-circle"></i>
                                            <%=nombreUsuario%>
                                        </div>
                                    </div>
                                </div>

                            </div>

                        </div>

                    </div>

                    <div class="data-card mb-4">

                        <div class="data-card-header">
                            <div>
                                <h5>Ítems de la compra</h5>
                                <span>
                                    <% if (listaDetallesVista != null) { %>
                                        <%=listaDetallesVista.size()%> producto(s) agregado(s)
                                    <% } else { %>
                                        0 producto(s) agregado(s)
                                    <% } %>
                                </span>
                            </div>
                        </div>

                        <div class="table-responsive">

                            <table class="table table-professional align-middle">

                                <thead>
                                    <tr>
                                        <th>ID Detalle</th>
                                        <th>Producto</th>
                                        <th class="text-center">Cantidad</th>
                                        <th class="text-end">Precio Costo</th>
                                        <th class="text-center">Vencimiento</th>
                                        <th class="text-end">Subtotal</th>
                                    </tr>
                                </thead>

                                <tbody>

                                    <% if (listaDetallesVista != null && !listaDetallesVista.isEmpty()) { %>

                                        <% for (DetalleCompraDTO detalleItem : listaDetallesVista) { %>

                                            <%
                                                String nombreProducto = mapaProductos.get(detalleItem.getIdProducto());

                                                if (nombreProducto == null) {
                                                    nombreProducto = "Producto ID " + detalleItem.getIdProducto();
                                                }
                                            %>

                                            <tr>
                                                <td>#<%=detalleItem.getIdDetalleCompra()%></td>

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
                                                    S/. <%=String.format("%.2f", detalleItem.getPrecioCosto())%>
                                                </td>

                                                <td class="text-center">
                                                    <% if (detalleItem.getFechaVencimiento() != null) { %>
                                                        <span class="status-pill status-warning">
                                                            <i class="bi bi-calendar-event"></i>
                                                            <%=detalleItem.getFechaVencimiento()%>
                                                        </span>
                                                    <% } else { %>
                                                        <span class="text-muted">Sin vencimiento</span>
                                                    <% } %>
                                                </td>

                                                <td class="text-end fw-bold text-success">
                                                    S/. <%=String.format("%.2f", detalleItem.getSubtotal())%>
                                                </td>
                                            </tr>

                                        <% } %>

                                    <% } else { %>

                                        <tr>
                                            <td colspan="6">
                                                <div class="empty-state py-4">
                                                    <i class="bi bi-cart-x"></i>
                                                    <h5>No hay productos registrados</h5>
                                                    <p>No se encontraron ítems asociados a esta compra.</p>
                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                </tbody>

                            </table>

                        </div>

                    </div>

                    <div class="data-card">

                        <div class="data-card-header">
                            <div>
                                <h5>Resumen de importes</h5>
                                <span>Montos calculados de la compra.</span>
                            </div>
                        </div>

                        <div class="p-4">

                            <div class="row g-3">

                                <div class="col-md-4">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">SUBTOTAL</small>
                                        <div class="fw-bold fs-5">
                                            S/. <%=String.format("%.2f", compraVista.getSubtotal())%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">IGV 18%</small>
                                        <div class="fw-bold fs-5">
                                            S/. <%=String.format("%.2f", compraVista.getIgv())%>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <div class="border rounded-4 p-3 bg-light h-100">
                                        <small class="text-muted fw-bold">TOTAL</small>
                                        <div class="fw-bold fs-4 text-success">
                                            S/. <%=String.format("%.2f", compraVista.getTotal())%>
                                        </div>
                                    </div>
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