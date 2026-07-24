<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    request.setAttribute("tituloPagina", "Categorías");
    request.setAttribute("subtituloPagina", "Registro de nueva categoría");
    request.setAttribute("menuActivo", "categorias");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Registrar Categoría - Negocios Romero</title>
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
                            <i class="bi bi-folder-plus"></i>
                        </div>

                        <div>
                            <h3>Registrar Categoría</h3>
                            <p>Ingrese una nueva categoría para clasificar los productos del catálogo.</p>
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

                <div class="row justify-content-center">

                    <div class="col-xl-8 col-lg-9">

                        <div class="form-panel">

                            <div class="form-panel-header">
                                <h5>Datos de la categoría</h5>
                                <p>Complete el nombre y la descripción que identificará a la categoría.</p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/SrvCategoriaRegistrar"
                                      method="POST"
                                      autocomplete="off">

                                    <div class="mb-3">
                                        <label class="form-label">
                                            Nombre de categoría <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-folder"></i>
                                            <input type="text"
                                                   name="txtNombre"
                                                   class="form-control"
                                                   placeholder="Ej. Abarrotes, Bebidas, Limpieza"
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
                                                  placeholder="Ej. Productos de consumo diario, víveres y alimentos básicos."></textarea>
                                    </div>

                                    <div class="mini-note mb-3">
                                        <i class="bi bi-info-circle"></i>
                                        La categoría se utilizará para organizar mejor los productos.
                                    </div>

                                    <div class="form-actions">

                                        <a href="<%=request.getContextPath()%>/SrvCategoriaConsultar"
                                           class="btn btn-outline-secondary">
                                            <i class="bi bi-x-circle"></i> Cancelar
                                        </a>

                                        <button type="submit" class="btn btn-primary px-4">
                                            <i class="bi bi-save"></i> Guardar Categoría
                                        </button>

                                    </div>

                                </form>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>