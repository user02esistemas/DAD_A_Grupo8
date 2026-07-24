<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.ProductoDTO"%>

<%
    request.setAttribute("tituloPagina", "Inventario");
    request.setAttribute("subtituloPagina", "Creación de stock faltante");
    request.setAttribute("menuActivo", "inventario");

    List<ProductoDTO> listaProductosInventario = (List<ProductoDTO>) request.getAttribute("listaProductos");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Registrar Inventario - Negocios Romero</title>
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
                            <h3>Crear Stock Faltante</h3>
                            <p>Use esta opción solo cuando un producto no tiene registro de inventario.</p>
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

                <div class="row justify-content-center">

                    <div class="col-xl-9 col-lg-10">

                        <div class="form-panel">

                            <div class="form-panel-header">
                                <h5>Datos de inventario</h5>
                                <p>Para reposiciones normales registre una compra; esta pantalla crea el registro inicial faltante.</p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/SrvInventarioRegistrar"
                                      method="POST"
                                      class="row g-3"
                                      autocomplete="off">

                                    <div class="col-md-6">
                                        <label class="form-label">
                                            Producto <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-box-seam"></i>
                                                                                        <select name="txtIdProducto" class="form-select" required>
                                                <option value="">Seleccione producto...</option>
                                                <% if (listaProductosInventario != null) {
                                                    for (ProductoDTO producto : listaProductosInventario) { %>
                                                        <option value="<%=producto.getIdProducto()%>">
                                                            <%=producto.getCodigo()%> - <%=producto.getNombre()%>
                                                        </option>
                                                <%  }
                                                } %>
                                            </select>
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
                                                   placeholder="Ej. Almacén principal, Estante A1"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label">
                                            Stock inicial <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-boxes"></i>
                                            <input type="number"
                                                   name="txtStockActual"
                                                   class="form-control"
                                                   min="0"
                                                   placeholder="Ej. 50"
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
                                                   min="0"
                                                   placeholder="Ej. 10"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <div class="mini-note mt-2">
                                            <i class="bi bi-info-circle"></i>
                                            Los campos marcados con <strong>*</strong> son obligatorios.
                                            El stock mínimo sirve para identificar productos con bajo inventario.
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <div class="form-actions">

                                            <a href="<%=request.getContextPath()%>/SrvInventarioConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-x-circle"></i> Cancelar
                                            </a>

                                            <button type="submit" class="btn btn-primary px-4">
                                                <i class="bi bi-save"></i> Crear Stock
                                            </button>

                                        </div>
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
