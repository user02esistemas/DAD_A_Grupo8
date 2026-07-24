<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.InventarioDTO"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="DTO.ProductoDTO"%>
<%
    request.setAttribute("tituloPagina", "Inventario");
    request.setAttribute("subtituloPagina", "Control de stock y almacén");
    request.setAttribute("menuActivo", "inventario");

    List<InventarioDTO> listaInventarioVista = (List<InventarioDTO>) request.getAttribute("lista");
    List<ProductoDTO> listaProductosVista = (List<ProductoDTO>) request.getAttribute("listaProductos");

    Map<Integer, String> mapaProductos = new HashMap<>();

    if (listaProductosVista != null) {
        for (ProductoDTO productoItem : listaProductosVista) {
            mapaProductos.put(productoItem.getIdProducto(), productoItem.getNombre());
        }
    }
    String buscarInventario = (String) request.getAttribute("buscar");

    if (buscarInventario == null) {
        buscarInventario = "";
    }

    int unidadesInventario = request.getAttribute("unidadesInventario") != null ? (Integer) request.getAttribute("unidadesInventario") : 0;
    int stockBajo = request.getAttribute("stockBajo") != null ? (Integer) request.getAttribute("stockBajo") : 0;
    int stockCritico = request.getAttribute("stockCritico") != null ? (Integer) request.getAttribute("stockCritico") : 0;
    int productosSinInventario = request.getAttribute("productosSinInventario") != null ? (Integer) request.getAttribute("productosSinInventario") : 0;
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Inventario - Negocios Romero</title>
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
                            <i class="bi bi-bar-chart"></i>
                        </div>

                        <div>
                            <h3>Control de Inventario</h3>
                            <p>Administre el stock actual, stock mínimo y ubicación de los productos.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%=request.getContextPath()%>/SrvCompraRegistrar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-bag-plus"></i> Registrar Compra
                        </a>

                        <a href="<%=request.getContextPath()%>/SrvMovimientoInventarioConsultar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-clipboard-data"></i> Kardex
                        </a>

                        <% if (productosSinInventario > 0) { %>
                            <a href="<%=request.getContextPath()%>/SrvInventarioRegistrar"
                               class="btn btn-primary">
                                <i class="bi bi-plus-circle"></i> Crear stock faltante
                            </a>
                        <% } %>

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
                    <div class="col-md-3">
                        <div class="data-card p-3 h-100">
                            <small class="text-muted fw-bold">UNIDADES EN STOCK</small>
                            <div class="fw-bold fs-4"><%=unidadesInventario%></div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="data-card p-3 h-100">
                            <small class="text-muted fw-bold">STOCK BAJO</small>
                            <div class="fw-bold fs-4"><%=stockBajo%></div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="data-card p-3 h-100">
                            <small class="text-muted fw-bold">STOCK CRITICO</small>
                            <div class="fw-bold fs-4"><%=stockCritico%></div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="data-card p-3 h-100">
                            <small class="text-muted fw-bold">SIN INVENTARIO</small>
                            <div class="fw-bold fs-4"><%=productosSinInventario%></div>
                        </div>
                    </div>
                </div>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvInventarioConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por ubicación..."
                                       value="<%=buscarInventario%>">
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
                            <h5>Listado de inventario</h5>
                            <span>
                                <% if (listaInventarioVista != null) { %>
                                    <%=listaInventarioVista.size()%> registro(s) encontrado(s)
                                <% } else { %>
                                    0 registros encontrados
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Producto</th>
                                    <th class="text-end">Stock Actual</th>
                                    <th class="text-end">Stock Mínimo</th>
                                    <th>Ubicación</th>
                                    <th>Estado</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaInventarioVista != null && !listaInventarioVista.isEmpty()) { %>

                                    <% for (InventarioDTO invItem : listaInventarioVista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=invItem.getIdInventario()%>
                                            </td>

                                            <td>
                                                <%
                                                String nombreProducto = mapaProductos.get(invItem.getIdProducto());

                                                if (nombreProducto == null) {
                                                    nombreProducto = "Producto ID " + invItem.getIdProducto();
                                                }
                                            %>

                                            <span class="status-pill status-info">
                                                <i class="bi bi-box-seam"></i>
                                                <%=nombreProducto%>
                                            </span>
                                            </td>

                                            <td class="text-end fw-bold text-dark">
                                                <%=invItem.getStockActual()%>
                                            </td>

                                            <td class="text-end">
                                                <%=invItem.getStockMinimo()%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-geo-alt"></i>
                                                    <%=invItem.getUbicacion() != null && !invItem.getUbicacion().trim().isEmpty()
                                                            ? invItem.getUbicacion()
                                                            : "Sin ubicación"%>
                                                </span>
                                            </td>

                                            <td>
                                                <% if (invItem.getStockActual() <= 0) { %>
                                                    <span class="status-pill status-inactive"><i class="bi bi-x-circle"></i> CRITICO</span>
                                                <% } else if (invItem.getStockActual() <= invItem.getStockMinimo()) { %>
                                                    <span class="status-pill status-warning"><i class="bi bi-exclamation-triangle"></i> BAJO</span>
                                                <% } else { %>
                                                    <span class="status-pill status-active"><i class="bi bi-check-circle"></i> OK</span>
                                                <% } %>
                                            </td>

                                            <td>
                                                <div class="action-buttons">

                                                    <a href="<%=request.getContextPath()%>/SrvInventarioEditar?id=<%=invItem.getIdInventario()%>"
                                                       class="btn btn-outline-warning btn-icon"
                                                       title="Editar inventario">
                                                        <i class="bi bi-pencil-square"></i>
                                                    </a>

                                                    <a href="<%=request.getContextPath()%>/SrvInventarioEliminar?id=<%=invItem.getIdInventario()%>"
                                                       class="btn btn-outline-danger btn-icon"
                                                       title="Eliminar inventario"
                                                       onclick="return confirmarEliminacion();">
                                                        <i class="bi bi-trash"></i>
                                                    </a>

                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="7">
                                            <div class="empty-state">
                                                <i class="bi bi-box"></i>
                                                <h5>No se encontraron registros de inventario</h5>
                                                <p class="mb-3">
                                                    No hay stock registrado o la búsqueda no obtuvo resultados.
                                                </p>

                                                <a href="<%=request.getContextPath()%>/SrvInventarioRegistrar"
                                                   class="btn btn-primary">
                                                    <i class="bi bi-plus-circle"></i> Registrar primer stock
                                                </a>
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
