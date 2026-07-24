<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.CategoriaDTO"%>

<%
    request.setAttribute("tituloPagina", "Categorías");
    request.setAttribute("subtituloPagina", "Gestión de categorías de productos");
    request.setAttribute("menuActivo", "categorias");

    List<CategoriaDTO> listaCategoriasVista = (List<CategoriaDTO>) request.getAttribute("listaCategorias");

    String buscarCategoria = "";

    if (request.getAttribute("buscar") != null) {
        buscarCategoria = request.getAttribute("buscar").toString();
    } else if (request.getAttribute("valorBusqueda") != null) {
        buscarCategoria = request.getAttribute("valorBusqueda").toString();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Categorías - Negocios Romero</title>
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
                            <i class="bi bi-tags"></i>
                        </div>

                        <div>
                            <h3>Mantenimiento de Categorías</h3>
                            <p>Administre las categorías utilizadas para clasificar los productos.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvCategoriaRegistrar" class="btn btn-primary">
                        <i class="bi bi-plus-circle"></i> Nueva Categoría
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%=request.getAttribute("error")%>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvCategoriaConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por nombre o descripción..."
                                       value="<%=buscarCategoria%>">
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
                            <h5>Listado de categorías</h5>
                            <span>
                                <% if (listaCategoriasVista != null) { %>
                                    <%=listaCategoriasVista.size()%> categoría(s) encontrada(s)
                                <% } else { %>
                                    0 categorías encontradas
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Nombre de categoría</th>
                                    <th>Descripción</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaCategoriasVista != null && !listaCategoriasVista.isEmpty()) { %>

                                    <% for (CategoriaDTO cat : listaCategoriasVista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=cat.getIdCategoria()%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-folder"></i>
                                                    <%=cat.getNombre()%>
                                                </span>
                                            </td>

                                            <td>
                                                <%=cat.getDescripcion() != null && !cat.getDescripcion().trim().isEmpty()
                                                        ? cat.getDescripcion()
                                                        : "Sin descripción"%>
                                            </td>

                                            <td>
                                                <div class="action-buttons">

                                                    <a href="<%=request.getContextPath()%>/SrvCategoriaEditar?id=<%=cat.getIdCategoria()%>"
                                                       class="btn btn-outline-warning btn-icon"
                                                       title="Editar categoría">
                                                        <i class="bi bi-pencil-square"></i>
                                                    </a>

                                                    <a href="<%=request.getContextPath()%>/SrvCategoriaEliminar?id=<%=cat.getIdCategoria()%>"
                                                       class="btn btn-outline-danger btn-icon"
                                                       title="Eliminar categoría"
                                                       onclick="return confirm('¿Está seguro de eliminar la categoría: <%=cat.getNombre()%>?');">
                                                        <i class="bi bi-trash"></i>
                                                    </a>

                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="4">
                                            <div class="empty-state">
                                                <i class="bi bi-folder-x"></i>
                                                <h5>No se encontraron categorías</h5>
                                                <p class="mb-3">
                                                    No hay categorías registradas o la búsqueda no obtuvo resultados.
                                                </p>

                                                <a href="<%=request.getContextPath()%>/SrvCategoriaRegistrar"
                                                   class="btn btn-primary">
                                                    <i class="bi bi-plus-circle"></i> Registrar primera categoría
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