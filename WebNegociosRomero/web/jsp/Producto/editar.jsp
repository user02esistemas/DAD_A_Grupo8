<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.ProductoDTO"%>
<%@page import="DTO.MarcaDTO"%>
<%@page import="DTO.UnidadMedidaDTO"%>
<%@page import="DTO.CategoriaDTO"%>
<%
    request.setAttribute("tituloPagina", "Productos");
    request.setAttribute("subtituloPagina", "Actualización de producto");
    request.setAttribute("menuActivo", "productos");

    ProductoDTO p = (ProductoDTO) request.getAttribute("producto");
    List<MarcaDTO> listaMarcas = (List<MarcaDTO>) request.getAttribute("listaMarcas");
    List<UnidadMedidaDTO> listaUnidades = (List<UnidadMedidaDTO>) request.getAttribute("listaUnidades");
    List<CategoriaDTO> listaCategorias = (List<CategoriaDTO>) request.getAttribute("listaCategorias");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Editar Producto - Negocios Romero</title>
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
                            <h3>Editar Producto</h3>
                            <p>Actualice la información comercial del producto seleccionado.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvProductoConsultar" class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%= request.getAttribute("error") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if (p == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-exclamation-circle"></i>
                            <h5>No se encontró el producto</h5>
                            <p class="mb-3">
                                No fue posible cargar la información del producto seleccionado.
                            </p>

                            <a href="<%=request.getContextPath()%>/SrvProductoConsultar" class="btn btn-primary">
                                <i class="bi bi-arrow-left"></i> Volver al listado
                            </a>
                        </div>
                    </div>

                <% } else { %>

                    <div class="row justify-content-center">

                        <div class="col-xl-10">

                            <div class="form-panel">

                                <div class="form-panel-header">
                                    <h5>Datos del producto</h5>
                                    <p>
                                        Producto seleccionado:
                                        <strong>#<%=p.getIdProducto()%> - <%=p.getNombre()%></strong>
                                    </p>
                                </div>

                                <div class="form-panel-body">

                                    <form action="<%=request.getContextPath()%>/SrvProductoEditar"
                                          method="POST"
                                          class="row g-3"
                                          autocomplete="off">

                                        <input type="hidden" name="txtIdProducto" value="<%=p.getIdProducto()%>">

                                        <div class="col-md-4">
                                            <label class="form-label">
                                                Código <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-upc-scan"></i>
                                                <input type="text"
                                                       name="txtCodigo"
                                                       class="form-control"
                                                       value="<%=p.getCodigo()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-8">
                                            <label class="form-label">
                                                Nombre del producto <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-box-seam"></i>
                                                <input type="text"
                                                       name="txtNombre"
                                                       class="form-control"
                                                       value="<%=p.getNombre()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-12">
                                            <label class="form-label">
                                                Descripción
                                            </label>

                                            <textarea name="txtDescripcion"
                                                      class="form-control"
                                                      rows="3"
                                                      placeholder="Ingrese una descripción breve del producto"><%=p.getDescripcion() != null ? p.getDescripcion() : ""%></textarea>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Costo referencial <span class="text-danger">*</span>
                                            </label>

                                            <div class="input-group">
                                                <span class="input-group-text">S/.</span>
                                                <input type="number"
                                                       step="0.01"
                                                       min="0"
                                                       name="txtPrecioCompra"
                                                       class="form-control"
                                                       value="<%=p.getPrecioCompra()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Precio de venta <span class="text-danger">*</span>
                                            </label>

                                            <div class="input-group">
                                                <span class="input-group-text">S/.</span>
                                                <input type="number"
                                                       step="0.01"
                                                       min="0"
                                                       name="txtPrecioVenta"
                                                       class="form-control"
                                                       value="<%=p.getPrecioVenta()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">
                                                Categoría <span class="text-danger">*</span>
                                            </label>

                                            <select name="cboCategoria" class="form-select" required>
                                                <%
                                                    if (listaCategorias != null) {
                                                        for (CategoriaDTO cat : listaCategorias) {
                                                %>
                                                    <option value="<%=cat.getIdCategoria()%>"
                                                        <%= p.getIdCategoria() == cat.getIdCategoria() ? "selected" : "" %>>
                                                        <%=cat.getNombre()%>
                                                    </option>
                                                <%
                                                        }
                                                    }
                                                %>
                                            </select>
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">
                                                Marca <span class="text-danger">*</span>
                                            </label>

                                            <select name="cboMarca" class="form-select" required>
                                                <%
                                                    if (listaMarcas != null) {
                                                        for (MarcaDTO m : listaMarcas) {
                                                %>
                                                    <option value="<%=m.getIdMarca()%>"
                                                        <%= p.getIdMarca() == m.getIdMarca() ? "selected" : "" %>>
                                                        <%=m.getNombre()%>
                                                    </option>
                                                <%
                                                        }
                                                    }
                                                %>
                                            </select>
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">
                                                Unidad de medida <span class="text-danger">*</span>
                                            </label>

                                            <select name="cboUnidad" class="form-select" required>
                                                <%
                                                    if (listaUnidades != null) {
                                                        for (UnidadMedidaDTO u : listaUnidades) {
                                                %>
                                                    <option value="<%=u.getIdUnidad()%>"
                                                        <%= p.getIdUnidad() == u.getIdUnidad() ? "selected" : "" %>>
                                                        <%=u.getNombre()%> (<%=u.getAbreviatura()%>)
                                                    </option>
                                                <%
                                                        }
                                                    }
                                                %>
                                            </select>
                                        </div>

                                        <div class="col-md-12">
                                            <div class="form-check mt-2">
                                                <input type="checkbox"
                                                       name="chkActivo"
                                                       class="form-check-input"
                                                       id="chkActivo"
                                                       <%=p.isActivo() ? "checked" : ""%>>

                                                <label class="form-check-label fw-bold" for="chkActivo">
                                                    Producto activo
                                                </label>
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="mini-note mt-2">
                                                <i class="bi bi-info-circle"></i>
                                                Revise los precios, la categoría y el estado del producto antes de actualizar.
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="form-actions">

                                                <a href="<%=request.getContextPath()%>/SrvProductoConsultar"
                                                   class="btn btn-outline-secondary">
                                                    <i class="bi bi-x-circle"></i> Cancelar
                                                </a>

                                                <button type="submit" class="btn btn-primary px-4">
                                                    <i class="bi bi-arrow-repeat"></i> Actualizar Producto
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
