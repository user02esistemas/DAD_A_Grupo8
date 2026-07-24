<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DTO.CategoriaDTO"%>

<%
    request.setAttribute("tituloPagina", "Categorías");
    request.setAttribute("subtituloPagina", "Actualización de categoría");
    request.setAttribute("menuActivo", "categorias");

    CategoriaDTO categoriaEditar = (CategoriaDTO) request.getAttribute("categoria");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Editar Categoría - Negocios Romero</title>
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
                            <i class="bi bi-pencil-square"></i>
                        </div>

                        <div>
                            <h3>Editar Categoría</h3>
                            <p>Modifique el nombre y la descripción de la categoría seleccionada.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvCategoriaConsultar"
                       class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%=request.getAttribute("error")%>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if (categoriaEditar == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-exclamation-circle"></i>

                            <h5>No se encontró la categoría</h5>

                            <p class="mb-3">
                                No fue posible cargar la información de la categoría seleccionada.
                            </p>

                            <a href="<%=request.getContextPath()%>/SrvCategoriaConsultar"
                               class="btn btn-primary">
                                <i class="bi bi-arrow-left"></i> Volver al listado
                            </a>
                        </div>
                    </div>

                <% } else { %>

                    <div class="row justify-content-center">

                        <div class="col-xl-8 col-lg-9">

                            <div class="form-panel">

                                <div class="form-panel-header">
                                    <h5>Datos de la categoría</h5>
                                    <p>
                                        Categoría seleccionada:
                                        <strong>#<%=categoriaEditar.getIdCategoria()%> - <%=categoriaEditar.getNombre()%></strong>
                                    </p>
                                </div>

                                <div class="form-panel-body">

                                    <form action="<%=request.getContextPath()%>/SrvCategoriaEditar"
                                          method="POST"
                                          autocomplete="off">

                                        <input type="hidden"
                                               name="txtIdCategoria"
                                               value="<%=categoriaEditar.getIdCategoria()%>">

                                        <div class="mb-3">
                                            <label class="form-label">
                                                Nombre de categoría <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-folder"></i>
                                                <input type="text"
                                                       name="txtNombre"
                                                       class="form-control"
                                                       value="<%=categoriaEditar.getNombre()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="mb-3">
                                            <label class="form-label">
                                                Descripción
                                            </label>

                                            <textarea name="txtDescripcion"
                                                      class="form-control"
                                                      rows="4"
                                                      placeholder="Ingrese una descripción para la categoría"><%=categoriaEditar.getDescripcion() != null ? categoriaEditar.getDescripcion() : ""%></textarea>
                                        </div>

                                        <div class="mini-note mb-3">
                                            <i class="bi bi-info-circle"></i>
                                            Revise la información antes de actualizar la categoría.
                                        </div>

                                        <div class="form-actions">

                                            <a href="<%=request.getContextPath()%>/SrvCategoriaConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-x-circle"></i> Cancelar
                                            </a>

                                            <button type="submit" class="btn btn-primary px-4">
                                                <i class="bi bi-arrow-repeat"></i> Actualizar Categoría
                                            </button>

                                        </div>

                                    </form>

                                </div>

                            </div>

                        </div>

                    </div>

                <% } %>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>