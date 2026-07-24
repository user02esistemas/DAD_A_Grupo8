<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="DTO.ClienteDTO"%>
<%@page import="DTO.ConfiguracionDeliveryDTO"%>
<%@page import="DTO.InventarioDTO"%>
<%@page import="DTO.ProductoDTO"%>
<%@page import="DTO.MetodoPagoDTO"%>
<%@page import="java.time.LocalDate"%>

<%
    request.setAttribute("tituloPagina", "Comprar");
    request.setAttribute("subtituloPagina", "Compra para recojo en tienda o delivery");
    request.setAttribute("menuActivo", "cliente-comprar");

    ClienteDTO cliente = (ClienteDTO) request.getAttribute("cliente");
    List<ProductoDTO> listaProductos = (List<ProductoDTO>) request.getAttribute("listaProductos");
    List<MetodoPagoDTO> listaMetodosPago = (List<MetodoPagoDTO>) request.getAttribute("listaMetodosPago");
    List<InventarioDTO> listaInventario = (List<InventarioDTO>) request.getAttribute("listaInventario");
    ConfiguracionDeliveryDTO configuracionDelivery = (ConfiguracionDeliveryDTO) request.getAttribute("configuracionDelivery");
    Map<Integer, Integer> stockProductos = new HashMap<>();

    boolean deliveryActivo = configuracionDelivery != null && configuracionDelivery.isActivo();
    double bodegaLat = deliveryActivo ? configuracionDelivery.getLatitud() : -12.046374;
    double bodegaLng = deliveryActivo ? configuracionDelivery.getLongitud() : -77.042793;
    double radioMaximoKm = deliveryActivo ? configuracionDelivery.getRadioMaximoKm() : 0.00;
    double costoBaseDelivery = deliveryActivo ? configuracionDelivery.getCostoBase() : 0.00;
    double costoPorKmDelivery = deliveryActivo ? configuracionDelivery.getCostoPorKm() : 0.00;
    int diasMaxEntrega = deliveryActivo ? configuracionDelivery.getDiasMaxEntrega() : 1;
    LocalDate fechaMinEntrega = LocalDate.now();
    LocalDate fechaMaxEntrega = LocalDate.now().plusDays(diasMaxEntrega);

    if (listaInventario != null) {
        for (InventarioDTO item : listaInventario) {
            stockProductos.put(item.getIdProducto(), item.getStockActual());
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css">
    <title>Comprar - Negocios Romero</title>
</head>

<body>
<style>
    .client-product-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(210px, 1fr));
        gap: 14px;
    }

    .client-product-card {
        min-height: 178px;
        border: 1px solid #e2e8f0;
        background: #ffffff;
        border-radius: 8px;
        padding: 16px;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        box-shadow: 0 10px 24px rgba(15, 23, 42, 0.06);
    }

    .client-product-card h6 {
        margin: 8px 0 6px;
        font-weight: 800;
        color: #0f172a;
    }

    .client-product-card p {
        margin: 0;
        color: #64748b;
        font-size: 13px;
        line-height: 1.35;
    }

    .client-product-code {
        display: inline-flex;
        font-size: 11px;
        font-weight: 800;
        letter-spacing: .02em;
        color: #2563eb;
        background: #eff6ff;
        border: 1px solid #bfdbfe;
        padding: 4px 8px;
        border-radius: 999px;
    }

    .client-product-footer {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 10px;
        margin-top: 16px;
        flex-wrap: wrap;
    }

    .client-product-footer strong {
        color: #0f172a;
        white-space: nowrap;
    }

    .client-product-card.is-disabled {
        opacity: .62;
        background: #f8fafc;
    }

    .checkout-summary {
        border: 1px solid #e2e8f0;
        border-radius: 8px;
        background: #f8fafc;
        padding: 14px;
        margin-bottom: 16px;
    }

    .checkout-summary-title {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 10px;
        margin-bottom: 10px;
    }

    .checkout-summary-title strong {
        color: #0f172a;
    }

    .checkout-summary-count {
        font-size: 12px;
        font-weight: 800;
        color: #2563eb;
        background: #eff6ff;
        border: 1px solid #bfdbfe;
        padding: 3px 8px;
        border-radius: 999px;
        white-space: nowrap;
    }

    .checkout-summary-list {
        display: grid;
        gap: 8px;
    }

    .checkout-summary-item {
        display: grid;
        grid-template-columns: 1fr auto;
        gap: 10px;
        align-items: start;
        padding: 9px 0;
        border-top: 1px solid #e2e8f0;
    }

    .checkout-summary-item:first-child {
        border-top: 0;
        padding-top: 0;
    }

    .checkout-summary-item strong {
        display: block;
        color: #0f172a;
        line-height: 1.25;
    }

    .checkout-summary-item small {
        color: #64748b;
        font-weight: 700;
    }

    .checkout-summary-item span {
        font-weight: 800;
        color: #0f172a;
        white-space: nowrap;
    }

    .checkout-summary-actions {
        display: grid;
        gap: 6px;
        justify-items: end;
    }

    .checkout-product-heading {
        display: grid;
        grid-template-columns: 1fr auto;
        gap: 8px;
        align-items: start;
    }

    .checkout-summary-qty {
        display: inline-grid;
        grid-template-columns: 30px 38px 30px;
        gap: 4px;
        align-items: center;
    }

    .checkout-summary-qty button,
    .checkout-remove-btn {
        width: 30px;
        height: 30px;
        padding: 0;
        display: inline-flex;
        align-items: center;
        justify-content: center;
    }

    .checkout-summary-qty input {
        height: 30px;
        padding: 2px 4px;
        text-align: center;
        font-weight: 800;
    }

    .checkout-empty {
        color: #64748b;
        font-size: 13px;
        margin: 0;
    }

    .delivery-map-box {
        border: 1px solid #e2e8f0;
        border-radius: 8px;
        overflow: hidden;
        background: #f8fafc;
    }

    #mapaDeliveryCliente {
        width: 100%;
        height: 260px;
        min-height: 260px;
    }

    .delivery-map-actions {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 8px;
        padding: 10px;
        border-top: 1px solid #e2e8f0;
        flex-wrap: wrap;
    }

    .delivery-map-meta {
        display: grid;
        gap: 4px;
        font-size: 12px;
        color: #64748b;
    }

    .delivery-map-meta strong {
        color: #0f172a;
    }
</style>
<div class="app-layout">
    <%@ include file="/WEB-INF/jspf/sidebar.jspf" %>

    <main class="app-main">
        <%@ include file="/WEB-INF/jspf/topbar.jspf" %>

        <section class="app-content">
            <div class="internal-page">
                <div class="internal-header">
                    <div class="internal-title-group">
                        <div class="internal-header-icon">
                            <i class="bi bi-basket2"></i>
                        </div>
                        <div>
                            <h3>Comprar</h3>
                            <p>Arma tu pedido y elige recojo en tienda o delivery.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%=request.getContextPath()%>/SrvClientePerfil" class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-left"></i> Volver al perfil
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvClienteMisCompras" class="btn btn-outline-primary">
                            <i class="bi bi-bag-check"></i> Mis compras
                        </a>
                    </div>
                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle"></i>
                        <%=request.getAttribute("error")%>
                    </div>
                <% } %>

                <% if (cliente == null) { %>
                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-person-x"></i>
                            <h5>Cuenta sin cliente vinculado</h5>
                            <p>Para comprar, tu usuario debe estar asociado a un cliente registrado.</p>
                        </div>
                    </div>
                <% } else { %>
                    <form action="<%=request.getContextPath()%>/SrvClienteComprar" method="POST" onsubmit="return validarCompraCliente();">
                        <div class="row g-4">
                            <div class="col-xl-8">
                                <div class="data-card">
                                    <div class="data-card-header">
                                        <div>
                                            <h5>Productos</h5>
                                            <span>Selecciona productos activos de la bodega.</span>
                                        </div>
                                    </div>

                                    <div class="p-4">
                                        <div class="client-product-grid">
                                            <% if (listaProductos != null && !listaProductos.isEmpty()) {
                                                for (ProductoDTO p : listaProductos) {
                                                    int stockDisponible = stockProductos.get(p.getIdProducto()) != null
                                                            ? stockProductos.get(p.getIdProducto())
                                                            : 0;
                                                    boolean disponible = p.isActivo() && stockDisponible > 0;
                                            %>
                                                    <div class="client-product-card <%=disponible ? "" : "is-disabled"%>">
                                                        <div>
                                                            <span class="client-product-code"><%=p.getCodigo()%></span>
                                                            <h6><%=p.getNombre()%></h6>
                                                            <p><%=p.getDescripcion() != null && !p.getDescripcion().trim().isEmpty() ? p.getDescripcion() : "Producto de bodega"%></p>
                                                            <small class="text-muted fw-bold">Stock: <%=stockDisponible%></small>
                                                        </div>

                                                        <div class="client-product-footer">
                                                            <strong>S/. <%=String.format("%.2f", p.getPrecioVenta())%></strong>
                                                            <% if (disponible) { %>
                                                                <button type="button"
                                                                        class="btn btn-primary btn-sm"
                                                                        onclick="agregarProductoConCantidad('<%=p.getIdProducto()%>', '<%=p.getNombre().replace("'", "\\'")%>', '<%=p.getPrecioVenta()%>', '<%=stockDisponible%>', 1);">
                                                                    <i class="bi bi-plus-circle"></i> Agregar
                                                                </button>
                                                            <% } else { %>
                                                                <span class="status-pill status-inactive">Sin stock</span>
                                                            <% } %>
                                                        </div>
                                                    </div>
                                            <%  }
                                            } else { %>
                                                <div class="empty-state py-4">
                                                    <i class="bi bi-box"></i>
                                                    <h5>No hay productos disponibles</h5>
                                                    <p>Cuando la bodega registre productos, apareceran aqui.</p>
                                                </div>
                                            <% } %>
                                        </div>

                                        <div id="inputsCompraCliente"></div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-xl-4">
                                <div class="data-card">
                                    <div class="data-card-header">
                                        <div>
                                            <h5>Entrega y pago</h5>
                                            <span>Define como recibiras tu compra.</span>
                                        </div>
                                    </div>

                                    <div class="p-4">
                                        <div class="mb-3">
                                            <label class="form-label">Tipo de entrega</label>
                                            <select name="cmbTipoEntrega" id="cmbTipoEntregaCliente" class="form-select" required>
                                                <option value="Tienda">Recojo en tienda</option>
                                                <option value="Delivery" <%=deliveryActivo ? "" : "disabled"%>>Delivery</option>
                                            </select>
                                            <% if (!deliveryActivo) { %>
                                                <small class="text-danger fw-bold">Delivery no configurado actualmente.</small>
                                            <% } else { %>
                                                <small class="text-muted">
                                                    Cobertura: hasta <%=String.format("%.2f", radioMaximoKm)%> km desde <%=configuracionDelivery.getNombreTienda()%>.
                                                </small>
                                            <% } %>
                                        </div>

                                        <div id="bloqueDeliveryCliente" class="d-none">
                                            <div class="mb-3">
                                                <label class="form-label">Direccion</label>
                                                <input type="text" name="txtDireccionDelivery" id="txtDireccionDeliveryCliente"
                                                       class="form-control" value="<%=cliente.getDireccion() != null ? cliente.getDireccion() : ""%>"
                                                       placeholder="Selecciona una ubicacion en el mapa o escribe tu direccion">
                                            </div>

                                            <div class="mb-3">
                                                <label class="form-label">Referencia</label>
                                                <input type="text" name="txtReferenciaDelivery" class="form-control"
                                                       placeholder="Ej. Frente al parque">
                                            </div>

                                            <div class="row g-3 mb-3">
                                                <div class="col-md-6">
                                                    <label class="form-label">Fecha de entrega</label>
                                                    <input type="date"
                                                           name="txtFechaEntregaProgramada"
                                                           id="txtFechaEntregaProgramadaCliente"
                                                           class="form-control"
                                                           min="<%=fechaMinEntrega%>"
                                                           max="<%=fechaMaxEntrega%>">
                                                    <small class="text-muted">
                                                        Del <%=fechaMinEntrega%> al <%=fechaMaxEntrega%>. Para entregas de hoy se valida la hora actual y la distancia.
                                                    </small>
                                                </div>

                                                <div class="col-md-6">
                                                    <label class="form-label">Franja horaria</label>
                                                    <select name="cboFranjaHoraria" id="cboFranjaHorariaCliente" class="form-select">
                                                        <option value="">Seleccione...</option>
                                                        <option value="Mañana">Mañana</option>
                                                        <option value="Tarde">Tarde</option>
                                                        <option value="Noche">Noche</option>
                                                    </select>
                                                </div>
                                            </div>

                                            <div id="alertaCoberturaCliente" class="alert alert-warning d-none">
                                                <i class="bi bi-exclamation-triangle"></i>
                                                Tu ubicación está fuera de la zona de reparto. Puedes elegir recojo en tienda.
                                            </div>

                                            <div class="mb-3">
                                                <label class="form-label">Ubicacion de entrega</label>
                                                <div class="delivery-map-box">
                                                    <div id="mapaDeliveryCliente"></div>
                                                    <div class="delivery-map-actions">
                                                        <div class="delivery-map-meta">
                                                            <span>Selecciona el punto exacto en el mapa.</span>
                                                            <strong id="lblDistanciaMapaCliente">Distancia: pendiente</strong>
                                                            <strong id="lblCostoMapaCliente">Delivery: S/. 0.00</strong>
                                                        </div>
                                                        <button type="button" class="btn btn-outline-primary btn-sm" onclick="usarUbicacionActualCliente();">
                                                            <i class="bi bi-geo-alt"></i> Usar mi ubicacion
                                                        </button>
                                                    </div>
                                                </div>
                                            </div>

                                        </div>

                                        <div class="mb-3">
                                            <label class="form-label">Metodo de pago</label>
                                            <select name="cboMetodoPago" class="form-select" required>
                                                <option value="">Seleccione metodo...</option>
                                                <% if (listaMetodosPago != null) {
                                                    for (MetodoPagoDTO m : listaMetodosPago) { %>
                                                        <option value="<%=m.getIdMetodoPago()%>"><%=m.getNombre()%></option>
                                                <%  }
                                                } %>
                                            </select>
                                            <small class="text-muted">
                                                El pago se registra junto con la compra para generar el comprobante.
                                            </small>
                                        </div>

                                        <div class="checkout-summary" id="resumenEntregaPagoCliente">
                                            <div class="checkout-summary-title">
                                                <strong>Productos seleccionados</strong>
                                                <span class="checkout-summary-count" id="lblItemsCliente">0 item(s)</span>
                                            </div>
                                            <div id="listaResumenCliente" class="checkout-summary-list">
                                                <p class="checkout-empty">Aun no has agregado productos.</p>
                                            </div>
                                        </div>

                                        <div class="border-top pt-3">
                                            <div class="d-flex justify-content-between py-1">
                                                <span>Subtotal</span>
                                                <strong>S/. <span id="lblSubtotalCliente">0.00</span></strong>
                                            </div>
                                            <div class="d-flex justify-content-between py-1">
                                                <span>IGV</span>
                                                <strong>S/. <span id="lblIgvCliente">0.00</span></strong>
                                            </div>
                                            <div class="d-flex justify-content-between py-1">
                                                <span>Delivery</span>
                                                <strong>S/. <span id="lblDeliveryCliente">0.00</span></strong>
                                            </div>
                                            <div class="d-flex justify-content-between pt-2 fs-5">
                                                <span class="fw-bold">Total</span>
                                                <strong>S/. <span id="lblTotalCliente">0.00</span></strong>
                                            </div>
                                        </div>

                                        <input type="hidden" name="txtCostoDelivery" id="txtCostoDeliveryCliente" value="0.00">
                                        <input type="hidden" name="txtLatitudDelivery" id="txtLatitudDeliveryCliente">
                                        <input type="hidden" name="txtLongitudDelivery" id="txtLongitudDeliveryCliente">
                                        <input type="hidden" name="txtDistanciaDelivery" id="txtDistanciaDeliveryCliente">

                                        <button type="submit" class="btn btn-primary w-100 mt-4" id="btnConfirmarCompraCliente" disabled>
                                            <i class="bi bi-check2-circle"></i> Confirmar compra
                                        </button>

                                        <button type="button" class="btn btn-outline-danger w-100 mt-2" id="btnCancelarCompraCliente" onclick="cancelarCompraCliente();" disabled>
                                            <i class="bi bi-x-circle"></i> Cancelar compra
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                <% } %>
            </div>
        </section>
    </main>
</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

<script>
    const BODEGA_LAT = <%=String.format(java.util.Locale.US, "%.7f", bodegaLat)%>;
    const BODEGA_LNG = <%=String.format(java.util.Locale.US, "%.7f", bodegaLng)%>;
    const BODEGA_NOMBRE = "<%=deliveryActivo ? configuracionDelivery.getNombreTienda().replace("\"", "\\\"") : "Negocios Romero"%>";
    const DELIVERY_ACTIVO = <%=deliveryActivo ? "true" : "false"%>;
    const DELIVERY_RADIO_MAXIMO = <%=String.format(java.util.Locale.US, "%.2f", radioMaximoKm)%>;
    const DELIVERY_COSTO_BASE = <%=String.format(java.util.Locale.US, "%.2f", costoBaseDelivery)%>;
    const DELIVERY_COSTO_POR_KM = <%=String.format(java.util.Locale.US, "%.2f", costoPorKmDelivery)%>;
    const FECHA_HOY_DELIVERY = "<%=fechaMinEntrega%>";
    const DELIVERY_DISTANCIA_MAX_MANANA = 5.00;
    const DELIVERY_DISTANCIA_MAX_TARDE = 8.00;
    const DELIVERY_CIERRE_MANANA = 9;
    const DELIVERY_CIERRE_TARDE = 14;
    const DELIVERY_CIERRE_NOCHE = 18;

    const inputsCompraCliente = document.getElementById("inputsCompraCliente");
    const cmbTipoEntregaCliente = document.getElementById("cmbTipoEntregaCliente");
    const bloqueDeliveryCliente = document.getElementById("bloqueDeliveryCliente");
    const txtDireccionDeliveryCliente = document.getElementById("txtDireccionDeliveryCliente");
    const txtCostoDeliveryCliente = document.getElementById("txtCostoDeliveryCliente");
    const txtLatitudDeliveryCliente = document.getElementById("txtLatitudDeliveryCliente");
    const txtLongitudDeliveryCliente = document.getElementById("txtLongitudDeliveryCliente");
    const txtDistanciaDeliveryCliente = document.getElementById("txtDistanciaDeliveryCliente");
    const txtFechaEntregaProgramadaCliente = document.getElementById("txtFechaEntregaProgramadaCliente");
    const cboFranjaHorariaCliente = document.getElementById("cboFranjaHorariaCliente");
    const alertaCoberturaCliente = document.getElementById("alertaCoberturaCliente");
    const lblDistanciaMapaCliente = document.getElementById("lblDistanciaMapaCliente");
    const lblCostoMapaCliente = document.getElementById("lblCostoMapaCliente");
    const listaResumenCliente = document.getElementById("listaResumenCliente");
    const lblItemsCliente = document.getElementById("lblItemsCliente");
    const btnConfirmarCompraCliente = document.getElementById("btnConfirmarCompraCliente");
    const btnCancelarCompraCliente = document.getElementById("btnCancelarCompraCliente");

    let carritoCliente = [];
    let mapaDeliveryCliente = null;
    let marcadorEntregaCliente = null;

    function escaparHtmlCliente(valor) {
        return String(valor || "")
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;")
            .replace(/'/g, "&#039;");
    }

    function agregarProductoConCantidad(idProducto, nombre, precioTexto, stockTexto, cantidadSolicitada) {
        const precio = parseFloat((precioTexto || "0").replace(",", ".")) || 0;
        const stock = parseInt(stockTexto) || 0;

        if (precio <= 0) {
            alert("Este producto no tiene precio valido.");
            return;
        }

        if (stock <= 0) {
            alert("Este producto no tiene stock disponible.");
            return;
        }

        if (cantidadSolicitada < 1) {
            cantidadSolicitada = 1;
        }

        if (cantidadSolicitada > stock) {
            cantidadSolicitada = stock;
            alert("Solo hay " + stock + " unidad(es) disponibles.");
        }

        const existente = carritoCliente.find(item => item.idProducto === idProducto);

        if (existente) {
            const nuevaCantidad = existente.cantidad + cantidadSolicitada;

            if (nuevaCantidad > existente.stock) {
                existente.cantidad = existente.stock;
                existente.subtotal = existente.cantidad * existente.precio;
                alert("No puedes agregar mas unidades que el stock disponible.");
                renderizarCompraCliente();
                return;
            }

            existente.cantidad = nuevaCantidad;
            existente.subtotal = existente.cantidad * existente.precio;
        } else {
            carritoCliente.push({
                idProducto: idProducto,
                nombre: nombre,
                cantidad: cantidadSolicitada,
                precio: precio,
                stock: stock,
                subtotal: cantidadSolicitada * precio
            });
        }

        renderizarCompraCliente();
    }

    function cambiarCantidadCliente(index, cantidadTexto) {
        const item = carritoCliente[index];

        if (!item) {
            return;
        }

        let cantidad = parseInt(cantidadTexto) || 1;

        if (cantidad < 1) {
            cantidad = 1;
        }

        if (cantidad > item.stock) {
            cantidad = item.stock;
            alert("Solo hay " + item.stock + " unidad(es) disponibles de " + item.nombre + ".");
        }

        item.cantidad = cantidad;
        item.subtotal = item.cantidad * item.precio;
        renderizarCompraCliente();
    }

    function sumarCantidadCliente(index) {
        const item = carritoCliente[index];

        if (!item) {
            return;
        }

        cambiarCantidadCliente(index, item.cantidad + 1);
    }

    function restarCantidadCliente(index) {
        const item = carritoCliente[index];

        if (!item) {
            return;
        }

        cambiarCantidadCliente(index, item.cantidad - 1);
    }

    function quitarProductoCliente(index) {
        carritoCliente.splice(index, 1);
        renderizarCompraCliente();
    }

    function cancelarCompraCliente() {
        if (carritoCliente.length === 0) {
            return;
        }

        if (!confirm("Deseas cancelar esta compra y vaciar el carrito?")) {
            return;
        }

        carritoCliente = [];
        renderizarCompraCliente();
    }

    function calcularDeliveryCliente() {
        const esDelivery = cmbTipoEntregaCliente.value === "Delivery";
        const distancia = parseFloat(txtDistanciaDeliveryCliente.value) || 0;
        let costo = 0;

        if (esDelivery && distancia > 0) {
            costo = DELIVERY_COSTO_BASE + (distancia * DELIVERY_COSTO_POR_KM);
        }

        txtCostoDeliveryCliente.value = costo.toFixed(2);
        return costo;
    }

    function obtenerOrdenFranjaCliente(valor) {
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

    function obtenerNombreFranjaCliente(orden) {
        return orden === 1 ? "Manana" : (orden === 2 ? "Tarde" : "Noche");
    }

    function obtenerCierreFranjaCliente(orden) {
        return orden === 1 ? DELIVERY_CIERRE_MANANA : (orden === 2 ? DELIVERY_CIERRE_TARDE : DELIVERY_CIERRE_NOCHE);
    }

    function obtenerFranjaMinimaPorDistanciaCliente() {
        const distancia = parseFloat(txtDistanciaDeliveryCliente.value) || 0;

        if (distancia > DELIVERY_DISTANCIA_MAX_TARDE) {
            return 3;
        }

        if (distancia > DELIVERY_DISTANCIA_MAX_MANANA) {
            return 2;
        }

        return 1;
    }

    function validarProgramacionDeliveryCliente(mostrarAlerta) {
        if (!txtFechaEntregaProgramadaCliente.value || !cboFranjaHorariaCliente.value) {
            return true;
        }

        const ordenFranja = obtenerOrdenFranjaCliente(cboFranjaHorariaCliente.value);
        const franjaMinima = obtenerFranjaMinimaPorDistanciaCliente();
        let mensaje = "";

        if (ordenFranja < franjaMinima) {
            mensaje = "Por la distancia de entrega, selecciona " + obtenerNombreFranjaCliente(franjaMinima) + " o una franja posterior.";
        }

        if (!mensaje && txtFechaEntregaProgramadaCliente.value === FECHA_HOY_DELIVERY) {
            const horaActual = new Date().getHours();

            if (horaActual >= obtenerCierreFranjaCliente(ordenFranja)) {
                mensaje = "Por la hora actual, esa franja ya no esta disponible para hoy.";
            }
        }

        if (mensaje && mostrarAlerta) {
            alert(mensaje);
        }

        return !mensaje;
    }

    function actualizarFranjasDeliveryCliente() {
        if (!cboFranjaHorariaCliente) {
            return;
        }

        const franjaMinima = obtenerFranjaMinimaPorDistanciaCliente();
        const esHoy = txtFechaEntregaProgramadaCliente.value === FECHA_HOY_DELIVERY;
        const horaActual = new Date().getHours();

        Array.from(cboFranjaHorariaCliente.options).forEach(function (option) {
            if (!option.value) {
                return;
            }

            const orden = obtenerOrdenFranjaCliente(option.value);
            option.disabled = orden < franjaMinima || (esHoy && horaActual >= obtenerCierreFranjaCliente(orden));
        });

        if (cboFranjaHorariaCliente.value && cboFranjaHorariaCliente.selectedOptions[0].disabled) {
            cboFranjaHorariaCliente.value = "";
        }
    }

    function calcularDistanciaKmCliente(lat1, lon1, lat2, lon2) {
        const radioTierra = 6371;
        const dLat = (lat2 - lat1) * Math.PI / 180;
        const dLon = (lon2 - lon1) * Math.PI / 180;
        const a = Math.sin(dLat / 2) * Math.sin(dLat / 2)
                + Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180)
                * Math.sin(dLon / 2) * Math.sin(dLon / 2);
        const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        return radioTierra * c;
    }

    function inicializarMapaDeliveryCliente() {
        if (typeof L === "undefined") {
            return;
        }

        if (mapaDeliveryCliente) {
            setTimeout(function () {
                mapaDeliveryCliente.invalidateSize();
            }, 180);
            return;
        }

        mapaDeliveryCliente = L.map("mapaDeliveryCliente").setView([BODEGA_LAT, BODEGA_LNG], 14);

        L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
            maxZoom: 19,
            attribution: "&copy; OpenStreetMap"
        }).addTo(mapaDeliveryCliente);

        L.marker([BODEGA_LAT, BODEGA_LNG])
            .addTo(mapaDeliveryCliente)
            .bindPopup(BODEGA_NOMBRE);

        mapaDeliveryCliente.on("click", function (evento) {
            seleccionarUbicacionDeliveryCliente(evento.latlng.lat, evento.latlng.lng, true);
        });

        setTimeout(function () {
            mapaDeliveryCliente.invalidateSize();
        }, 180);
    }

    function seleccionarUbicacionDeliveryCliente(lat, lng, intentarDireccion) {
        const distancia = calcularDistanciaKmCliente(BODEGA_LAT, BODEGA_LNG, lat, lng);

        txtLatitudDeliveryCliente.value = lat.toFixed(6);
        txtLongitudDeliveryCliente.value = lng.toFixed(6);
        txtDistanciaDeliveryCliente.value = distancia.toFixed(2);

        if (!marcadorEntregaCliente) {
            marcadorEntregaCliente = L.marker([lat, lng], { draggable: true }).addTo(mapaDeliveryCliente);
            marcadorEntregaCliente.on("dragend", function (evento) {
                const punto = evento.target.getLatLng();
                seleccionarUbicacionDeliveryCliente(punto.lat, punto.lng, true);
            });
        } else {
            marcadorEntregaCliente.setLatLng([lat, lng]);
        }

        marcadorEntregaCliente.bindPopup("Punto de entrega").openPopup();
        lblDistanciaMapaCliente.innerText = "Distancia: " + distancia.toFixed(2) + " km";

        const costo = calcularDeliveryCliente();
        lblCostoMapaCliente.innerText = "Delivery: S/. " + costo.toFixed(2);

        if (alertaCoberturaCliente) {
            alertaCoberturaCliente.classList.toggle("d-none", distancia <= DELIVERY_RADIO_MAXIMO);
        }

        actualizarFranjasDeliveryCliente();
        renderizarCompraCliente();

        if (intentarDireccion) {
            completarDireccionDesdeMapaCliente(lat, lng);
        }
    }

    function completarDireccionDesdeMapaCliente(lat, lng) {
        fetch("https://nominatim.openstreetmap.org/reverse?format=jsonv2&lat=" + lat + "&lon=" + lng)
            .then(function (respuesta) {
                return respuesta.ok ? respuesta.json() : null;
            })
            .then(function (datos) {
                if (datos && datos.display_name) {
                    txtDireccionDeliveryCliente.value = datos.display_name;
                } else {
                    txtDireccionDeliveryCliente.value = "Ubicacion seleccionada: " + lat.toFixed(6) + ", " + lng.toFixed(6);
                }
            })
            .catch(function () {
                txtDireccionDeliveryCliente.value = "Ubicacion seleccionada: " + lat.toFixed(6) + ", " + lng.toFixed(6);
            });
    }

    function usarUbicacionActualCliente() {
        if (!navigator.geolocation) {
            alert("Tu navegador no permite obtener ubicacion.");
            return;
        }

        navigator.geolocation.getCurrentPosition(
            function (posicion) {
                inicializarMapaDeliveryCliente();
                const lat = posicion.coords.latitude;
                const lng = posicion.coords.longitude;
                seleccionarUbicacionDeliveryCliente(lat, lng, true);
                mapaDeliveryCliente.setView([lat, lng], 16);
            },
            function () {
                alert("No se pudo obtener tu ubicacion. Puedes seleccionar el punto manualmente en el mapa.");
            },
            {
                enableHighAccuracy: true,
                timeout: 8000,
                maximumAge: 0
            }
        );
    }

    function renderizarCompraCliente() {
        inputsCompraCliente.innerHTML = "";
        listaResumenCliente.innerHTML = "";

        if (carritoCliente.length === 0) {
            listaResumenCliente.innerHTML = '<p class="checkout-empty">Aun no has agregado productos.</p>';
        }

        let subtotal = 0;
        let totalItems = 0;

        carritoCliente.forEach(function (item, index) {
            subtotal += item.subtotal;
            totalItems += item.cantidad;
            const nombreSeguro = escaparHtmlCliente(item.nombre);
            listaResumenCliente.innerHTML +=
                '<div class="checkout-summary-item">' +
                    '<div>' +
                        '<div class="checkout-product-heading">' +
                            '<strong>' + nombreSeguro + '</strong>' +
                            '<button type="button" class="btn btn-outline-danger btn-sm checkout-remove-btn" onclick="quitarProductoCliente(' + index + ')" title="Quitar producto"><i class="bi bi-x-lg"></i></button>' +
                        '</div>' +
                        '<small>' + item.cantidad + ' x S/. ' + item.precio.toFixed(2) + '</small>' +
                    '</div>' +
                    '<div class="checkout-summary-actions">' +
                        '<div class="checkout-summary-qty">' +
                            '<button type="button" class="btn btn-outline-secondary btn-sm" onclick="restarCantidadCliente(' + index + ')" title="Disminuir cantidad"><i class="bi bi-dash"></i></button>' +
                            '<input type="number" class="form-control form-control-sm" min="1" max="' + item.stock + '" value="' + item.cantidad + '" onchange="cambiarCantidadCliente(' + index + ', this.value)" aria-label="Cantidad de ' + nombreSeguro + '">' +
                            '<button type="button" class="btn btn-outline-secondary btn-sm" onclick="sumarCantidadCliente(' + index + ')" title="Aumentar cantidad"><i class="bi bi-plus"></i></button>' +
                        '</div>' +
                        '<span>S/. ' + item.subtotal.toFixed(2) + '</span>' +
                    '</div>' +
                '</div>';
            inputsCompraCliente.innerHTML += '<input type="hidden" name="txtIdProducto" value="' + item.idProducto + '"><input type="hidden" name="txtCantidad" value="' + item.cantidad + '"><input type="hidden" name="txtPrecioUnitario" value="' + item.precio.toFixed(2) + '">';
        });

        const delivery = calcularDeliveryCliente();
        const igv = subtotal * 0.18;
        const total = subtotal + igv + delivery;

        document.getElementById("lblSubtotalCliente").innerText = subtotal.toFixed(2);
        document.getElementById("lblIgvCliente").innerText = igv.toFixed(2);
        document.getElementById("lblDeliveryCliente").innerText = delivery.toFixed(2);
        document.getElementById("lblTotalCliente").innerText = total.toFixed(2);
        lblItemsCliente.innerText = totalItems + " item(s)";
        btnConfirmarCompraCliente.disabled = carritoCliente.length === 0;
        btnCancelarCompraCliente.disabled = carritoCliente.length === 0;
    }

    function actualizarEntregaCliente() {
        const esDelivery = cmbTipoEntregaCliente.value === "Delivery";
        bloqueDeliveryCliente.classList.toggle("d-none", !esDelivery);

        if (esDelivery) {
            txtDireccionDeliveryCliente.setAttribute("required", "required");
            txtFechaEntregaProgramadaCliente.setAttribute("required", "required");
            cboFranjaHorariaCliente.setAttribute("required", "required");
            inicializarMapaDeliveryCliente();
            actualizarFranjasDeliveryCliente();
        } else {
            txtDireccionDeliveryCliente.removeAttribute("required");
            txtFechaEntregaProgramadaCliente.removeAttribute("required");
            cboFranjaHorariaCliente.removeAttribute("required");
            txtLatitudDeliveryCliente.value = "";
            txtLongitudDeliveryCliente.value = "";
            txtDistanciaDeliveryCliente.value = "";
            txtCostoDeliveryCliente.value = "0.00";
            txtFechaEntregaProgramadaCliente.value = "";
            cboFranjaHorariaCliente.value = "";
            if (alertaCoberturaCliente) {
                alertaCoberturaCliente.classList.add("d-none");
            }
            lblDistanciaMapaCliente.innerText = "Distancia: pendiente";
            lblCostoMapaCliente.innerText = "Delivery: S/. 0.00";
        }

        renderizarCompraCliente();
    }

    function validarCompraCliente() {
        if (carritoCliente.length === 0) {
            alert("Agrega al menos un producto.");
            return false;
        }

        for (let i = 0; i < carritoCliente.length; i++) {
            if (carritoCliente[i].cantidad < 1 || carritoCliente[i].cantidad > carritoCliente[i].stock) {
                alert("Revisa las cantidades del carrito.");
                return false;
            }
        }

        if (cmbTipoEntregaCliente.value === "Delivery") {
            if (!DELIVERY_ACTIVO) {
                alert("Delivery no se encuentra configurado actualmente.");
                return false;
            }

            if (!txtDireccionDeliveryCliente.value.trim()) {
                alert("Ingresa tu direccion de entrega.");
                return false;
            }

            if (!txtLatitudDeliveryCliente.value || !txtLongitudDeliveryCliente.value) {
                alert("Selecciona tu ubicacion de entrega en el mapa.");
                return false;
            }

            const distancia = parseFloat(txtDistanciaDeliveryCliente.value) || 0;

            if (distancia > DELIVERY_RADIO_MAXIMO) {
                alert("Tu ubicacion esta fuera de la zona de reparto. Maximo permitido: " + DELIVERY_RADIO_MAXIMO.toFixed(2) + " km.");
                return false;
            }

            if (!txtFechaEntregaProgramadaCliente.value) {
                alert("Selecciona la fecha de entrega.");
                return false;
            }

            if (!cboFranjaHorariaCliente.value) {
                alert("Selecciona una franja horaria.");
                return false;
            }

            if (!validarProgramacionDeliveryCliente(true)) {
                return false;
            }
        }

        return confirm("Deseas confirmar tu compra?");
    }

    if (cmbTipoEntregaCliente) {
        cmbTipoEntregaCliente.addEventListener("change", actualizarEntregaCliente);
    }

    if (txtFechaEntregaProgramadaCliente) {
        txtFechaEntregaProgramadaCliente.addEventListener("change", actualizarFranjasDeliveryCliente);
    }

    if (cboFranjaHorariaCliente) {
        cboFranjaHorariaCliente.addEventListener("change", function () {
            validarProgramacionDeliveryCliente(true);
        });
    }

</script>
</body>
</html>
