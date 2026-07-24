<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.ProveedorDTO"%>
<%@page import="DTO.ProductoDTO"%>

<%
    request.setAttribute("tituloPagina", "Compras");
    request.setAttribute("subtituloPagina", "Registro de compra completa");
    request.setAttribute("menuActivo", "compras");

    List<ProveedorDTO> listaProveedoresVista = (List<ProveedorDTO>) request.getAttribute("listaProveedores");
    List<ProductoDTO> listaProductosVista = (List<ProductoDTO>) request.getAttribute("listaProductos");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Registrar Compra - Negocios Romero</title>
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
                            <i class="bi bi-bag-plus"></i>
                        </div>

                        <div>
                            <h3>Registrar Compra</h3>
                            <p>Registre proveedor, productos comprados, costos y entrada automática al inventario.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%=request.getContextPath()%>/SrvInventarioConsultar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-box-seam"></i> Inventario
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvMovimientoInventarioConsultar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-clipboard-data"></i> Kardex
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvCompraConsultar"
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

                <form method="post"
                      action="<%=request.getContextPath()%>/SrvCompraRegistrar"
                      onsubmit="return validarCompra();">

                    <div class="data-card mb-4">

                        <div class="data-card-header">
                            <div>
                                <h5>Datos de la compra</h5>
                                <span>Ingrese el comprobante que entrega el proveedor.</span>
                            </div>
                        </div>

                        <div class="form-panel-body">

                            <div class="row g-3">

                                <div class="col-md-4">
                                    <label class="form-label">
                                        Serie comprobante <span class="text-danger">*</span>
                                    </label>

                                    <div class="login-input-group">
                                        <i class="bi bi-receipt"></i>
                                        <input type="text"
                                               name="txtSerie"
                                               id="txtSerie"
                                               class="form-control"
                                               placeholder="Ej. F001, B001 o INT1"
                                               required>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <label class="form-label">
                                        Número comprobante <span class="text-danger">*</span>
                                    </label>

                                    <div class="login-input-group">
                                        <i class="bi bi-123"></i>
                                        <input type="text"
                                               name="txtNumero"
                                               id="txtNumero"
                                               class="form-control"
                                               placeholder="Ej. 0004521"
                                               required>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <label class="form-label">
                                        Proveedor <span class="text-danger">*</span>
                                    </label>

                                    <select name="cboProveedor"
                                            id="cboProveedor"
                                            class="form-select"
                                            required>
                                        <option value="">Seleccione proveedor...</option>

                                        <%
                                            if (listaProveedoresVista != null) {
                                                for (ProveedorDTO proveedorItem : listaProveedoresVista) {
                                        %>
                                            <option value="<%=proveedorItem.getIdProveedor()%>">
                                                <%=proveedorItem.getRazonSocial()%>
                                            </option>
                                        <%
                                                }
                                            }
                                        %>
                                    </select>
                                </div>

                            </div>

                        </div>

                    </div>

                    <div class="data-card mb-4">

                        <div class="data-card-header">
                            <div>
                                <h5>Productos comprados</h5>
                                <span>Agregue los productos que ingresarán al inventario.</span>
                            </div>
                        </div>

                        <div class="form-panel-body">

                            <div class="row g-3 align-items-end">

                                <div class="col-md-4">
                                    <label class="form-label">
                                        Producto <span class="text-danger">*</span>
                                    </label>

                                    <select id="cboProductoCompra" class="form-select">
                                        <option value="">Seleccione producto...</option>

                                        <%
                                            if (listaProductosVista != null) {
                                                for (ProductoDTO productoItem : listaProductosVista) {
                                        %>
                                            <option value="<%=productoItem.getIdProducto()%>"
                                                    data-nombre="<%=productoItem.getNombre()%>"
                                                    data-precio="<%=productoItem.getPrecioCompra()%>">
                                                <%=productoItem.getNombre()%>
                                            </option>
                                        <%
                                                }
                                            }
                                        %>
                                    </select>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">
                                        Cantidad <span class="text-danger">*</span>
                                    </label>

                                    <input type="number"
                                           id="txtCantidadTemp"
                                           class="form-control"
                                           min="1"
                                           value="1">
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">
                                        Precio costo <span class="text-danger">*</span>
                                    </label>

                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="number"
                                               id="txtPrecioCostoTemp"
                                               class="form-control"
                                               step="0.01"
                                               value="0.00">
                                    </div>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">
                                        Vencimiento
                                    </label>

                                    <input type="date"
                                           id="txtFechaVencimientoTemp"
                                           class="form-control">
                                </div>

                                <div class="col-md-2">
                                    <button type="button"
                                            class="btn btn-primary w-100"
                                            onclick="agregarProductoCompra();">
                                        <i class="bi bi-plus-circle"></i> Agregar
                                    </button>
                                </div>

                            </div>

                            <div class="table-responsive mt-4">

                                <table class="table table-professional align-middle">

                                    <thead>
                                        <tr>
                                            <th>Producto</th>
                                            <th class="text-center">Cantidad</th>
                                            <th class="text-end">Precio costo</th>
                                            <th class="text-center">Vencimiento</th>
                                            <th class="text-end">Subtotal</th>
                                            <th class="text-center">Acción</th>
                                        </tr>
                                    </thead>

                                    <tbody id="tbodyProductosCompra">

                                        <tr id="filaVaciaCompra">
                                            <td colspan="6">
                                                <div class="empty-state py-4">
                                                    <i class="bi bi-cart-plus"></i>
                                                    <h5>No hay productos agregados</h5>
                                                    <p>Seleccione un producto, cantidad y precio de costo.</p>
                                                </div>
                                            </td>
                                        </tr>

                                    </tbody>

                                </table>

                            </div>

                        </div>

                    </div>

                    <div class="data-card mb-4">

                        <div class="data-card-header">
                            <div>
                                <h5>Resumen de compra</h5>
                                <span>Los importes se calculan automáticamente.</span>
                            </div>
                        </div>

                        <div class="form-panel-body">

                            <div class="row g-3">

                                <div class="col-md-4">
                                    <label class="form-label">Subtotal</label>

                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="text"
                                               id="txtSubtotalCompra"
                                               class="form-control"
                                               value="0.00"
                                               readonly>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <label class="form-label">IGV 18%</label>

                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="text"
                                               id="txtIgvCompra"
                                               class="form-control"
                                               value="0.00"
                                               readonly>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <label class="form-label">Total</label>

                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="text"
                                               id="txtTotalCompra"
                                               class="form-control fw-bold"
                                               value="0.00"
                                               readonly>
                                    </div>
                                </div>

                            </div>

                        </div>

                    </div>

                    <div class="form-actions">

                        <a href="<%=request.getContextPath()%>/SrvCompraConsultar"
                           class="btn btn-outline-secondary">
                            <i class="bi bi-x-circle"></i> Cancelar
                        </a>

                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-save"></i> Guardar Compra
                        </button>

                    </div>

                </form>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

<script>
    let productosCompra = [];

    const cboProductoCompra = document.getElementById("cboProductoCompra");
    const txtCantidadTemp = document.getElementById("txtCantidadTemp");
    const txtPrecioCostoTemp = document.getElementById("txtPrecioCostoTemp");
    const txtFechaVencimientoTemp = document.getElementById("txtFechaVencimientoTemp");

    const tbodyProductosCompra = document.getElementById("tbodyProductosCompra");
    const txtSubtotalCompra = document.getElementById("txtSubtotalCompra");
    const txtIgvCompra = document.getElementById("txtIgvCompra");
    const txtTotalCompra = document.getElementById("txtTotalCompra");

    if (cboProductoCompra) {
        cboProductoCompra.addEventListener("change", function () {
            const option = cboProductoCompra.options[cboProductoCompra.selectedIndex];

            if (option && option.value !== "") {
                const precio = parseFloat(option.getAttribute("data-precio")) || 0;
                txtPrecioCostoTemp.value = precio.toFixed(2);
            } else {
                txtPrecioCostoTemp.value = "";
            }
        });
    }

    function agregarProductoCompra() {
        const option = cboProductoCompra.options[cboProductoCompra.selectedIndex];

        if (!option || option.value === "") {
            alert("Seleccione un producto.");
            return;
        }

        const idProducto = parseInt(option.value);
        const nombreProducto = option.getAttribute("data-nombre");
        const cantidad = parseInt(txtCantidadTemp.value);
        const precioCosto = parseFloat(txtPrecioCostoTemp.value);

        const fechaVencimiento = txtFechaVencimientoTemp.value;

        if (isNaN(cantidad) || cantidad <= 0) {
            alert("Ingrese una cantidad válida.");
            return;
        }

        if (isNaN(precioCosto) || precioCosto <= 0) {
            alert("Ingrese un precio de costo válido.");
            return;
        }

        const productoExistente = productosCompra.find(p => p.idProducto === idProducto);

        if (productoExistente) {
            productoExistente.cantidad += cantidad;
            productoExistente.precioCosto = precioCosto;
            productoExistente.fechaVencimiento = fechaVencimiento;
        } else {
            productosCompra.push({
                idProducto: idProducto,
                nombreProducto: nombreProducto,
                cantidad: cantidad,
                precioCosto: precioCosto,
                fechaVencimiento: fechaVencimiento
            });
        }

        cboProductoCompra.value = "";
        txtCantidadTemp.value = "1";
        txtPrecioCostoTemp.value = "";
        txtFechaVencimientoTemp.value = "";

        renderizarProductosCompra();
    }

    function eliminarProductoCompra(index) {
        productosCompra.splice(index, 1);
        renderizarProductosCompra();
    }

    function renderizarProductosCompra() {
        tbodyProductosCompra.innerHTML = "";

        if (productosCompra.length === 0) {
            tbodyProductosCompra.innerHTML =
                    '<tr id="filaVaciaCompra">' +
                    '<td colspan="6">' +
                    '<div class="empty-state py-4">' +
                    '<i class="bi bi-cart-plus"></i>' +
                    '<h5>No hay productos agregados</h5>' +
                    '<p>Seleccione un producto, cantidad y precio de costo.</p>' +
                    '</div>' +
                    '</td>' +
                    '</tr>';

            txtSubtotalCompra.value = "0.00";
            txtIgvCompra.value = "0.00";
            txtTotalCompra.value = "0.00";
            return;
        }

        let subtotalCompra = 0;

        productosCompra.forEach(function (item, index) {
            const subtotalDetalle = item.cantidad * item.precioCosto;
            subtotalCompra += subtotalDetalle;

            const vencimientoTexto = item.fechaVencimiento && item.fechaVencimiento.trim() !== ""
                    ? item.fechaVencimiento
                    : "Sin vencimiento";

            const fila =
                    '<tr>' +
                    '<td>' +
                    '<span class="status-pill status-info">' +
                    '<i class="bi bi-box-seam"></i> ' + item.nombreProducto +
                    '</span>' +
                    '<input type="hidden" name="txtIdProducto" value="' + item.idProducto + '">' +
                    '<input type="hidden" name="txtCantidad" value="' + item.cantidad + '">' +
                    '<input type="hidden" name="txtPrecioCosto" value="' + item.precioCosto.toFixed(2) + '">' +
                    '<input type="hidden" name="txtFechaVencimiento" value="' + item.fechaVencimiento + '">' +
                    '</td>' +
                    '<td class="text-center fw-bold">' + item.cantidad + '</td>' +
                    '<td class="text-end">S/. ' + item.precioCosto.toFixed(2) + '</td>' +
                    '<td class="text-center">' + vencimientoTexto + '</td>' +
                    '<td class="text-end fw-bold text-success">S/. ' + subtotalDetalle.toFixed(2) + '</td>' +
                    '<td class="text-center">' +
                    '<button type="button" class="btn btn-outline-danger btn-icon" onclick="eliminarProductoCompra(' + index + ');">' +
                    '<i class="bi bi-trash"></i>' +
                    '</button>' +
                    '</td>' +
                    '</tr>';

            tbodyProductosCompra.innerHTML += fila;
        });

        const igv = subtotalCompra * 0.18;
        const total = subtotalCompra + igv;

        txtSubtotalCompra.value = subtotalCompra.toFixed(2);
        txtIgvCompra.value = igv.toFixed(2);
        txtTotalCompra.value = total.toFixed(2);
    }

    function validarCompra() {
        if (productosCompra.length === 0) {
            alert("Debe agregar al menos un producto a la compra.");
            return false;
        }

        return true;
    }
</script>

</body>
</html>
