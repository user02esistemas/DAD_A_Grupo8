<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.ProductoDTO"%>
<%@page import="DTO.CategoriaDTO"%>
<%@page import="DTO.MarcaDTO"%>
<%@page import="DTO.UnidadMedidaDTO"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.net.URLEncoder"%>
<%
    request.setAttribute("tituloPagina", "Productos");
    request.setAttribute("subtituloPagina", "Gestión del catálogo comercial");
    request.setAttribute("menuActivo", "productos");

    List<ProductoDTO> lista = (List<ProductoDTO>) request.getAttribute("listaProductos");
    int idRolVista = 0;

    try {
        Object rolObjVista = session.getAttribute("idRol");
        if (rolObjVista != null) {
            idRolVista = Integer.parseInt(rolObjVista.toString());
        }
    } catch (Exception e) {
        idRolVista = 0;
    }

    boolean esAdminVista = idRolVista == 1;
    List<CategoriaDTO> listaCategorias = (List<CategoriaDTO>) request.getAttribute("listaCategorias");
    List<MarcaDTO> listaMarcas = (List<MarcaDTO>) request.getAttribute("listaMarcas");
    List<UnidadMedidaDTO> listaUnidades = (List<UnidadMedidaDTO>) request.getAttribute("listaUnidades");

    Map<Integer, String> mapaCategorias = new HashMap<>();
    Map<Integer, String> mapaMarcas = new HashMap<>();
    Map<Integer, String> mapaUnidades = new HashMap<>();

    if (listaCategorias != null) {
        for (CategoriaDTO c : listaCategorias) {
            mapaCategorias.put(c.getIdCategoria(), c.getNombre());
        }
    }

    if (listaMarcas != null) {
        for (MarcaDTO m : listaMarcas) {
            mapaMarcas.put(m.getIdMarca(), m.getNombre());
        }
    }

    if (listaUnidades != null) {
        for (UnidadMedidaDTO u : listaUnidades) {
            mapaUnidades.put(
                u.getIdUnidad(),
                u.getNombre() + " (" + u.getAbreviatura() + ")"
            );
        }
    }
    String buscar = (String) request.getAttribute("buscar");

    if (buscar == null) {
        buscar = "";
    }

    int paginaActual = request.getAttribute("paginaActual") != null ? (Integer) request.getAttribute("paginaActual") : 1;
    int totalPaginas = request.getAttribute("totalPaginas") != null ? (Integer) request.getAttribute("totalPaginas") : 1;
    int totalRegistros = request.getAttribute("totalRegistros") != null ? (Integer) request.getAttribute("totalRegistros") : (lista != null ? lista.size() : 0);
    String buscarUrl = URLEncoder.encode(buscar, "UTF-8");
    
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Productos - Negocios Romero</title>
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
                            <i class="bi bi-box-seam"></i>
                        </div>

                        <div>
                            <h3>Mantenimiento de Productos</h3>
                            <p>Administre productos, precios, estado, marca, unidad y categoría.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">

                        <% if (esAdminVista) { %>

                        <a href="<%=request.getContextPath()%>/SrvMarcaConsultar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-bookmark"></i> Marcas
                        </a>

                        <a href="<%=request.getContextPath()%>/SrvUnidadMedidaConsultar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-rulers"></i> Unidades
                        </a>

                        <a href="<%=request.getContextPath()%>/SrvProductoRegistrar"
                           class="btn btn-primary">
                            <i class="bi bi-plus-circle"></i> Nuevo Producto
                        </a>

                    <% } %>
                    </div>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%= request.getAttribute("error") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvProductoConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar producto por código, nombre o descripción..."
                                       value="<%=buscar%>">
                            </div>
                        </div>

                        <div class="col-lg-3 col-md-4 d-grid">
                            <button type="submit" class="btn btn-dark">
                                <i class="bi bi-funnel"></i> Filtrar
                            </button>
                        </div>

                    </form>

                </div>

                <div class="data-card">

                    <div class="data-card-header">
                        <div>
                            <h5>Listado de productos</h5>
                            <span>
                                <% if (lista != null) { %>
                                    <%=totalRegistros%> producto(s) encontrado(s)
                                <% } else { %>
                                    0 productos encontrados
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Código</th>
                                    <th>Producto</th>
                                    <th class="text-end">Costo ref.</th>
                                    <th class="text-end">Precio venta</th>
                                    <th>Estado</th>
                                    <th>Categoría</th>
                                    <th>Marca</th>
                                    <th>Unidad</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (lista != null && !lista.isEmpty()) { %>

                                    <% for (ProductoDTO p : lista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=p.getIdProducto()%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-upc-scan"></i>
                                                    <%=p.getCodigo()%>
                                                </span>
                                            </td>

                                            <td>
                                                <div class="fw-bold text-dark">
                                                    <%=p.getNombre()%>
                                                </div>

                                                <small class="text-muted">
                                                    <%=p.getDescripcion() != null && !p.getDescripcion().trim().isEmpty() ? p.getDescripcion() : "Sin descripción"%>
                                                </small>
                                            </td>

                                            <td class="text-end">
                                                S/. <%=String.format("%.2f", p.getPrecioCompra())%>
                                            </td>

                                            <td class="text-end fw-bold text-success">
                                                S/. <%=String.format("%.2f", p.getPrecioVenta())%>
                                            </td>

                                            <td>
                                                <% if (p.isActivo()) { %>
                                                    <span class="status-pill status-active">
                                                        <i class="bi bi-check-circle"></i> Activo
                                                    </span>
                                                <% } else { %>
                                                    <span class="status-pill status-inactive">
                                                        <i class="bi bi-x-circle"></i> Inactivo
                                                    </span>
                                                <% } %>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-folder"></i>
                                                    <%= mapaCategorias.get(p.getIdCategoria()) != null ? mapaCategorias.get(p.getIdCategoria()) : "Sin categoría" %>
                                                </span>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-tag"></i>
                                                        <%= mapaMarcas.get(p.getIdMarca()) != null ? mapaMarcas.get(p.getIdMarca()) : "Sin marca" %>
                                                </span>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-rulers"></i>
                                                        <%= mapaUnidades.get(p.getIdUnidad()) != null ? mapaUnidades.get(p.getIdUnidad()) : "Sin unidad" %>
                                                </span>
                                            </td>

                                            <td>
                                                <% if (esAdminVista) { %>

                                                    <div class="action-buttons">

                                                        <a href="<%=request.getContextPath()%>/SrvProductoEditar?id=<%=p.getIdProducto()%>"
                                                           class="btn btn-outline-warning btn-icon"
                                                           title="Editar producto">
                                                            <i class="bi bi-pencil-square"></i>
                                                        </a>

                                                        <a href="<%=request.getContextPath()%>/SrvProductoEliminar?id=<%=p.getIdProducto()%>"
                                                           class="btn btn-outline-danger btn-icon"
                                                           title="Eliminar producto"
                                                           onclick="return confirmarEliminacion();">
                                                            <i class="bi bi-trash"></i>
                                                        </a>

                                                    </div>

                                                <% } else { %>

                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-eye"></i> Solo lectura
                                                    </span>

                                                <% } %>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="10">
                                            <div class="empty-state">
                                                <i class="bi bi-box-seam"></i>

                                                <h5>No se encontraron productos</h5>

                                                <p class="mb-3">
                                                    No hay productos registrados o la búsqueda no obtuvo resultados.
                                                </p>

                                                <a href="<%=request.getContextPath()%>/SrvProductoRegistrar"
                                                   class="btn btn-primary">
                                                    <i class="bi bi-plus-circle"></i> Registrar primer producto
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
                                   href="<%=request.getContextPath()%>/SrvProductoConsultar?txtBuscar=<%=buscarUrl%>&pagina=<%=paginaActual - 1%>">
                                    <i class="bi bi-chevron-left"></i>
                                </a>
                                <a class="btn btn-outline-secondary <%=paginaActual >= totalPaginas ? "disabled" : ""%>"
                                   href="<%=request.getContextPath()%>/SrvProductoConsultar?txtBuscar=<%=buscarUrl%>&pagina=<%=paginaActual + 1%>">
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
