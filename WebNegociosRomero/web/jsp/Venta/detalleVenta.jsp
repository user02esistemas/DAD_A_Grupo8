<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.DetalleVentaDTO"%>
<%@page import="DTO.ProductoDTO"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%
    request.setAttribute("tituloPagina", "Detalle de Venta");
    request.setAttribute("subtituloPagina", "Productos asociados a la venta");
    request.setAttribute("menuActivo", "ventas");

List<DetalleVentaDTO> listaDetalleVentaVista = (List<DetalleVentaDTO>) request.getAttribute("listaDetalles");
List<ProductoDTO> listaProductosVista = (List<ProductoDTO>) request.getAttribute("listaProductos");

Map<Integer, ProductoDTO> mapaProductos = new HashMap<>();

if (listaProductosVista != null) {
    for (ProductoDTO productoItem : listaProductosVista) {
        mapaProductos.put(productoItem.getIdProducto(), productoItem);
    }
}
String idVentaVista = "";

Object idVentaObj = request.getAttribute("idVenta");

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
                            <i class="bi bi-list-check"></i>
                        </div>

                        <div>
                            <h3>Detalle de Venta N° <%=idVentaVista%></h3>
                            <p>Agregue productos y revise los ítems asociados a la venta seleccionada.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
                       class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver a Ventas
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%= request.getAttribute("error") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if (request.getParameter("mensaje") != null) { %>
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="bi bi-check-circle"></i>
                        Artículo agregado correctamente.
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="row g-4">

                    <div class="col-xl-4 col-lg-5">

                        <div class="form-panel">

                            <div class="form-panel-header">
                                <h5>Agregar producto</h5>
                                <p>Ingrese el producto, cantidad y precio unitario de la venta.</p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/SrvDetalleVentaAgregar"
                                      method="POST"
                                      autocomplete="off">

                                    <div class="mb-3">
                                        <label class="form-label">
                                            ID Venta <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-receipt"></i>
                                            <input type="number"
                                                   name="txtIdVenta"
                                                   class="form-control"
                                                   value="<%=idVentaVista%>"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        
                                        <div class="mb-3">
                                            <label class="form-label">
                                                Producto <span class="text-danger">*</span>
                                            </label>

                                            <select name="txtIdProducto"
                                                    id="cboProducto"
                                                    class="form-select"
                                                    required>

                                                <option value="">Seleccione un producto...</option>

                                                <%
                                                    if (listaProductosVista != null && !listaProductosVista.isEmpty()) {
                                                        for (ProductoDTO productoItem : listaProductosVista) {
                                                %>
                                                    <option value="<%=productoItem.getIdProducto()%>"
                                                            data-precio="<%=productoItem.getPrecioVenta()%>">
                                                        <%=productoItem.getNombre()%>
                                                    </option>
                                                <%
                                                        }
                                                    }
                                                %>

                                            </select>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">
                                            Cantidad <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-boxes"></i>
                                            <input type="number"
                                                   name="txtCantidad"
                                                   id="txtCantidad"
                                                   class="form-control"
                                                   min="1"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">
                                            Precio Unitario <span class="text-danger">*</span>
                                        </label>

                                        <div class="input-group">
                                            <span class="input-group-text">S/.</span>
                                            <input type="number"
                                                   step="0.01"
                                                   min="0"
                                                   name="txtPrecioUnitario"
                                                   id="txtPrecioUnitario"
                                                   class="form-control"
                                                   placeholder="0.00"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">
                                            Subtotal aproximado
                                        </label>

                                        <div class="input-group">
                                            <span class="input-group-text">S/.</span>
                                            <input type="number"
                                                   step="0.01"
                                                   id="txtSubtotalDetalle"
                                                   class="form-control"
                                                   readonly>
                                        </div>
                                    </div>

                                    <div class="d-grid gap-2">

                                        <button type="submit" class="btn btn-primary fw-bold">
                                            <i class="bi bi-plus-circle"></i> Agregar Detalle
                                        </button>

                                        <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
                                           class="btn btn-outline-secondary">
                                            <i class="bi bi-arrow-left"></i> Volver a Ventas
                                        </a>

                                    </div>

                                </form>

                            </div>

                        </div>

                    </div>

                    <div class="col-xl-8 col-lg-7">

                        <div class="data-card">

                            <div class="data-card-header">
                                <div>
                                    <h5>Productos agregados</h5>
                                    <span>
                                        <% if (listaDetalleVentaVista != null) { %>
                                            <%=listaDetalleVentaVista.size()%> producto(s) agregado(s)
                                        <% } else { %>
                                            0 productos agregados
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
                                            <th class="text-end">Cantidad</th>
                                            <th class="text-end">Precio Unitario</th>
                                            <th class="text-end">Subtotal</th>
                                            <th>Venta</th>
                                        </tr>
                                    </thead>

                                    <tbody>

                                        <% if (listaDetalleVentaVista != null && !listaDetalleVentaVista.isEmpty()) { %>

                                            <% for (DetalleVentaDTO detalleVentaItem : listaDetalleVentaVista) { %>

                                                <tr>
                                                    <td class="fw-bold text-muted">
                                                        #<%=detalleVentaItem.getIdDetalle()%>
                                                    </td>

                                                    <td>
                                                        <%
                                                        ProductoDTO productoDetalle = mapaProductos.get(detalleVentaItem.getIdProducto());
                                                        String nombreProducto = "Producto ID " + detalleVentaItem.getIdProducto();

                                                        if (productoDetalle != null) {
                                                            nombreProducto = productoDetalle.getNombre();
                                                        }
                                                    %>

                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-box-seam"></i>
                                                        <%=nombreProducto%>
                                                    </span>
                                                    </td>

                                                    <td class="text-end fw-bold">
                                                        <%=detalleVentaItem.getCantidad()%>
                                                    </td>

                                                    <td class="text-end">
                                                        S/. <%=String.format("%.2f", detalleVentaItem.getPrecioUnitario())%>
                                                    </td>

                                                    <td class="text-end fw-bold text-success">
                                                        S/. <%=String.format("%.2f", detalleVentaItem.getSubtotal())%>
                                                    </td>

                                                    <td>
                                                        <span class="status-pill status-info">
                                                            <i class="bi bi-receipt"></i>
                                                            ID <%=detalleVentaItem.getIdVenta()%>
                                                        </span>
                                                    </td>
                                                </tr>

                                            <% } %>

                                        <% } else { %>

                                            <tr>
                                                <td colspan="6">
                                                    <div class="empty-state">
                                                        <i class="bi bi-cart-x"></i>
                                                        <h5>No se encontraron detalles para esta venta</h5>
                                                        <p class="mb-0">
                                                            Use el formulario de la izquierda para agregar productos.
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

                </div>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

<script>
    const cboProducto = document.getElementById("cboProducto");
    const txtCantidad = document.getElementById("txtCantidad");
    const txtPrecioUnitario = document.getElementById("txtPrecioUnitario");
    const txtSubtotalDetalle = document.getElementById("txtSubtotalDetalle");

    function calcularDetalleVenta() {
        const optionSeleccionada = cboProducto.options[cboProducto.selectedIndex];

        let precio = optionSeleccionada.getAttribute("data-precio");

        if (precio) {
            precio = precio.replace(",", ".");
        }

        const precioNumero = parseFloat(precio) || 0;
        const cantidadNumero = parseInt(txtCantidad.value) || 0;
        const subtotal = precioNumero * cantidadNumero;

        txtPrecioUnitario.value = precioNumero > 0 ? precioNumero.toFixed(2) : "";
        txtSubtotalDetalle.value = subtotal > 0 ? subtotal.toFixed(2) : "";
    }

    if (cboProducto && txtCantidad && txtPrecioUnitario && txtSubtotalDetalle) {
        cboProducto.addEventListener("change", calcularDetalleVenta);
        txtCantidad.addEventListener("input", calcularDetalleVenta);
    }
</script>

</body>
</html>