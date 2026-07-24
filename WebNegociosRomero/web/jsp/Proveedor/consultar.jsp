<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.ProveedorDTO"%>

<%
    request.setAttribute("tituloPagina", "Proveedores");
    request.setAttribute("subtituloPagina", "Gestión de proveedores comerciales");
    request.setAttribute("menuActivo", "proveedores");

    List<ProveedorDTO> lista = (List<ProveedorDTO>) request.getAttribute("listaProveedores");
    String buscar = (String) request.getAttribute("buscar");

    if (buscar == null) {
        buscar = "";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Proveedores - Negocios Romero</title>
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
                            <i class="bi bi-truck"></i>
                        </div>

                        <div>
                            <h3>Proveedores de la Bodega</h3>
                            <p>Consulta, registra y actualiza los proveedores que abastecen la mercadería de la bodega.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvProveedorRegistrar" class="btn btn-primary">
                        <i class="bi bi-plus-circle"></i> Nuevo proveedor
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%= request.getAttribute("error") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvProveedorConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por RUC, razón social, teléfono o correo..."
                                       value="<%=buscar%>">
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
                            <h5>Listado de proveedores</h5>
                            <span>
                                <% if (lista != null) { %>
                                    <%=lista.size()%> proveedor(es) encontrado(s)
                                <% } else { %>
                                    0 proveedores encontrados
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>RUC</th>
                                    <th>Razón Social</th>
                                    <th>Teléfono</th>
                                    <th>Dirección</th>
                                    <th>Correo</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (lista != null && !lista.isEmpty()) { %>

                                    <% for (ProveedorDTO p : lista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=p.getIdProveedor()%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-card-text"></i>
                                                    <%=p.getRuc()%>
                                                </span>
                                            </td>

                                            <td class="fw-bold text-dark">
                                                <%=p.getRazonSocial()%>
                                            </td>

                                            <td>
                                                <%=p.getTelefono() != null && !p.getTelefono().trim().isEmpty() ? p.getTelefono() : "Sin teléfono"%>
                                            </td>

                                            <td>
                                                <%=p.getDireccion() != null && !p.getDireccion().trim().isEmpty() ? p.getDireccion() : "Sin dirección"%>
                                            </td>

                                            <td>
                                                <%=p.getCorreo() != null && !p.getCorreo().trim().isEmpty() ? p.getCorreo() : "Sin correo"%>
                                            </td>

                                            <td>
                                                <div class="action-buttons">

                                                    <a href="<%=request.getContextPath()%>/SrvProveedorEditar?id=<%=p.getIdProveedor()%>"
                                                       class="btn btn-outline-warning btn-icon"
                                                       title="Editar proveedor">
                                                        <i class="bi bi-pencil-square"></i>
                                                    </a>

                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="7">
                                            <div class="empty-state">
                                                <i class="bi bi-truck"></i>
                                                <h5>No se encontraron proveedores</h5>
                                                <p class="mb-3">
                                                    No hay proveedores registrados o la búsqueda no obtuvo resultados.
                                                </p>

                                                <a href="<%=request.getContextPath()%>/SrvProveedorRegistrar"
                                                   class="btn btn-primary">
                                                    <i class="bi bi-plus-circle"></i> Registrar primer proveedor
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