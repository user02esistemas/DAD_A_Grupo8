<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String usuario = (String) session.getAttribute("usuario");
    Object rolObj = session.getAttribute("idRol");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp");
        return;
    }

    request.setAttribute("tituloPagina", "Panel Principal");
    request.setAttribute("subtituloPagina", "Bienvenido al sistema de gestión comercial");
    request.setAttribute("menuActivo", "dashboard");

    int idRol = 0;

    if (rolObj != null) {
        try {
            idRol = Integer.parseInt(rolObj.toString());
        } catch (Exception e) {
            idRol = 0;
        }
    }

    boolean esAdmin = idRol == 1;
    boolean esCajero = idRol == 2;
    boolean esRepartidor = idRol == 3;
    boolean esCliente = idRol == 4;

    int totalClientes = request.getAttribute("totalClientes") != null ? (Integer) request.getAttribute("totalClientes") : 0;
    int totalProductos = request.getAttribute("totalProductos") != null ? (Integer) request.getAttribute("totalProductos") : 0;
    int totalVentas = request.getAttribute("totalVentas") != null ? (Integer) request.getAttribute("totalVentas") : 0;
    int totalPagos = request.getAttribute("totalPagos") != null ? (Integer) request.getAttribute("totalPagos") : 0;
    int totalUsuarios = request.getAttribute("totalUsuarios") != null ? (Integer) request.getAttribute("totalUsuarios") : 0;
    int totalCompras = request.getAttribute("totalCompras") != null ? (Integer) request.getAttribute("totalCompras") : 0;
    int totalInventario = request.getAttribute("totalInventario") != null ? (Integer) request.getAttribute("totalInventario") : 0;
    int totalPedidos = request.getAttribute("totalPedidos") != null ? (Integer) request.getAttribute("totalPedidos") : 0;
    int unidadesInventario = request.getAttribute("unidadesInventario") != null ? (Integer) request.getAttribute("unidadesInventario") : 0;
    int stockBajo = request.getAttribute("stockBajo") != null ? (Integer) request.getAttribute("stockBajo") : 0;
    int stockCritico = request.getAttribute("stockCritico") != null ? (Integer) request.getAttribute("stockCritico") : 0;
    int productosSinInventario = request.getAttribute("productosSinInventario") != null ? (Integer) request.getAttribute("productosSinInventario") : 0;

    int pagosPendientes = request.getAttribute("pagosPendientes") != null ? (Integer) request.getAttribute("pagosPendientes") : 0;
    int pagosFallidos = request.getAttribute("pagosFallidos") != null ? (Integer) request.getAttribute("pagosFallidos") : 0;
    int pedidosPendientes = request.getAttribute("pedidosPendientes") != null ? (Integer) request.getAttribute("pedidosPendientes") : 0;
    int pedidosEnCamino = request.getAttribute("pedidosEnCamino") != null ? (Integer) request.getAttribute("pedidosEnCamino") : 0;
    int pedidosEntregados = request.getAttribute("pedidosEntregados") != null ? (Integer) request.getAttribute("pedidosEntregados") : 0;
    int notificacionesNoLeidas = request.getAttribute("notificacionesNoLeidas") != null ? (Integer) request.getAttribute("notificacionesNoLeidas") : 0;

    int deliveryActivo = pedidosPendientes + pedidosEnCamino;
    int alertasOperativas = pagosPendientes + pagosFallidos + pedidosPendientes + notificacionesNoLeidas + stockBajo + stockCritico + productosSinInventario;

    String estadoOperacion = "Estable";

    if (alertasOperativas > 0 && alertasOperativas <= 3) {
        estadoOperacion = "Con pendientes";
    } else if (alertasOperativas > 3) {
        estadoOperacion = "Requiere atención";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Dashboard - Negocios Romero</title>
</head>

<body>

<div class="app-layout">

    <%@ include file="/WEB-INF/jspf/sidebar.jspf" %>

    <main class="app-main">

        <%@ include file="/WEB-INF/jspf/topbar.jspf" %>

        <section class="app-content">

            <% if (request.getParameter("permiso") != null) { %>
                <div class="alert alert-warning alert-dismissible fade show" role="alert">
                    <i class="bi bi-shield-exclamation"></i>
                    No tiene permisos para acceder a ese módulo.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <% if (request.getAttribute("errorDashboard") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle"></i>
                    <strong>Error:</strong> <%=request.getAttribute("errorDashboard")%>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <div class="executive-hero">

                <div class="d-flex justify-content-between align-items-start flex-wrap gap-3">

                    <div>
                        <span class="operation-pill bg-light text-primary mb-3">
                            Estado: <%=estadoOperacion%>
                        </span>

                        <h2>Hola, <%=usuario%></h2>

                        <% if (esAdmin) { %>
                            <p>
                                Panel ejecutivo para supervisar la operación general del negocio:
                                compras a proveedores, inventario, ventas, pagos, delivery, usuarios y actividad del sistema.
                            </p>
                        <% } else if (esCajero) { %>
                            <p>
                                Panel operativo para revisar la atención comercial:
                                ventas en caja, clientes, consulta de stock y pagos fallidos.
                            </p>
                        <% } else if (esRepartidor) { %>
                            <p>
                                Panel de reparto para controlar pedidos activos,
                                entregas en curso y notificaciones pendientes.
                            </p>
                        <% } else if (esCliente) { %>
                            <p>
                                Panel personal para consultar tus compras, comprobantes
                                y el seguimiento de pedidos delivery.
                            </p>
                        <% } %>
                    </div>

                    <div>
                        <% if (esAdmin) { %>
                            <a href="<%=request.getContextPath()%>/SrvReporteConsultar" class="btn btn-light fw-bold me-2">
                                <i class="bi bi-file-earmark-text"></i> Reportes
                            </a>

                            <a href="<%=request.getContextPath()%>/SrvAuditoriaConsultar" class="btn btn-outline-light fw-bold">
                                <i class="bi bi-clipboard-data"></i> Auditoría
                            </a>
                        <% } else if (esCajero) { %>
                            <a href="<%=request.getContextPath()%>/SrvVentaRegistrar" class="btn btn-light fw-bold me-2">
                                <i class="bi bi-receipt"></i> Nueva venta
                            </a>

                            <a href="<%=request.getContextPath()%>/SrvVentaConsultar" class="btn btn-outline-light fw-bold">
                                <i class="bi bi-list-check"></i> Ver ventas
                            </a>
                        <% } else if (esRepartidor) { %>
                            <a href="<%=request.getContextPath()%>/SrvPedidoConsultar" class="btn btn-light fw-bold me-2">
                                <i class="bi bi-truck-front"></i> Pedidos
                            </a>

                            <a href="<%=request.getContextPath()%>/SrvNotificacionConsultar" class="btn btn-outline-light fw-bold">
                                <i class="bi bi-bell"></i> Alertas
                            </a>
                        <% } else if (esCliente) { %>
                            <a href="<%=request.getContextPath()%>/SrvClienteComprar" class="btn btn-light fw-bold me-2">
                                <i class="bi bi-basket2"></i> Comprar
                            </a>

                            <a href="<%=request.getContextPath()%>/SrvClienteMisCompras" class="btn btn-light fw-bold me-2">
                                <i class="bi bi-bag-check"></i> Mis compras
                            </a>

                            <a href="<%=request.getContextPath()%>/SrvClienteMisPedidos" class="btn btn-outline-light fw-bold">
                                <i class="bi bi-truck-front"></i> Mis pedidos
                            </a>
                        <% } %>
                    </div>

                </div>

            </div>

            <% if (esAdmin) { %>
                <div class="data-card mb-4">
                    <div class="data-card-header">
                        <div>
                            <h5>Abastecimiento e inventario</h5>
                            <span>Las compras registran entradas; el inventario muestra el stock disponible.</span>
                        </div>
                        <div class="d-flex flex-wrap gap-2">
                            <a href="<%=request.getContextPath()%>/SrvCompraRegistrar" class="btn btn-primary btn-sm">
                                <i class="bi bi-bag-plus"></i> Nueva compra
                            </a>
                            <a href="<%=request.getContextPath()%>/SrvProductoRegistrar" class="btn btn-outline-primary btn-sm">
                                <i class="bi bi-plus-circle"></i> Nuevo producto
                            </a>
                            <a href="<%=request.getContextPath()%>/SrvInventarioConsultar" class="btn btn-outline-primary btn-sm">
                                <i class="bi bi-boxes"></i> Ver inventario
                            </a>
                            <a href="<%=request.getContextPath()%>/SrvMovimientoInventarioConsultar" class="btn btn-outline-dark btn-sm">
                                <i class="bi bi-clipboard-data"></i> Kardex
                            </a>
                        </div>
                    </div>

                    <div class="p-4">
                        <div class="row g-3 mb-3">
                            <div class="col-md-4">
                                <div class="border rounded-3 p-3 h-100">
                                    <small class="text-muted fw-bold">1. CATALOGO</small>
                                    <div class="fw-bold">Registrar producto</div>
                                    <span class="text-muted">Crea codigo, nombre, precios, marca, unidad y stock inicial.</span>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="border rounded-3 p-3 h-100">
                                    <small class="text-muted fw-bold">2. ABASTECIMIENTO</small>
                                    <div class="fw-bold">Registrar compra</div>
                                    <span class="text-muted">Ingresa mercaderia del proveedor y aumenta el inventario.</span>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="border rounded-3 p-3 h-100">
                                    <small class="text-muted fw-bold">3. CONTROL</small>
                                    <div class="fw-bold">Inventario y kardex</div>
                                    <span class="text-muted">Consulta stock, alertas y movimientos de entrada o salida.</span>
                                </div>
                            </div>
                        </div>

                        <div class="row g-3">
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">COMPRAS</small>
                                    <div class="fw-bold fs-4"><%=totalCompras%></div>
                                    <span class="text-muted">documentos de abastecimiento</span>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">PRODUCTOS CON STOCK</small>
                                    <div class="fw-bold fs-4"><%=totalInventario%></div>
                                    <span class="text-muted">registros en inventario</span>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">UNIDADES DISPONIBLES</small>
                                    <div class="fw-bold fs-4"><%=unidadesInventario%></div>
                                    <span class="text-muted">stock total acumulado</span>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">ALERTAS DE STOCK</small>
                                    <div class="fw-bold fs-4"><%=stockCritico + stockBajo + productosSinInventario%></div>
                                    <span class="text-muted"><%=stockCritico%> critico(s), <%=stockBajo%> bajo(s), <%=productosSinInventario%> sin stock inicial</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            <% } %>

            <% if (esCajero) { %>
                <div class="data-card mb-4">
                    <div class="data-card-header">
                        <div>
                            <h5>Caja rápida</h5>
                            <span>Atiende ventas presenciales, valida stock y revisa pagos que no se procesaron.</span>
                        </div>
                        <div class="d-flex flex-wrap gap-2">
                            <a href="<%=request.getContextPath()%>/SrvVentaRegistrar" class="btn btn-primary btn-sm">
                                <i class="bi bi-receipt"></i> Nueva venta
                            </a>
                            <a href="<%=request.getContextPath()%>/SrvClienteConsultar" class="btn btn-outline-primary btn-sm">
                                <i class="bi bi-people"></i> Clientes de caja
                            </a>
                            <a href="<%=request.getContextPath()%>/SrvProductoConsultar" class="btn btn-outline-dark btn-sm">
                                <i class="bi bi-search"></i> Consultar stock
                            </a>
                        </div>
                    </div>

                    <div class="p-4">
                        <div class="row g-3">
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">VENTAS EN CAJA</small>
                                    <div class="fw-bold fs-4"><%=totalVentas%></div>
                                    <span class="text-muted">operaciones registradas</span>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">CLIENTES DE CAJA</small>
                                    <div class="fw-bold fs-4"><%=totalClientes%></div>
                                    <span class="text-muted">para venta y comprobante</span>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">PRODUCTOS</small>
                                    <div class="fw-bold fs-4"><%=totalProductos%></div>
                                    <span class="text-muted">disponibles para consulta</span>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">PAGOS FALLIDOS</small>
                                    <div class="fw-bold fs-4"><%=pagosFallidos%></div>
                                    <span class="text-muted">requieren revisión en caja</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            <% } %>

            <% if (esRepartidor) { %>
                <div class="data-card mb-4">
                    <div class="data-card-header">
                        <div>
                            <h5>Ruta de reparto</h5>
                            <span>Resumen de tus pedidos asignados y entregas activas.</span>
                        </div>
                        <div class="d-flex flex-wrap gap-2">
                            <a href="<%=request.getContextPath()%>/SrvPedidoConsultar" class="btn btn-primary btn-sm">
                                <i class="bi bi-truck-front"></i> Ver pedidos
                            </a>
                            <a href="<%=request.getContextPath()%>/SrvNotificacionConsultar" class="btn btn-outline-primary btn-sm">
                                <i class="bi bi-bell"></i> Notificaciones
                            </a>
                        </div>
                    </div>

                    <div class="p-4">
                        <div class="row g-3">
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">ASIGNADOS</small>
                                    <div class="fw-bold fs-4"><%=pedidosPendientes%></div>
                                    <span class="text-muted">por aceptar o preparar salida</span>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">EN CAMINO</small>
                                    <div class="fw-bold fs-4"><%=pedidosEnCamino%></div>
                                    <span class="text-muted">entregas que estan en ruta</span>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">ENTREGADOS</small>
                                    <div class="fw-bold fs-4"><%=pedidosEntregados%></div>
                                    <span class="text-muted">pedidos cerrados correctamente</span>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="border rounded-3 p-3 bg-light h-100">
                                    <small class="text-muted fw-bold">ALERTAS</small>
                                    <div class="fw-bold fs-4"><%=notificacionesNoLeidas%></div>
                                    <span class="text-muted">notificaciones pendientes</span>
                                </div>
                            </div>
                        </div>

                        <div class="row g-3 mt-1">
                            <div class="col-lg-8">
                                <div class="border rounded-3 p-3 h-100">
                                    <div class="d-flex align-items-center justify-content-between flex-wrap gap-2 mb-3">
                                        <div>
                                            <h6 class="fw-bold mb-1">Estado de trabajo</h6>
                                            <span class="text-muted">Prioriza pedidos asignados y confirma cada entrega desde tu panel.</span>
                                        </div>
                                        <span class="status-pill <%=deliveryActivo > 0 ? "status-warning" : "status-active"%>">
                                            <i class="bi bi-activity"></i>
                                            <%=deliveryActivo > 0 ? deliveryActivo + " activo(s)" : "Sin entregas activas"%>
                                        </span>
                                    </div>

                                    <div class="progress" style="height: 10px;">
                                        <div class="progress-bar bg-warning" style="width: <%=totalPedidos > 0 ? (pedidosPendientes * 100 / totalPedidos) : 0%>%"></div>
                                        <div class="progress-bar bg-primary" style="width: <%=totalPedidos > 0 ? (pedidosEnCamino * 100 / totalPedidos) : 0%>%"></div>
                                        <div class="progress-bar bg-success" style="width: <%=totalPedidos > 0 ? (pedidosEntregados * 100 / totalPedidos) : 0%>%"></div>
                                    </div>

                                    <div class="d-flex flex-wrap gap-3 mt-3 text-muted">
                                        <span><i class="bi bi-square-fill text-warning"></i> Asignados</span>
                                        <span><i class="bi bi-square-fill text-primary"></i> En camino</span>
                                        <span><i class="bi bi-square-fill text-success"></i> Entregados</span>
                                    </div>
                                </div>
                            </div>

                            <div class="col-lg-4">
                                <div class="border rounded-3 p-3 h-100 bg-light">
                                    <h6 class="fw-bold mb-3">Acciones rapidas</h6>
                                    <div class="d-grid gap-2">
                                        <a href="<%=request.getContextPath()%>/SrvPedidoConsultar" class="btn btn-dark">
                                            <i class="bi bi-send-check"></i> Atender reparto
                                        </a>
                                        <a href="<%=request.getContextPath()%>/SrvNotificacionConsultar" class="btn btn-outline-dark">
                                            <i class="bi bi-bell"></i> Revisar avisos
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            <% } %>

            <div class="row g-4">

                <div class="col-xl-8">

                    <div class="executive-panel">

                        <div class="executive-panel-header">
                            <div>
                                <h5>Panorama operativo</h5>
                                <small>Lectura general de la actividad según el perfil actual</small>
                            </div>
                        </div>

                        <div class="executive-panel-body">
                            <div class="chart-area">
                                <canvas id="graficoOperacion"></canvas>
                            </div>
                        </div>

                    </div>

                </div>

                <div class="col-xl-4">

                    <div class="executive-panel">

                        <div class="executive-panel-header">
                            <div>
                                <h5>Prioridades del día</h5>
                                <small>Aspectos que requieren atención</small>
                            </div>
                        </div>

                        <div class="executive-panel-body">

                            <div class="priority-list">

                                <% if (esAdmin || esCajero) { %>

                                    <% if (pagosFallidos > 0) { %>
                                        <div class="priority-item urgent">
                                            <div class="priority-icon">
                                                <i class="bi bi-credit-card-2-front"></i>
                                            </div>

                                            <div class="priority-content">
                                                <strong>Pagos fallidos</strong>
                                                <span>
                                                    Existen <%=pagosFallidos%> pago(s) que no se procesaron correctamente.
                                                </span>
                                            </div>
                                        </div>
                                    <% } else { %>
                                        <div class="priority-item ok">
                                            <div class="priority-icon">
                                                <i class="bi bi-check-circle"></i>
                                            </div>

                                            <div class="priority-content">
                                                <strong>Pagos al día</strong>
                                                <span>
                                                    No hay pagos fallidos registrados.
                                                </span>
                                            </div>
                                        </div>
                                    <% } %>

                                    <% if (totalProductos <= 5) { %>
                                        <div class="priority-item warning">
                                            <div class="priority-icon">
                                                <i class="bi bi-box-seam"></i>
                                            </div>

                                            <div class="priority-content">
                                                <strong>Catálogo limitado</strong>
                                                <span>
                                                    Hay pocos productos registrados. Conviene revisar el catálogo.
                                                </span>
                                            </div>
                                        </div>
                                    <% } %>

                                    <% if (stockCritico > 0) { %>
                                        <div class="priority-item urgent">
                                            <div class="priority-icon">
                                                <i class="bi bi-exclamation-octagon"></i>
                                            </div>
                                            <div class="priority-content">
                                                <strong>Stock critico</strong>
                                                <span><%=stockCritico%> producto(s) estan sin stock. Registra una compra o ajusta inventario.</span>
                                            </div>
                                        </div>
                                    <% } %>

                                    <% if (stockBajo > 0) { %>
                                        <div class="priority-item warning">
                                            <div class="priority-icon">
                                                <i class="bi bi-box-arrow-down"></i>
                                            </div>
                                            <div class="priority-content">
                                                <strong>Stock bajo</strong>
                                                <span><%=stockBajo%> producto(s) estan en o por debajo del minimo.</span>
                                            </div>
                                        </div>
                                    <% } %>

                                    <% if (productosSinInventario > 0) { %>
                                        <div class="priority-item warning">
                                            <div class="priority-icon">
                                                <i class="bi bi-box"></i>
                                            </div>
                                            <div class="priority-content">
                                                <strong>Productos sin inventario</strong>
                                                <span><%=productosSinInventario%> producto(s) no tienen registro de stock inicial.</span>
                                            </div>
                                        </div>
                                    <% } %>

                                    <% if (totalVentas == 0) { %>
                                        <div class="priority-item warning">
                                            <div class="priority-icon">
                                                <i class="bi bi-receipt"></i>
                                            </div>

                                            <div class="priority-content">
                                                <strong>Sin ventas recientes</strong>
                                                <span>
                                                    Aún no se observan ventas registradas en el sistema.
                                                </span>
                                            </div>
                                        </div>
                                    <% } %>

                                <% } %>

                                <% if (esAdmin || esRepartidor || esCliente) { %>

                                    <% if (pedidosPendientes > 0) { %>
                                        <div class="priority-item urgent">
                                            <div class="priority-icon">
                                                <i class="bi bi-truck-front"></i>
                                            </div>

                                            <div class="priority-content">
                                                <strong>Pedidos pendientes</strong>
                                                <span>
                                                    Hay <%=pedidosPendientes%> pedidos esperando gestión.
                                                </span>
                                            </div>
                                        </div>
                                    <% } %>

                                    <% if (pedidosEnCamino > 0) { %>
                                        <div class="priority-item warning">
                                            <div class="priority-icon">
                                                <i class="bi bi-send-check"></i>
                                            </div>

                                            <div class="priority-content">
                                                <strong>Entregas en camino</strong>
                                                <span>
                                                    <%=pedidosEnCamino%> pedidos se encuentran actualmente en reparto.
                                                </span>
                                            </div>
                                        </div>
                                    <% } %>

                                    <% if (!esCliente && notificacionesNoLeidas > 0) { %>
                                        <div class="priority-item warning">
                                            <div class="priority-icon">
                                                <i class="bi bi-bell"></i>
                                            </div>

                                            <div class="priority-content">
                                                <strong>Notificaciones sin leer</strong>
                                                <span>
                                                    Tienes <%=notificacionesNoLeidas%> notificaciones pendientes.
                                                </span>
                                            </div>
                                        </div>
                                    <% } %>

                                <% } %>

                                <% if (alertasOperativas == 0) { %>
                                    <div class="priority-item ok">
                                        <div class="priority-icon">
                                            <i class="bi bi-shield-check"></i>
                                        </div>

                                        <div class="priority-content">
                                            <strong>Operación estable</strong>
                                            <span>
                                                No se detectan pendientes importantes en este momento.
                                            </span>
                                        </div>
                                    </div>
                                <% } %>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
    const graficoOperacion = document.getElementById('graficoOperacion');

    if (graficoOperacion) {

        <% if (esAdmin) { %>

            new Chart(graficoOperacion, {
                type: 'bar',
                data: {
                    labels: [
                        'Ventas',
                        'Compras',
                        'Unidades stock',
                        'Alertas stock',
                        'Delivery activo',
                        'Pagos fallidos'
                    ],
                    datasets: [{
                        data: [
                            <%=totalVentas%>,
                            <%=totalCompras%>,
                            <%=unidadesInventario%>,
                            <%=stockCritico + stockBajo + productosSinInventario%>,
                            <%=deliveryActivo%>,
                            <%=pagosFallidos%>
                        ],
                        backgroundColor: [
                            'rgba(37, 99, 235, 0.85)',
                            'rgba(22, 163, 74, 0.85)',
                            'rgba(245, 158, 11, 0.85)',
                            'rgba(220, 38, 38, 0.85)',
                            'rgba(124, 58, 237, 0.85)',
                            'rgba(14, 165, 233, 0.85)'
                        ],
                        borderRadius: 12,
                        barThickness: 34
                    }]
                },
                options: {
                    indexAxis: 'y',
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false
                        },
                        tooltip: {
                            backgroundColor: '#111827',
                            padding: 12,
                            cornerRadius: 10
                        }
                    },
                    scales: {
                        x: {
                            beginAtZero: true,
                            ticks: {
                                precision: 0,
                                color: '#64748b',
                                font: {
                                    weight: '600'
                                }
                            },
                            grid: {
                                color: 'rgba(148, 163, 184, 0.18)'
                            }
                        },
                        y: {
                            ticks: {
                                color: '#111827',
                                font: {
                                    weight: '700'
                                }
                            },
                            grid: {
                                display: false
                            }
                        }
                    }
                }
            });

        <% } else if (esCajero) { %>

            new Chart(graficoOperacion, {
                type: 'bar',
                data: {
                    labels: [
                        'Clientes',
                        'Productos',
                        'Ventas',
                        'Pagos fallidos'
                    ],
                    datasets: [{
                        data: [
                            <%=totalClientes%>,
                            <%=totalProductos%>,
                            <%=totalVentas%>,
                            <%=pagosFallidos%>
                        ],
                        backgroundColor: [
                            'rgba(37, 99, 235, 0.85)',
                            'rgba(14, 165, 233, 0.85)',
                            'rgba(22, 163, 74, 0.85)',
                            'rgba(220, 38, 38, 0.85)'
                        ],
                        borderRadius: 12,
                        barThickness: 34
                    }]
                },
                options: {
                    indexAxis: 'y',
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false
                        },
                        tooltip: {
                            backgroundColor: '#111827',
                            padding: 12,
                            cornerRadius: 10
                        }
                    },
                    scales: {
                        x: {
                            beginAtZero: true,
                            ticks: {
                                precision: 0,
                                color: '#64748b',
                                font: {
                                    weight: '600'
                                }
                            },
                            grid: {
                                color: 'rgba(148, 163, 184, 0.18)'
                            }
                        },
                        y: {
                            ticks: {
                                color: '#111827',
                                font: {
                                    weight: '700'
                                }
                            },
                            grid: {
                                display: false
                            }
                        }
                    }
                }
            });

        <% } else if (esRepartidor || esCliente) { %>

            new Chart(graficoOperacion, {
                type: 'bar',
                data: {
                    labels: [
                        'Pedidos pendientes',
                        'En camino',
                        'Entregados',
                        '<%= esCliente ? "Compras" : "No leídas" %>'
                    ],
                    datasets: [{
                        data: [
                            <%=pedidosPendientes%>,
                            <%=pedidosEnCamino%>,
                            <%=pedidosEntregados%>,
                            <%= esCliente ? totalVentas : notificacionesNoLeidas %>
                        ],
                        backgroundColor: [
                            'rgba(245, 158, 11, 0.85)',
                            'rgba(37, 99, 235, 0.85)',
                            'rgba(22, 163, 74, 0.85)',
                            'rgba(220, 38, 38, 0.85)'
                        ],
                        borderRadius: 12,
                        barThickness: 34
                    }]
                },
                options: {
                    indexAxis: 'y',
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false
                        },
                        tooltip: {
                            backgroundColor: '#111827',
                            padding: 12,
                            cornerRadius: 10
                        }
                    },
                    scales: {
                        x: {
                            beginAtZero: true,
                            ticks: {
                                precision: 0,
                                color: '#64748b',
                                font: {
                                    weight: '600'
                                }
                            },
                            grid: {
                                color: 'rgba(148, 163, 184, 0.18)'
                            }
                        },
                        y: {
                            ticks: {
                                color: '#111827',
                                font: {
                                    weight: '700'
                                }
                            },
                            grid: {
                                display: false
                            }
                        }
                    }
                }
            });

        <% } %>
    }
</script>

</body>
</html>
