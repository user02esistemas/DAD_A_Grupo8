<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.ClienteDTO"%>
<%@page import="DTO.UsuarioDTO"%>
<%@page import="DTO.ProductoDTO"%>
<%@page import="DTO.MetodoPagoDTO"%>
<%@page import="DTO.ConfiguracionDeliveryDTO"%>
<%@page import="java.time.LocalDate"%>

<%
    request.setAttribute("tituloPagina", "Ventas");
    request.setAttribute("subtituloPagina", "Registro completo de venta");
    request.setAttribute("menuActivo", "ventas");

    List<ClienteDTO> listaClientesVista = (List<ClienteDTO>) request.getAttribute("listaClientes");
    List<UsuarioDTO> listaUsuariosVista = (List<UsuarioDTO>) request.getAttribute("listaUsuarios");
    List<ProductoDTO> listaProductosVista = (List<ProductoDTO>) request.getAttribute("listaProductos");
    List<MetodoPagoDTO> listaMetodosPagoVista = (List<MetodoPagoDTO>) request.getAttribute("listaMetodosPago");
    ConfiguracionDeliveryDTO configuracionDelivery = (ConfiguracionDeliveryDTO) request.getAttribute("configuracionDelivery");

    boolean deliveryActivo = configuracionDelivery == null || configuracionDelivery.isActivo();
    double bodegaLat = configuracionDelivery != null ? configuracionDelivery.getLatitud() : -12.046374;
    double bodegaLng = configuracionDelivery != null ? configuracionDelivery.getLongitud() : -77.042793;
    double radioMaximoKm = configuracionDelivery != null ? configuracionDelivery.getRadioMaximoKm() : 8.00;
    double costoBaseDelivery = configuracionDelivery != null ? configuracionDelivery.getCostoBase() : 5.00;
    double costoPorKmDelivery = configuracionDelivery != null ? configuracionDelivery.getCostoPorKm() : 1.50;
    int diasMaxEntrega = configuracionDelivery != null ? configuracionDelivery.getDiasMaxEntrega() : 7;
    LocalDate fechaMinEntrega = LocalDate.now();
    LocalDate fechaMaxEntrega = LocalDate.now().plusDays(diasMaxEntrega);
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css">
    <title>Registrar Venta - Negocios Romero</title>
    <style>
        #mapaDeliveryVenta {
            width: 100%;
            height: 260px;
            min-height: 260px;
            border-radius: 8px;
            overflow: hidden;
        }

        .delivery-map-box {
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            overflow: hidden;
            background: #ffffff;
        }

        .delivery-map-actions {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            padding: 12px;
            border-top: 1px solid #e5e7eb;
            flex-wrap: wrap;
        }

        .delivery-map-meta {
            display: flex;
            flex-direction: column;
            gap: 2px;
        }
    </style>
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
                            <h3>Registrar Venta</h3>
                            <p>Registre cliente, productos y pago en una sola pantalla.</p>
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

                <form action="<%=request.getContextPath()%>/SrvVentaRegistrar"
                      method="POST"
                      autocomplete="off"
                      onsubmit="return validarVenta();">

                    <div class="data-card">

                        <div class="data-card-header">
                            <div>
                                <h5>Nueva venta</h5>
                                <span>Complete los datos de la venta, agregue productos y registre el pago.</span>
                            </div>
                        </div>

                        <div class="p-4">

                            <h6 class="fw-bold mb-3">
                                <i class="bi bi-file-earmark-text"></i> Datos principales
                            </h6>

                            <div class="row g-3">

                                <div class="col-md-2">
                                    <label class="form-label">Serie <span class="text-danger">*</span></label>
                                    <input type="text"
                                           name="txtSerie"
                                           class="form-control"
                                           placeholder="B001"
                                           required>
                                </div>

                                <div class="col-md-3">
                                    <label class="form-label">Número <span class="text-danger">*</span></label>
                                    <input type="text"
                                           name="txtNumero"
                                           class="form-control"
                                           placeholder="00000045"
                                           required>
                                </div>

                                <div class="col-md-3">
                                    <label class="form-label">Comprobante <span class="text-danger">*</span></label>
                                    <select name="cmbTipoComprobante" class="form-select" required>
                                        <option value="Boleta">BOLETA</option>
                                        <option value="Factura">FACTURA</option>
                                    </select>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">Canal de venta <span class="text-danger">*</span></label>
                                    <select name="cmbTipoVenta"
                                            id="cmbTipoVenta"
                                            class="form-select"
                                            required>
                                        <option value="Tienda">Tienda / caja</option>
                                        <option value="Delivery">Delivery coordinado por tienda</option>
                                    </select>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">Estado automático</label>
                                    <input type="hidden" name="cmbEstadoVenta" id="cmbEstadoVenta" value="Lista">
                                    <input type="text"
                                           id="txtEstadoVentaVista"
                                           class="form-control"
                                           value="Lista en caja"
                                           readonly>
                                </div>

                                    <div class="col-md-6">
                                        <label class="form-label">Cliente <span class="text-danger">*</span></label>

                                        <div class="input-group">
                                            <input type="text"
                                                   id="txtClienteBuscar"
                                                   class="form-control"
                                                   list="listaClientes"
                                                   placeholder="Escriba nombre o seleccione cliente..."
                                                   required
                                                   oninput="actualizarClienteSeleccionado();">

                                            <a href="<%=request.getContextPath()%>/SrvClienteRegistrar"
                                               target="_blank"
                                               class="btn btn-outline-primary"
                                               title="Registrar cliente para venta">
                                                <i class="bi bi-person-plus"></i>
                                            </a>
                                        </div>

                                        <input type="hidden"
                                               name="txtIdCliente"
                                               id="txtIdCliente">

                                        <datalist id="listaClientes">
                                            <%
                                                if (listaClientesVista != null) {
                                                    for (ClienteDTO clienteItem : listaClientesVista) {
                                            %>
                                                <option value="<%=clienteItem.getIdCliente()%> - <%=clienteItem.getNombre()%>"></option>
                                            <%
                                                    }
                                                }
                                            %>
                                        </datalist>

                                        <small id="mensajeCliente" class="text-muted">
                                            Escriba el nombre y seleccione una coincidencia de la lista.
                                        </small>
                                    </div>

                                <div class="col-md-6">
                                    <label class="form-label">Usuario / Vendedor <span class="text-danger">*</span></label>
                                    <select name="txtIdUsuario" class="form-select" required>
                                        <option value="">Seleccione usuario...</option>

                                        <%
                                            if (listaUsuariosVista != null) {
                                                for (UsuarioDTO usuarioItem : listaUsuariosVista) {
                                                    if (usuarioItem.getIdRol() != 1 && usuarioItem.getIdRol() != 2) {
                                                        continue;
                                                    }
                                        %>
                                            <option value="<%=usuarioItem.getIdUsuario()%>">
                                                <%=usuarioItem.getUsername()%> - <%=usuarioItem.getIdRol() == 1 ? "Administrador" : "Cajero"%>
                                            </option>
                                        <%
                                                }
                                            }
                                        %>
                                    </select>
                                </div>

                            </div>

                            <hr class="my-4">

                            <h6 class="fw-bold mb-3">
                                <i class="bi bi-cart-plus"></i> Productos
                            </h6>

                            <div class="row g-3 align-items-end">

                                <div class="col-md-5">
                                    <label class="form-label">Producto</label>
                                    <select id="cboProducto" class="form-select">
                                        <option value="">Seleccione producto...</option>

                                        <%
                                            if (listaProductosVista != null) {
                                                for (ProductoDTO productoItem : listaProductosVista) {
                                        %>
                                            <option value="<%=productoItem.getIdProducto()%>"
                                                    data-nombre="<%=productoItem.getNombre()%>"
                                                    data-precio="<%=productoItem.getPrecioVenta()%>">
                                                <%=productoItem.getNombre()%>
                                            </option>
                                        <%
                                                }
                                            }
                                        %>
                                    </select>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">Cantidad</label>
                                    <input type="number"
                                           id="txtCantidadProducto"
                                           class="form-control"
                                           min="1"
                                           value="1">
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">Precio</label>
                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="number"
                                               id="txtPrecioProducto"
                                               class="form-control"
                                               step="0.01"
                                               readonly>
                                    </div>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">Subtotal</label>
                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="number"
                                               id="txtSubtotalProducto"
                                               class="form-control"
                                               step="0.01"
                                               readonly>
                                    </div>
                                </div>

                                <div class="col-md-1 d-grid">
                                    <button type="button"
                                            class="btn btn-dark"
                                            onclick="agregarProductoVenta();"
                                            title="Agregar producto">
                                        <i class="bi bi-plus-circle"></i>
                                    </button>
                                </div>

                            </div>

                            <div class="table-responsive mt-4">

                                <table class="table table-professional align-middle">

                                    <thead>
                                        <tr>
                                            <th>Producto</th>
                                            <th class="text-center">Cantidad</th>
                                            <th class="text-end">Precio</th>
                                            <th class="text-end">Subtotal</th>
                                            <th class="text-end">Quitar</th>
                                        </tr>
                                    </thead>

                                    <tbody id="tablaProductosVenta">
                                        <tr>
                                            <td colspan="5">
                                                <div class="empty-state py-4">
                                                    <i class="bi bi-cart"></i>
                                                    <h5>No hay productos agregados</h5>
                                                    <p>Seleccione un producto y presione el botón agregar.</p>
                                                </div>
                                            </td>
                                        </tr>
                                    </tbody>

                                </table>

                            </div>
<div id="bloqueDelivery" class="mt-4 d-none">

    <hr class="my-4">

    <h6 class="fw-bold mb-3">
        <i class="bi bi-truck"></i> Datos para entrega
    </h6>

    <div class="alert alert-light border d-flex align-items-center gap-2">
        <i class="bi bi-info-circle text-primary"></i>
        <span>
            Use esta opción cuando el cliente pide por teléfono, WhatsApp o atención directa y se marca su ubicación de entrega.
        </span>
    </div>

    <div class="row g-3">

        <div id="alertaCoberturaVenta" class="alert alert-warning d-none">
            <i class="bi bi-exclamation-triangle"></i>
            La ubicación está fuera de la zona de reparto. Indique al cliente que puede acercarse a la tienda física.
        </div>

        <div class="col-md-6">
            <label class="form-label">
                Dirección de entrega <span class="text-danger">*</span>
            </label>

            <div class="login-input-group">
                <i class="bi bi-geo-alt"></i>
                <input type="text"
                       name="txtDireccionDelivery"
                       id="txtDireccionDelivery"
                       class="form-control"
                       placeholder="Dirección exacta indicada por el cliente">
            </div>
        </div>

        <div class="col-md-6">
            <label class="form-label">
                Referencia
            </label>

            <div class="login-input-group">
                <i class="bi bi-pin-map"></i>
                <input type="text"
                       name="txtReferenciaDelivery"
                       id="txtReferenciaDelivery"
                       class="form-control"
                       placeholder="Ej. Frente al parque, casa azul...">
            </div>
        </div>

        <div class="col-md-4">
            <label class="form-label">
                Distancia estimada km <span class="text-danger">*</span>
            </label>

            <div class="input-group">
                <input type="number"
                       name="txtDistanciaDelivery"
                       id="txtDistanciaDelivery"
                       class="form-control"
                       step="0.10"
                       min="0"
                       placeholder="Seleccione en el mapa"
                       readonly>
                <span class="input-group-text">km</span>
            </div>
        </div>

        <div class="col-md-4">
            <label class="form-label">
                Costo delivery
            </label>

            <div class="input-group">
                <span class="input-group-text">S/.</span>
                <input type="number"
                       name="txtCostoDelivery"
                       id="txtCostoDelivery"
                       class="form-control"
                       step="0.01"
                       min="0"
                       value="0.00"
                       readonly>
            </div>
        </div>

        <div class="col-md-4 d-flex align-items-end">
            <div class="mini-note w-100">
                <i class="bi bi-truck"></i>
                Repartidor automático según disponibilidad.
            </div>
        </div>

        <div class="col-md-6">
            <label class="form-label">Fecha de entrega <span class="text-danger">*</span></label>
            <input type="date"
                   name="txtFechaEntregaProgramada"
                   id="txtFechaEntregaProgramadaVenta"
                   class="form-control"
                   min="<%=fechaMinEntrega%>"
                   max="<%=fechaMaxEntrega%>">
            <small class="text-muted">Del <%=fechaMinEntrega%> al <%=fechaMaxEntrega%>. Si es para hoy, depende de la hora actual y distancia.</small>
        </div>

        <div class="col-md-6">
            <label class="form-label">Franja horaria <span class="text-danger">*</span></label>
            <select name="cboFranjaHoraria" id="cboFranjaHorariaVenta" class="form-select">
                <option value="">Seleccione...</option>
                <option value="Mañana">Mañana</option>
                <option value="Tarde">Tarde</option>
                <option value="Noche">Noche</option>
            </select>
        </div>

        <div class="col-12">
            <label class="form-label">Ubicación de entrega <span class="text-danger">*</span></label>
            <div class="delivery-map-box">
                <div id="mapaDeliveryVenta"></div>
                <div class="delivery-map-actions">
                    <div class="delivery-map-meta">
                        <span>Seleccione el punto exacto en el mapa.</span>
                        <strong id="lblDistanciaMapaVenta">Distancia: pendiente</strong>
                        <strong id="lblCostoMapaVenta">Delivery: S/. 0.00</strong>
                    </div>
                    <button type="button" class="btn btn-outline-primary btn-sm" onclick="buscarDireccionDeliveryVenta();">
                        <i class="bi bi-search"></i> Buscar dirección
                    </button>
                </div>
            </div>
        </div>

        <input type="hidden" name="txtLatitudDelivery" id="txtLatitudDelivery">
        <input type="hidden" name="txtLongitudDelivery" id="txtLongitudDelivery">

    </div>

</div>
                            <hr class="my-4">

                            <h6 class="fw-bold mb-3">
                                <i class="bi bi-cash-coin"></i> Resumen y pago
                            </h6>

                            <div class="row g-3">

                                <div class="col-md-2">
                                    <label class="form-label">Subtotal</label>
                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="number"
                                               name="txtSubtotal"
                                               id="txtSubtotalVenta"
                                               class="form-control"
                                               value="0.00"
                                               readonly>
                                    </div>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">IGV 18%</label>
                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="number"
                                               name="txtIgv"
                                               id="txtIgvVenta"
                                               class="form-control"
                                               value="0.00"
                                               readonly>
                                    </div>
                                </div>
                                <div class="col-md-2 d-none" id="colResumenDelivery">
                                    <label class="form-label">Delivery</label>
                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="number"
                                               id="txtResumenDelivery"
                                               class="form-control"
                                               value="0.00"
                                               readonly>
                                    </div>
                                </div>
                                <div class="col-md-2">
                                    <label class="form-label">Total</label>
                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="number"
                                               name="txtTotal"
                                               id="txtTotalVenta"
                                               class="form-control fw-bold"
                                               value="0.00"
                                               readonly>
                                    </div>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">Método de pago <span class="text-danger">*</span></label>
                                    <select name="cboMetodoPago" class="form-select" required>
                                        <option value="">Seleccione método...</option>

                                        <%
                                            if (listaMetodosPagoVista != null) {
                                                for (MetodoPagoDTO metodoItem : listaMetodosPagoVista) {
                                                    if (metodoItem.isActivo()) {
                                        %>
                                            <option value="<%=metodoItem.getIdMetodoPago()%>">
                                                <%=metodoItem.getNombre()%>
                                            </option>
                                        <%
                                                    }
                                                }
                                            }
                                        %>
                                    </select>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">Monto pagado</label>
                                    <div class="input-group">
                                        <span class="input-group-text">S/.</span>
                                        <input type="number"
                                               name="txtMontoPago"
                                               id="txtMontoPago"
                                               class="form-control"
                                               value="0.00"
                                               step="0.01"
                                               readonly
                                               required>
                                    </div>
                                </div>

                                <div class="col-md-2">
                                    <label class="form-label">Estado pago</label>
                                    <select name="cboEstadoPago" class="form-select" required>
                                        <option value="Procesado">Pagado</option>
                                        <option value="Fallido">Fallido</option>
                                    </select>
                                </div>

                            </div>

                            <div id="contenedorDetalles"></div>

                            <div class="form-actions mt-4">

                                <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
                                   class="btn btn-outline-secondary">
                                    <i class="bi bi-x-circle"></i> Cancelar
                                </a>

                                <button type="submit" class="btn btn-primary px-4">
                                    <i class="bi bi-save"></i> Guardar Venta
                                </button>

                            </div>

                        </div>

                    </div>

                </form>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

<script>
    const BODEGA_LAT_VENTA = <%=String.format(java.util.Locale.US, "%.7f", bodegaLat)%>;
    const BODEGA_LNG_VENTA = <%=String.format(java.util.Locale.US, "%.7f", bodegaLng)%>;
    const BODEGA_NOMBRE_VENTA = "<%=configuracionDelivery != null ? configuracionDelivery.getNombreTienda().replace("\"", "\\\"") : "Negocios Romero"%>";
    const DELIVERY_ACTIVO_VENTA = <%=deliveryActivo ? "true" : "false"%>;
    const DELIVERY_RADIO_MAXIMO_VENTA = <%=String.format(java.util.Locale.US, "%.2f", radioMaximoKm)%>;
    const DELIVERY_COSTO_BASE_VENTA = <%=String.format(java.util.Locale.US, "%.2f", costoBaseDelivery)%>;
    const DELIVERY_COSTO_POR_KM_VENTA = <%=String.format(java.util.Locale.US, "%.2f", costoPorKmDelivery)%>;
    const FECHA_HOY_DELIVERY_VENTA = "<%=fechaMinEntrega%>";
    const DELIVERY_DISTANCIA_MAX_MANANA_VENTA = 5.00;
    const DELIVERY_DISTANCIA_MAX_TARDE_VENTA = 8.00;
    const DELIVERY_CIERRE_MANANA_VENTA = 9;
    const DELIVERY_CIERRE_TARDE_VENTA = 14;
    const DELIVERY_CIERRE_NOCHE_VENTA = 18;

    const cmbTipoVenta = document.getElementById("cmbTipoVenta");
    const cmbEstadoVenta = document.getElementById("cmbEstadoVenta");
    const txtEstadoVentaVista = document.getElementById("txtEstadoVentaVista");
    const bloqueDelivery = document.getElementById("bloqueDelivery");

    const txtDireccionDelivery = document.getElementById("txtDireccionDelivery");
    const txtDistanciaDelivery = document.getElementById("txtDistanciaDelivery");
    const txtCostoDelivery = document.getElementById("txtCostoDelivery");
    const txtResumenDelivery = document.getElementById("txtResumenDelivery");
    const txtLatitudDelivery = document.getElementById("txtLatitudDelivery");
    const txtLongitudDelivery = document.getElementById("txtLongitudDelivery");
    const txtFechaEntregaProgramadaVenta = document.getElementById("txtFechaEntregaProgramadaVenta");
    const cboFranjaHorariaVenta = document.getElementById("cboFranjaHorariaVenta");
    const alertaCoberturaVenta = document.getElementById("alertaCoberturaVenta");
    const lblDistanciaMapaVenta = document.getElementById("lblDistanciaMapaVenta");
    const lblCostoMapaVenta = document.getElementById("lblCostoMapaVenta");

    const cboProducto = document.getElementById("cboProducto");
    const txtCantidadProducto = document.getElementById("txtCantidadProducto");
    const txtPrecioProducto = document.getElementById("txtPrecioProducto");
    const txtSubtotalProducto = document.getElementById("txtSubtotalProducto");

    const tablaProductosVenta = document.getElementById("tablaProductosVenta");
    const contenedorDetalles = document.getElementById("contenedorDetalles");

    const txtSubtotalVenta = document.getElementById("txtSubtotalVenta");
    const txtIgvVenta = document.getElementById("txtIgvVenta");
    const txtTotalVenta = document.getElementById("txtTotalVenta");
    const txtMontoPago = document.getElementById("txtMontoPago");
const colResumenDelivery = document.getElementById("colResumenDelivery");
    let productosVenta = [];
    let mapaDeliveryVenta = null;
    let marcadorEntregaVenta = null;

    function calcularDistanciaKmVenta(lat1, lon1, lat2, lon2) {
        const radioTierra = 6371;
        const dLat = (lat2 - lat1) * Math.PI / 180;
        const dLon = (lon2 - lon1) * Math.PI / 180;
        const a = Math.sin(dLat / 2) * Math.sin(dLat / 2)
            + Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180)
            * Math.sin(dLon / 2) * Math.sin(dLon / 2);
        const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        return radioTierra * c;
    }

    function inicializarMapaDeliveryVenta() {
        if (typeof L === "undefined") {
            return;
        }

        if (mapaDeliveryVenta) {
            setTimeout(function () {
                mapaDeliveryVenta.invalidateSize();
            }, 180);
            return;
        }

        mapaDeliveryVenta = L.map("mapaDeliveryVenta").setView([BODEGA_LAT_VENTA, BODEGA_LNG_VENTA], 14);

        L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
            maxZoom: 19,
            attribution: "&copy; OpenStreetMap"
        }).addTo(mapaDeliveryVenta);

        L.marker([BODEGA_LAT_VENTA, BODEGA_LNG_VENTA])
            .addTo(mapaDeliveryVenta)
            .bindPopup(BODEGA_NOMBRE_VENTA);

        mapaDeliveryVenta.on("click", function (evento) {
            seleccionarUbicacionDeliveryVenta(evento.latlng.lat, evento.latlng.lng, true);
        });

        setTimeout(function () {
            mapaDeliveryVenta.invalidateSize();
        }, 180);
    }

    function seleccionarUbicacionDeliveryVenta(lat, lng, intentarDireccion) {
        const distancia = calcularDistanciaKmVenta(BODEGA_LAT_VENTA, BODEGA_LNG_VENTA, lat, lng);

        txtLatitudDelivery.value = lat.toFixed(6);
        txtLongitudDelivery.value = lng.toFixed(6);
        txtDistanciaDelivery.value = distancia.toFixed(2);

        if (!marcadorEntregaVenta) {
            marcadorEntregaVenta = L.marker([lat, lng], { draggable: true }).addTo(mapaDeliveryVenta);
            marcadorEntregaVenta.on("dragend", function (evento) {
                const punto = evento.target.getLatLng();
                seleccionarUbicacionDeliveryVenta(punto.lat, punto.lng, true);
            });
        } else {
            marcadorEntregaVenta.setLatLng([lat, lng]);
        }

        marcadorEntregaVenta.bindPopup("Punto de entrega").openPopup();
        lblDistanciaMapaVenta.innerText = "Distancia: " + distancia.toFixed(2) + " km";

        calcularCostoDelivery();
        lblCostoMapaVenta.innerText = "Delivery: S/. " + txtCostoDelivery.value;

        if (alertaCoberturaVenta) {
            alertaCoberturaVenta.classList.toggle("d-none", distancia <= DELIVERY_RADIO_MAXIMO_VENTA);
        }

        actualizarFranjasDeliveryVenta();

        if (intentarDireccion) {
            completarDireccionDesdeMapaVenta(lat, lng);
        }
    }

    function obtenerOrdenFranjaVenta(valor) {
        const texto = String(valor || "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();

        if (texto.startsWith("ma")) {
            return 1;
        }

        if (texto.startsWith("tar")) {
            return 2;
        }

        if (texto.startsWith("noc")) {
            return 3;
        }

        return 0;
    }

    function obtenerNombreFranjaVenta(orden) {
        return orden === 1 ? "Manana" : (orden === 2 ? "Tarde" : "Noche");
    }

    function obtenerCierreFranjaVenta(orden) {
        return orden === 1 ? DELIVERY_CIERRE_MANANA_VENTA : (orden === 2 ? DELIVERY_CIERRE_TARDE_VENTA : DELIVERY_CIERRE_NOCHE_VENTA);
    }

    function obtenerFranjaMinimaPorDistanciaVenta() {
        const distancia = parseFloat(txtDistanciaDelivery.value) || 0;

        if (distancia > DELIVERY_DISTANCIA_MAX_TARDE_VENTA) {
            return 3;
        }

        if (distancia > DELIVERY_DISTANCIA_MAX_MANANA_VENTA) {
            return 2;
        }

        return 1;
    }

    function validarProgramacionDeliveryVenta(mostrarAlerta) {
        if (!txtFechaEntregaProgramadaVenta.value || !cboFranjaHorariaVenta.value) {
            return true;
        }

        const ordenFranja = obtenerOrdenFranjaVenta(cboFranjaHorariaVenta.value);
        const franjaMinima = obtenerFranjaMinimaPorDistanciaVenta();
        let mensaje = "";

        if (ordenFranja < franjaMinima) {
            mensaje = "Por la distancia de entrega, seleccione " + obtenerNombreFranjaVenta(franjaMinima) + " o una franja posterior.";
        }

        if (!mensaje && txtFechaEntregaProgramadaVenta.value === FECHA_HOY_DELIVERY_VENTA) {
            const horaActual = new Date().getHours();

            if (horaActual >= obtenerCierreFranjaVenta(ordenFranja)) {
                mensaje = "Por la hora actual, esa franja ya no esta disponible para hoy.";
            }
        }

        if (mensaje && mostrarAlerta) {
            alert(mensaje);
        }

        return !mensaje;
    }

    function actualizarFranjasDeliveryVenta() {
        if (!cboFranjaHorariaVenta) {
            return;
        }

        const franjaMinima = obtenerFranjaMinimaPorDistanciaVenta();
        const esHoy = txtFechaEntregaProgramadaVenta.value === FECHA_HOY_DELIVERY_VENTA;
        const horaActual = new Date().getHours();

        Array.from(cboFranjaHorariaVenta.options).forEach(function (option) {
            if (!option.value) {
                return;
            }

            const orden = obtenerOrdenFranjaVenta(option.value);
            option.disabled = orden < franjaMinima || (esHoy && horaActual >= obtenerCierreFranjaVenta(orden));
        });

        if (cboFranjaHorariaVenta.value && cboFranjaHorariaVenta.selectedOptions[0].disabled) {
            cboFranjaHorariaVenta.value = "";
        }
    }

    function completarDireccionDesdeMapaVenta(lat, lng) {
        fetch("https://nominatim.openstreetmap.org/reverse?format=jsonv2&lat=" + lat + "&lon=" + lng)
            .then(function (respuesta) {
                return respuesta.ok ? respuesta.json() : null;
            })
            .then(function (datos) {
                if (datos && datos.display_name) {
                    txtDireccionDelivery.value = datos.display_name;
                }
            })
            .catch(function () {});
    }

    function buscarDireccionDeliveryVenta() {
        const direccion = txtDireccionDelivery.value.trim();

        if (!direccion) {
            alert("Escriba primero la dirección indicada por el cliente.");
            return;
        }

        inicializarMapaDeliveryVenta();

        fetch("https://nominatim.openstreetmap.org/search?format=jsonv2&limit=1&q=" + encodeURIComponent(direccion))
            .then(function (respuesta) {
                return respuesta.ok ? respuesta.json() : [];
            })
            .then(function (datos) {
                if (!datos || datos.length === 0) {
                    alert("No se encontró esa dirección. Seleccione el punto manualmente en el mapa.");
                    return;
                }

                const lat = parseFloat(datos[0].lat);
                const lng = parseFloat(datos[0].lon);

                seleccionarUbicacionDeliveryVenta(lat, lng, false);
                mapaDeliveryVenta.setView([lat, lng], 16);
            })
            .catch(function () {
                alert("No se pudo buscar la dirección. Seleccione el punto manualmente en el mapa.");
            });
    }

    function actualizarEstadoVentaAutomatico() {
        const esDelivery = cmbTipoVenta && cmbTipoVenta.value === "Delivery";

        if (cmbEstadoVenta) {
            cmbEstadoVenta.value = esDelivery ? "En preparacion" : "Lista";
        }

        if (txtEstadoVentaVista) {
            txtEstadoVentaVista.value = esDelivery ? "Por preparar para entrega" : "Lista en caja";
        }
    }

    function actualizarBloqueDelivery() {
    const esDelivery = cmbTipoVenta && cmbTipoVenta.value === "Delivery";

    if (esDelivery) {
        bloqueDelivery.classList.remove("d-none");
        colResumenDelivery.classList.remove("d-none");

        txtDireccionDelivery.setAttribute("required", "required");
        txtDistanciaDelivery.setAttribute("required", "required");
        txtFechaEntregaProgramadaVenta.setAttribute("required", "required");
        cboFranjaHorariaVenta.setAttribute("required", "required");
        inicializarMapaDeliveryVenta();
        actualizarFranjasDeliveryVenta();
    } else {
        bloqueDelivery.classList.add("d-none");
        colResumenDelivery.classList.add("d-none");

        txtDireccionDelivery.removeAttribute("required");
        txtDistanciaDelivery.removeAttribute("required");
        txtFechaEntregaProgramadaVenta.removeAttribute("required");
        cboFranjaHorariaVenta.removeAttribute("required");

        txtDireccionDelivery.value = "";
        document.getElementById("txtReferenciaDelivery").value = "";
        txtDistanciaDelivery.value = "";
        txtCostoDelivery.value = "0.00";
        txtResumenDelivery.value = "0.00";
        txtLatitudDelivery.value = "";
        txtLongitudDelivery.value = "";
        txtFechaEntregaProgramadaVenta.value = "";
        cboFranjaHorariaVenta.value = "";
        if (alertaCoberturaVenta) {
            alertaCoberturaVenta.classList.add("d-none");
        }
        lblDistanciaMapaVenta.innerText = "Distancia: pendiente";
        lblCostoMapaVenta.innerText = "Delivery: S/. 0.00";
    }

    renderizarProductosVenta();
}
    function calcularCostoDelivery() {
        const distancia = parseFloat(txtDistanciaDelivery.value) || 0;
        let costo = 0;

        if (cmbTipoVenta.value === "Delivery" && distancia > 0) {
            costo = DELIVERY_COSTO_BASE_VENTA + (distancia * DELIVERY_COSTO_POR_KM_VENTA);
        }

        txtCostoDelivery.value = costo.toFixed(2);
        txtResumenDelivery.value = costo.toFixed(2);

        actualizarFranjasDeliveryVenta();
        renderizarProductosVenta();
    }

    function calcularProductoSeleccionado() {
        const option = cboProducto.options[cboProducto.selectedIndex];

        if (!option || !option.value) {
            txtPrecioProducto.value = "";
            txtSubtotalProducto.value = "";
            return;
        }

        let precio = option.getAttribute("data-precio") || "0";
        precio = precio.replace(",", ".");

        const precioNumero = parseFloat(precio) || 0;
        const cantidadNumero = parseInt(txtCantidadProducto.value) || 0;
        const subtotal = precioNumero * cantidadNumero;

        txtPrecioProducto.value = precioNumero.toFixed(2);
        txtSubtotalProducto.value = subtotal.toFixed(2);
    }

    function agregarProductoVenta() {
        const option = cboProducto.options[cboProducto.selectedIndex];

        if (!option || !option.value) {
            alert("Seleccione un producto.");
            return;
        }

        const idProducto = option.value;
        const nombreProducto = option.getAttribute("data-nombre");
        const precioUnitario = parseFloat((option.getAttribute("data-precio") || "0").replace(",", ".")) || 0;
        const cantidad = parseInt(txtCantidadProducto.value) || 0;

        if (cantidad <= 0) {
            alert("Ingrese una cantidad válida.");
            return;
        }

        if (precioUnitario <= 0) {
            alert("El producto no tiene un precio válido.");
            return;
        }

        let productoExistente = productosVenta.find(p => p.idProducto === idProducto);

        if (productoExistente) {
            productoExistente.cantidad += cantidad;
            productoExistente.subtotal = productoExistente.cantidad * productoExistente.precioUnitario;
        } else {
            productosVenta.push({
                idProducto: idProducto,
                nombreProducto: nombreProducto,
                cantidad: cantidad,
                precioUnitario: precioUnitario,
                subtotal: cantidad * precioUnitario
            });
        }

        limpiarProductoSeleccionado();
        renderizarProductosVenta();
    }

    function limpiarProductoSeleccionado() {
        cboProducto.value = "";
        txtCantidadProducto.value = "1";
        txtPrecioProducto.value = "";
        txtSubtotalProducto.value = "";
    }

    function quitarProductoVenta(index) {
        productosVenta.splice(index, 1);
        renderizarProductosVenta();
    }

    function renderizarProductosVenta() {
        tablaProductosVenta.innerHTML = "";
        contenedorDetalles.innerHTML = "";

        if (productosVenta.length === 0) {
            tablaProductosVenta.innerHTML =
                '<tr>' +
                    '<td colspan="5">' +
                        '<div class="empty-state py-4">' +
                            '<i class="bi bi-cart"></i>' +
                            '<h5>No hay productos agregados</h5>' +
                            '<p>Seleccione un producto y presione el botón agregar.</p>' +
                        '</div>' +
                    '</td>' +
                '</tr>';
        }

        let subtotalProductos = 0;

        productosVenta.forEach(function (item, index) {
            subtotalProductos += item.subtotal;

            tablaProductosVenta.innerHTML +=
                '<tr>' +
                    '<td><span class="status-pill status-info"><i class="bi bi-box-seam"></i> ' + item.nombreProducto + '</span></td>' +
                    '<td class="text-center fw-bold">' + item.cantidad + '</td>' +
                    '<td class="text-end">S/. ' + item.precioUnitario.toFixed(2) + '</td>' +
                    '<td class="text-end fw-bold text-success">S/. ' + item.subtotal.toFixed(2) + '</td>' +
                    '<td class="text-end">' +
                        '<button type="button" class="btn btn-outline-danger btn-icon" onclick="quitarProductoVenta(' + index + ')">' +
                            '<i class="bi bi-trash"></i>' +
                        '</button>' +
                    '</td>' +
                '</tr>';

            contenedorDetalles.innerHTML +=
                '<input type="hidden" name="txtIdProducto" value="' + item.idProducto + '">' +
                '<input type="hidden" name="txtCantidad" value="' + item.cantidad + '">' +
                '<input type="hidden" name="txtPrecioUnitario" value="' + item.precioUnitario.toFixed(2) + '">';
        });

        const igv = subtotalProductos * 0.18;
        const costoDelivery = (cmbTipoVenta.value === "Delivery")
            ? (parseFloat(txtCostoDelivery.value) || 0)
            : 0;        
        const total = subtotalProductos + igv + costoDelivery;

        txtSubtotalVenta.value = subtotalProductos.toFixed(2);
        txtIgvVenta.value = igv.toFixed(2);
        txtResumenDelivery.value = costoDelivery.toFixed(2);
        txtTotalVenta.value = total.toFixed(2);

        if (txtMontoPago) {
            txtMontoPago.value = total.toFixed(2);
        }
    }

    function actualizarClienteSeleccionado() {
        const txtClienteBuscar = document.getElementById("txtClienteBuscar");
        const txtIdCliente = document.getElementById("txtIdCliente");
        const mensajeCliente = document.getElementById("mensajeCliente");
        const opciones = document.querySelectorAll("#listaClientes option");

        const valorCliente = txtClienteBuscar.value.trim();

        txtIdCliente.value = "";
        mensajeCliente.className = "text-muted";
        mensajeCliente.innerHTML = "Escriba el nombre y seleccione una coincidencia de la lista.";

        opciones.forEach(function (opcion) {
            if (opcion.value === valorCliente) {
                const partes = valorCliente.split(" - ");
                const idCliente = parseInt(partes[0]);

                if (!isNaN(idCliente)) {
                    txtIdCliente.value = idCliente;
                    mensajeCliente.className = "text-success fw-bold";
                    mensajeCliente.innerHTML = '<i class="bi bi-check-circle"></i> Cliente seleccionado correctamente.';
                }
            }
        });
    }

    function validarCliente() {
        actualizarClienteSeleccionado();

        const txtIdCliente = document.getElementById("txtIdCliente");

        if (!txtIdCliente.value) {
            alert("Seleccione un cliente válido de la lista. Si no existe, regístrelo con el botón azul.");
            return false;
        }

        return true;
    }

    function validarVenta() {
        if (!validarCliente()) {
            return false;
        }

        if (productosVenta.length === 0) {
            alert("Debe agregar al menos un producto a la venta.");
            return false;
        }

        if (cmbTipoVenta.value === "Delivery") {
            if (!txtDireccionDelivery.value.trim()) {
                alert("Para vender con delivery debe ingresar la dirección indicada por el cliente.");
                return false;
            }

            if (!txtDistanciaDelivery.value || parseFloat(txtDistanciaDelivery.value) <= 0) {
                alert("Para vender con delivery debe ingresar una distancia válida.");
                return false;
            }

            if (!txtLatitudDelivery.value || !txtLongitudDelivery.value) {
                alert("Para vender con delivery debe seleccionar la ubicación en el mapa.");
                return false;
            }

            const distancia = parseFloat(txtDistanciaDelivery.value) || 0;

            if (!DELIVERY_ACTIVO_VENTA) {
                alert("El delivery no está configurado o no se encuentra activo.");
                return false;
            }

            if (distancia > DELIVERY_RADIO_MAXIMO_VENTA) {
                alert("La ubicación está fuera de la zona de reparto. Máximo permitido: " + DELIVERY_RADIO_MAXIMO_VENTA.toFixed(2) + " km. Indique al cliente que puede acercarse a la tienda física.");
                return false;
            }

            if (!txtFechaEntregaProgramadaVenta.value) {
                alert("Seleccione la fecha de entrega.");
                return false;
            }

            if (!cboFranjaHorariaVenta.value) {
                alert("Seleccione la franja horaria de entrega.");
                return false;
            }

            if (!validarProgramacionDeliveryVenta(true)) {
                return false;
            }

            calcularCostoDelivery();
        }

        return confirm("¿Desea registrar esta venta?");
    }

    if (cboProducto && txtCantidadProducto) {
        cboProducto.addEventListener("change", calcularProductoSeleccionado);
        txtCantidadProducto.addEventListener("input", calcularProductoSeleccionado);
    }

    if (cmbTipoVenta) {
        cmbTipoVenta.addEventListener("change", function () {
            actualizarEstadoVentaAutomatico();
            actualizarBloqueDelivery();
            calcularCostoDelivery();
        });
    }

    if (txtDistanciaDelivery) {
        txtDistanciaDelivery.addEventListener("input", calcularCostoDelivery);
    }

    if (txtFechaEntregaProgramadaVenta) {
        txtFechaEntregaProgramadaVenta.addEventListener("change", actualizarFranjasDeliveryVenta);
    }

    if (cboFranjaHorariaVenta) {
        cboFranjaHorariaVenta.addEventListener("change", function () {
            validarProgramacionDeliveryVenta(true);
        });
    }

    actualizarEstadoVentaAutomatico();
    actualizarBloqueDelivery();
</script>

</body>
</html>
