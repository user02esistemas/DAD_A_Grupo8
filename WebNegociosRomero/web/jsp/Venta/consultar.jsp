<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.net.URLEncoder"%>
<%@page import="DTO.VentaDTO"%>
<%@page import="DTO.ClienteDTO"%>
<%@page import="DTO.UsuarioDTO"%>

<%
    request.setAttribute("tituloPagina", "Ventas");
    request.setAttribute("subtituloPagina", "Historial y gestión de ventas");
    request.setAttribute("menuActivo", "ventas");

    List<VentaDTO> listaVentasVista = (List<VentaDTO>) request.getAttribute("listaVentas");
    List<ClienteDTO> listaClientesVista = (List<ClienteDTO>) request.getAttribute("listaClientes");
    List<UsuarioDTO> listaUsuariosVista = (List<UsuarioDTO>) request.getAttribute("listaUsuarios");

    String buscarVenta = (String) request.getAttribute("buscar");

    if (buscarVenta == null) {
        buscarVenta = "";
    }

    int paginaActual = request.getAttribute("paginaActual") != null ? (Integer) request.getAttribute("paginaActual") : 1;
    int totalPaginas = request.getAttribute("totalPaginas") != null ? (Integer) request.getAttribute("totalPaginas") : 1;
    int totalRegistros = request.getAttribute("totalRegistros") != null ? (Integer) request.getAttribute("totalRegistros") : (listaVentasVista != null ? listaVentasVista.size() : 0);
    String buscarUrl = URLEncoder.encode(buscarVenta, "UTF-8");

    Map<Integer, String> mapaClientes = new HashMap<>();
    Map<Integer, String> mapaUsuarios = new HashMap<>();

    if (listaClientesVista != null) {
        for (ClienteDTO c : listaClientesVista) {
            mapaClientes.put(c.getIdCliente(), c.getNombre());
        }
    }

    if (listaUsuariosVista != null) {
        for (UsuarioDTO u : listaUsuariosVista) {
            mapaUsuarios.put(u.getIdUsuario(), u.getUsername());
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Ventas - Negocios Romero</title>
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
                            <i class="bi bi-receipt"></i>
                        </div>

                        <div>
                            <h3>Historial de Ventas</h3>
                            <p>Consulte las ventas registradas, cliente, vendedor, total, stock descontado y detalle.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%=request.getContextPath()%>/SrvInventarioConsultar" class="btn btn-outline-primary">
                            <i class="bi bi-box-seam"></i> Inventario
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvMovimientoInventarioConsultar" class="btn btn-outline-primary">
                            <i class="bi bi-clipboard-data"></i> Kardex
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvVentaRegistrar" class="btn btn-primary">
                            <i class="bi bi-plus-circle"></i> Nueva Venta
                        </a>
                    </div>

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
                        Venta registrada correctamente.
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvVentaConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por serie, número, cliente o tipo de venta..."
                                       value="<%=buscarVenta%>">
                            </div>
                        </div>

                        <div class="col-lg-3 col-md-4 d-grid">
                            <button type="submit" class="btn btn-dark">
                                <i class="bi bi-search"></i> Buscar
                            </button>
                        </div>

                    </form>

                </div>

                <div class="data-card">

                    <div class="data-card-header">
                        <div>
                            <h5>Listado de ventas</h5>
                            <span>
                                <% if (listaVentasVista != null) { %>
                                    <%=totalRegistros%> venta(s) encontrada(s)
                                <% } else { %>
                                    0 ventas encontradas
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Comprobante</th>
                                    <th>Fecha</th>
                                    <th>Cliente</th>
                                    <th>Usuario</th>
                                    <th>Tipo Venta</th>
                                    <th>Estado</th>
                                    <th class="text-end">Total</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaVentasVista != null && !listaVentasVista.isEmpty()) { %>

                                    <% for (VentaDTO ventaItem : listaVentasVista) { %>

                                        <%
                                            String nombreCliente = mapaClientes.get(ventaItem.getIdCliente());
                                            String nombreUsuario = mapaUsuarios.get(ventaItem.getIdUsuario());

                                            if (nombreCliente == null) {
                                                nombreCliente = "Cliente ID " + ventaItem.getIdCliente();
                                            }

                                            if (nombreUsuario == null) {
                                                nombreUsuario = "Usuario ID " + ventaItem.getIdUsuario();
                                            }

                                            String estadoVenta = ventaItem.getEstadoVenta();

                                            if (estadoVenta == null || estadoVenta.trim().isEmpty()) {
                                                estadoVenta = "Registrada";
                                            }
                                        %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=ventaItem.getIdVenta()%>
                                            </td>

                                            <td class="fw-bold text-dark">
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-receipt-cutoff"></i>
                                                    <%=ventaItem.getSerieComprobante()%> - <%=ventaItem.getNumComprobante()%>
                                                </span>
                                            </td>

                                            <td>
                                                <%=ventaItem.getFecha()%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-person"></i>
                                                    <%=nombreCliente%>
                                                </span>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-person-badge"></i>
                                                    <%=nombreUsuario%>
                                                </span>
                                            </td>

                                            <td>
                                                <span class="status-pill status-active">
                                                    <i class="bi bi-shop"></i>
                                                    <%=ventaItem.getTipoVenta()%>
                                                </span>
                                            </td>

                                            <td>
                                                <span class="status-pill <%= "Anulada".equalsIgnoreCase(estadoVenta) ? "status-inactive" : "status-active" %>">
                                                    <i class="bi bi-check2-circle"></i>
                                                    <%=estadoVenta%>
                                                </span>
                                            </td>

                                            <td class="text-end fw-bold text-success">
                                                S/. <%=String.format("%.2f", ventaItem.getTotal())%>
                                            </td>

                                            <td>
                                                <div class="action-buttons">

                                                    <div class="action-buttons">

                                                        <a href="<%=request.getContextPath()%>/SrvVentaDetalle?idVenta=<%=ventaItem.getIdVenta()%>"
                                                           class="btn btn-outline-primary btn-icon"
                                                           title="Ver venta completa">
                                                            <i class="bi bi-eye"></i>
                                                        </a>

                                                        <a href="<%=request.getContextPath()%>/SrvVentaVoucher?idVenta=<%=ventaItem.getIdVenta()%>"
                                                           class="btn btn-outline-dark btn-icon"
                                                           title="Ver voucher">
                                                            <i class="bi bi-printer"></i>
                                                        </a>

                                                        <% if ("Delivery".equalsIgnoreCase(ventaItem.getTipoVenta())) { %>
                                                            <a href="<%=request.getContextPath()%>/SrvPedidoVerPorVenta?idVenta=<%=ventaItem.getIdVenta()%>"
                                                               class="btn btn-outline-info btn-icon"
                                                               title="Ver seguimiento delivery">
                                                                <i class="bi bi-truck-front"></i>
                                                            </a>
                                                        <% } %>

                                                    </div>

                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="9">
                                            <div class="empty-state">
                                                <i class="bi bi-receipt"></i>
                                                <h5>No se encontraron ventas</h5>
                                                <p class="mb-3">
                                                    No hay ventas registradas o la búsqueda no obtuvo resultados.
                                                </p>

                                                <a href="<%=request.getContextPath()%>/SrvVentaRegistrar"
                                                   class="btn btn-primary">
                                                    <i class="bi bi-plus-circle"></i> Registrar primera venta
                                                </a>
                                            </div>
                                        </td>
                                    </tr>

                                <% } %>

                            </tbody>

                        </table>

                    </div>

                    <% if (totalPaginas > 1) { %>
                        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mt-3">
                            <span class="text-muted small">Pagina <%=paginaActual%> de <%=totalPaginas%></span>
                            <div class="btn-group">
                                <a class="btn btn-outline-secondary <%=paginaActual <= 1 ? "disabled" : ""%>"
                                   href="<%=request.getContextPath()%>/SrvVentaConsultar?txtBuscar=<%=buscarUrl%>&pagina=<%=paginaActual - 1%>">
                                    <i class="bi bi-chevron-left"></i>
                                </a>
                                <a class="btn btn-outline-secondary <%=paginaActual >= totalPaginas ? "disabled" : ""%>"
                                   href="<%=request.getContextPath()%>/SrvVentaConsultar?txtBuscar=<%=buscarUrl%>&pagina=<%=paginaActual + 1%>">
                                    <i class="bi bi-chevron-right"></i>
                                </a>
                            </div>
                        </div>
                    <% } %>

                </div>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>
