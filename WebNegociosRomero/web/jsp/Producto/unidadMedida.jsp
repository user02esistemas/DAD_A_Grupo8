<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.UnidadMedidaDTO"%>

<%
    request.setAttribute("tituloPagina", "Unidades de Medida");
    request.setAttribute("subtituloPagina", "Administración de unidades para productos");
    request.setAttribute("menuActivo", "productos");

    List<UnidadMedidaDTO> lista = (List<UnidadMedidaDTO>) request.getAttribute("listaUnidades");
    UnidadMedidaDTO unidad = (UnidadMedidaDTO) request.getAttribute("unidad");

    String buscar = (String) request.getAttribute("buscar");
    if (buscar == null) {
        buscar = "";
    }

    boolean editando = unidad != null;
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Unidades de Medida - Negocios Romero</title>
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
                            <i class="bi bi-rulers"></i>
                        </div>

                        <div>
                            <h3>Unidades de Medida</h3>
                            <p>Registre y administre las unidades utilizadas por los productos.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvProductoConsultar" class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver a productos
                    </a>

                </div>

                <% if (request.getParameter("error") != null || request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong>
                        <%= request.getAttribute("error") != null ? request.getAttribute("error") : "No se pudo completar la operación." %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="row g-4">

                    <div class="col-xl-4 col-lg-5">

                        <div class="form-panel">

                            <div class="form-panel-header">
                                <h5><%= editando ? "Editar unidad" : "Registrar unidad" %></h5>
                                <p>
                                    <%= editando ? "Actualice la unidad de medida seleccionada." : "Ingrese una nueva unidad de medida para productos." %>
                                </p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/<%= editando ? "SrvUnidadMedidaEditar" : "SrvUnidadMedidaRegistrar" %>"
                                      method="POST"
                                      autocomplete="off">

                                    <% if (editando) { %>
                                        <input type="hidden" name="txtIdUnidad" value="<%=unidad.getIdUnidad()%>">
                                    <% } %>

                                    <div class="mb-3">
                                        <label class="form-label">
                                            Nombre de unidad <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-rulers"></i>
                                            <input type="text"
                                                   name="txtNombre"
                                                   class="form-control"
                                                   value="<%= editando ? unidad.getNombre() : "" %>"
                                                   placeholder="Ej. Unidad, Kilogramo, Litro"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">
                                            Abreviatura <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-type"></i>
                                            <input type="text"
                                                   name="txtAbreviatura"
                                                   class="form-control"
                                                   value="<%= editando ? unidad.getAbreviatura() : "" %>"
                                                   placeholder="Ej. und, kg, lt"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="mini-note mb-3">
                                        <i class="bi bi-info-circle"></i>
                                        La abreviatura se utilizará para mostrar productos de forma resumida.
                                    </div>

                                    <div class="form-actions">

                                        <% if (editando) { %>
                                            <a href="<%=request.getContextPath()%>/SrvUnidadMedidaConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-x-circle"></i> Cancelar
                                            </a>
                                        <% } else { %>
                                            <a href="<%=request.getContextPath()%>/SrvProductoConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-arrow-left"></i> Volver
                                            </a>
                                        <% } %>

                                        <button type="submit" class="btn btn-primary">
                                            <% if (editando) { %>
                                                <i class="bi bi-arrow-repeat"></i> Actualizar Unidad
                                            <% } else { %>
                                                <i class="bi bi-save"></i> Guardar Unidad
                                            <% } %>
                                        </button>

                                    </div>

                                </form>

                            </div>

                        </div>

                    </div>

                    <div class="col-xl-8 col-lg-7">

                        <div class="internal-toolbar">

                            <form action="<%=request.getContextPath()%>/SrvUnidadMedidaConsultar"
                                  method="GET"
                                  class="row g-3 align-items-center">

                                <div class="col-md-9">
                                    <div class="search-box">
                                        <i class="bi bi-search"></i>

                                        <input type="text"
                                               name="txtBuscar"
                                               class="form-control"
                                               placeholder="Buscar unidad de medida..."
                                               value="<%=buscar%>">
                                    </div>
                                </div>

                                <div class="col-md-3 d-grid">
                                    <button type="submit" class="btn btn-dark">
                                        <i class="bi bi-funnel"></i> Filtrar
                                    </button>
                                </div>

                            </form>

                        </div>

                        <div class="data-card">

                            <div class="data-card-header">
                                <div>
                                    <h5>Listado de unidades</h5>
                                    <span>
                                        <% if (lista != null) { %>
                                            <%=lista.size()%> unidad(es) encontrada(s)
                                        <% } else { %>
                                            0 unidades encontradas
                                        <% } %>
                                    </span>
                                </div>
                            </div>

                            <div class="table-responsive">

                                <table class="table table-professional align-middle">

                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>Nombre</th>
                                            <th>Abreviatura</th>
                                            <th class="text-end">Acciones</th>
                                        </tr>
                                    </thead>

                                    <tbody>

                                        <% if (lista != null && !lista.isEmpty()) { %>

                                            <% for (UnidadMedidaDTO u : lista) { %>

                                                <tr>
                                                    <td class="fw-bold text-muted">
                                                        #<%=u.getIdUnidad()%>
                                                    </td>

                                                    <td class="fw-bold text-dark">
                                                        <%=u.getNombre()%>
                                                    </td>

                                                    <td>
                                                        <span class="status-pill status-info">
                                                            <i class="bi bi-type"></i>
                                                            <%=u.getAbreviatura()%>
                                                        </span>
                                                    </td>

                                                    <td>
                                                        <div class="action-buttons">

                                                            <a href="<%=request.getContextPath()%>/SrvUnidadMedidaEditar?id=<%=u.getIdUnidad()%>"
                                                               class="btn btn-outline-warning btn-icon"
                                                               title="Editar unidad">
                                                                <i class="bi bi-pencil-square"></i>
                                                            </a>

                                                        </div>
                                                    </td>
                                                </tr>

                                            <% } %>

                                        <% } else { %>

                                            <tr>
                                                <td colspan="4">
                                                    <div class="empty-state">
                                                        <i class="bi bi-rulers"></i>
                                                        <h5>No se encontraron unidades</h5>
                                                        <p class="mb-0">
                                                            No hay unidades registradas o la búsqueda no obtuvo resultados.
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

                </div>

            </div>

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>