<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.MovimientoInventarioDTO"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="DTO.ProductoDTO"%>
<%
    request.setAttribute("tituloPagina", "Movimientos de Inventario");
    request.setAttribute("subtituloPagina", "Kardex e historial de almacén");
    request.setAttribute("menuActivo", "inventario");

    List<MovimientoInventarioDTO> listaMovimientosVista = (List<MovimientoInventarioDTO>) request.getAttribute("lista");
    List<ProductoDTO> listaProductosVista = (List<ProductoDTO>) request.getAttribute("listaProductos");

    Map<Integer, String> mapaProductos = new HashMap<>();

    if (listaProductosVista != null) {
        for (ProductoDTO productoItem : listaProductosVista) {
            mapaProductos.put(productoItem.getIdProducto(), productoItem.getNombre());
        }
    }
    String buscarMovimiento = (String) request.getAttribute("buscar");

    if (buscarMovimiento == null) {
        buscarMovimiento = "";
    }

    int unidadesEntrada = 0;
    int unidadesSalida = 0;

    if (listaMovimientosVista != null) {
        for (MovimientoInventarioDTO movResumen : listaMovimientosVista) {
            if ("ENTRADA".equalsIgnoreCase(movResumen.getTipoMovimiento())) {
                unidadesEntrada += movResumen.getCantidad();
            } else if ("SALIDA".equalsIgnoreCase(movResumen.getTipoMovimiento())) {
                unidadesSalida += movResumen.getCantidad();
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Movimientos de Inventario - Negocios Romero</title>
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
                            <i class="bi bi-clipboard-data"></i>
                        </div>

                        <div>
                            <h3>Kardex de Movimientos</h3>
                            <p>Revise las entradas, salidas y motivos registrados en almacén.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%=request.getContextPath()%>/SrvCompraRegistrar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-bag-plus"></i> Nueva Compra
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvVentaRegistrar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-receipt"></i> Nueva Venta
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvInventarioConsultar"
                           class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-left"></i> Inventario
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

                <div class="row g-3 mb-4">
                    <div class="col-md-6">
                        <div class="data-card p-3 h-100">
                            <small class="text-muted fw-bold">ENTRADAS</small>
                            <div class="fw-bold fs-4 text-success"><%=unidadesEntrada%></div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="data-card p-3 h-100">
                            <small class="text-muted fw-bold">SALIDAS</small>
                            <div class="fw-bold fs-4 text-danger"><%=unidadesSalida%></div>
                        </div>
                    </div>
                </div>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvMovimientoInventarioConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Filtrar por tipo de movimiento: ENTRADA o SALIDA..."
                                       value="<%=buscarMovimiento%>">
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
                            <h5>Historial de movimientos</h5>
                            <span>
                                <% if (listaMovimientosVista != null) { %>
                                    <%=listaMovimientosVista.size()%> movimiento(s) encontrado(s)
                                <% } else { %>
                                    0 movimientos encontrados
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID Movimiento</th>
                                    <th>Tipo</th>
                                    <th class="text-end">Cantidad</th>
                                    <th>Motivo</th>
                                    <th>Fecha</th>
                                    <th>Producto</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaMovimientosVista != null && !listaMovimientosVista.isEmpty()) { %>

                                    <% for (MovimientoInventarioDTO movItem : listaMovimientosVista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=movItem.getIdMovimiento()%>
                                            </td>

                                            <td>
                                                <% if ("ENTRADA".equalsIgnoreCase(movItem.getTipoMovimiento())) { %>
                                                    <span class="status-pill status-active">
                                                        <i class="bi bi-arrow-down-circle"></i> ENTRADA
                                                    </span>
                                                <% } else if ("SALIDA".equalsIgnoreCase(movItem.getTipoMovimiento())) { %>
                                                    <span class="status-pill status-inactive">
                                                        <i class="bi bi-arrow-up-circle"></i> SALIDA
                                                    </span>
                                                <% } else { %>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-arrow-left-right"></i>
                                                        <%=movItem.getTipoMovimiento()%>
                                                    </span>
                                                <% } %>
                                            </td>

                                            <td class="text-end fw-bold">
                                                <%=movItem.getCantidad()%>
                                            </td>

                                            <td>
                                                <%=movItem.getMotivo() != null && !movItem.getMotivo().trim().isEmpty()
                                                        ? movItem.getMotivo()
                                                        : "Sin motivo"%>
                                            </td>

                                            <td>
                                                <%=movItem.getFecha()%>
                                            </td>

                                            <td>
                                                <%
                                                    String nombreProducto = mapaProductos.get(movItem.getIdProducto());

                                                    if (nombreProducto == null) {
                                                        nombreProducto = "Producto ID " + movItem.getIdProducto();
                                                    }
                                                %>

                                                <span class="status-pill status-info">
                                                    <i class="bi bi-box-seam"></i>
                                                    <%=nombreProducto%>
                                                </span>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="6">
                                            <div class="empty-state">
                                                <i class="bi bi-clipboard-x"></i>
                                                <h5>No se encontraron movimientos</h5>
                                                <p class="mb-0">
                                                    No hay movimientos registrados o la búsqueda no obtuvo resultados.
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

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>
