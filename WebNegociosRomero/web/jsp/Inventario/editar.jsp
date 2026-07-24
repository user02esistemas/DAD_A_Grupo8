<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DTO.InventarioDTO"%>

<%
    request.setAttribute("tituloPagina", "Inventario");
    request.setAttribute("subtituloPagina", "Actualización de stock");
    request.setAttribute("menuActivo", "inventario");

    InventarioDTO inventarioEditar = (InventarioDTO) request.getAttribute("inventario");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Editar Inventario - Negocios Romero</title>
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
                            <h3>Editar Inventario</h3>
                            <p>Actualice el producto, stock actual, stock mínimo y ubicación.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvInventarioConsultar"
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

                <% if (inventarioEditar == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-exclamation-circle"></i>
                            <h5>No se encontró el registro de inventario</h5>
                            <p class="mb-3">
                                No fue posible cargar la información del inventario seleccionado.
                            </p>

                            <a href="<%=request.getContextPath()%>/SrvInventarioConsultar"
                               class="btn btn-primary">
                                <i class="bi bi-arrow-left"></i> Volver al listado
                            </a>
                        </div>
                    </div>

                <% } else { %>

                    <div class="row justify-content-center">

                        <div class="col-xl-9 col-lg-10">

                            <div class="form-panel">

                                <div class="form-panel-header">
                                    <h5>Datos de inventario</h5>
                                    <p>
                                        Registro seleccionado:
                                        <strong>#<%=inventarioEditar.getIdInventario()%></strong>
                                    </p>
                                </div>

                                <div class="form-panel-body">

                                    <form action="<%=request.getContextPath()%>/SrvInventarioEditar"
                                          method="POST"
                                          class="row g-3"
                                          autocomplete="off">

                                        <input type="hidden"
                                               name="txtIdInventario"
                                               value="<%=inventarioEditar.getIdInventario()%>">

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                ID Producto <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-box-seam"></i>
                                                <input type="number"
                                                       name="txtIdProducto"
                                                       class="form-control"
                                                       value="<%=inventarioEditar.getIdProducto()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Ubicación <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-geo-alt"></i>
                                                <input type="text"
                                                       name="txtUbicacion"
                                                       class="form-control"
                                                       value="<%=inventarioEditar.getUbicacion() != null ? inventarioEditar.getUbicacion() : ""%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Stock Actual <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-boxes"></i>
                                                <input type="number"
                                                       name="txtStockActual"
                                                       class="form-control"
                                                       value="<%=inventarioEditar.getStockActual()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Stock Mínimo <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-exclamation-triangle"></i>
                                                <input type="number"
                                                       name="txtStockMinimo"
                                                       class="form-control"
                                                       value="<%=inventarioEditar.getStockMinimo()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="mini-note mt-2">
                                                <i class="bi bi-info-circle"></i>
                                                Revise el stock y la ubicación antes de actualizar el inventario.
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="form-actions">

                                                <a href="<%=request.getContextPath()%>/SrvInventarioConsultar"
                                                   class="btn btn-outline-secondary">
                                                    <i class="bi bi-x-circle"></i> Cancelar
                                                </a>

                                                <button type="submit" class="btn btn-primary px-4">
                                                    <i class="bi bi-arrow-repeat"></i> Actualizar Inventario
                                                </button>

                                            </div>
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