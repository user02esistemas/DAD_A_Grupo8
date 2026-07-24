<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.RepartidorDTO"%>

<%
    request.setAttribute("tituloPagina", "Repartidores");
    request.setAttribute("subtituloPagina", "Gestión de personal de reparto");
    request.setAttribute("menuActivo", "repartidores");

    List<RepartidorDTO> listaRepartidoresVista = (List<RepartidorDTO>) request.getAttribute("listaRepartidores");
    String buscarRepartidor = (String) request.getAttribute("buscar");

    if (buscarRepartidor == null) {
        buscarRepartidor = "";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Repartidores - Negocios Romero</title>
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
                            <i class="bi bi-person-badge"></i>
                        </div>

                        <div>
                            <h3>Mantenimiento de Repartidores</h3>
                            <p>Administre DNI, nombre, teléfono, vehículo, placa, estado laboral y disponibilidad del repartidor.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvRepartidorRegistrar" class="btn btn-primary">
                        <i class="bi bi-plus-circle"></i> Nuevo Repartidor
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

                    <form action="<%=request.getContextPath()%>/SrvRepartidorConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por DNI, nombre, teléfono, vehículo o placa..."
                                       value="<%=buscarRepartidor%>">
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
                            <h5>Listado de repartidores</h5>
                            <span>
                                <% if (listaRepartidoresVista != null) { %>
                                    <%=listaRepartidoresVista.size()%> repartidor(es) encontrado(s)
                                <% } else { %>
                                    0 repartidores encontrados
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>DNI</th>
                                    <th>Nombre</th>
                                    <th>Teléfono</th>
                                    <th>Vehículo</th>
                                    <th>Placa</th>
                                    <th>Estado</th>
                                    <th>Disponibilidad</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaRepartidoresVista != null && !listaRepartidoresVista.isEmpty()) { %>

                                    <% for (RepartidorDTO repartidorItem : listaRepartidoresVista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=repartidorItem.getIdRepartidor()%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-card-text"></i>
                                                    <%=repartidorItem.getDni()%>
                                                </span>
                                            </td>

                                            <td class="fw-bold text-dark">
                                                <%=repartidorItem.getNombre()%>
                                            </td>

                                            <td>
                                                <%=repartidorItem.getTelefono() != null && !repartidorItem.getTelefono().trim().isEmpty()
                                                        ? repartidorItem.getTelefono()
                                                        : "Sin teléfono"%>
                                            </td>

                                            <td>
                                                <%=repartidorItem.getVehiculo() != null && !repartidorItem.getVehiculo().trim().isEmpty()
                                                        ? repartidorItem.getVehiculo()
                                                        : "Sin vehículo"%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-truck"></i>
                                                    <%=repartidorItem.getPlaca() != null && !repartidorItem.getPlaca().trim().isEmpty()
                                                            ? repartidorItem.getPlaca()
                                                            : "Sin placa"%>
                                                </span>
                                            </td>

                                            <td>
                                                <% if (repartidorItem.isActivo()) { %>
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
                                                <% if (repartidorItem.isDisponible()) { %>
                                                    <span class="status-pill status-active">
                                                        <i class="bi bi-check2-circle"></i> Disponible
                                                    </span>
                                                <% } else { %>
                                                    <span class="status-pill status-warning">
                                                        <i class="bi bi-clock"></i> Ocupado
                                                    </span>
                                                <% } %>
                                            </td>

                                            <td>
                                                <div class="action-buttons">

                                                    <a href="<%=request.getContextPath()%>/SrvRepartidorEditar?id=<%=repartidorItem.getIdRepartidor()%>"
                                                       class="btn btn-outline-warning btn-icon"
                                                       title="Editar repartidor">
                                                        <i class="bi bi-pencil-square"></i>
                                                    </a>

                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="9">
                                            <div class="empty-state">
                                                <i class="bi bi-person-badge"></i>
                                                <h5>No se encontraron repartidores</h5>
                                                <p class="mb-3">
                                                    No hay repartidores registrados o la búsqueda no obtuvo resultados.
                                                </p>

                                                <a href="<%=request.getContextPath()%>/SrvRepartidorRegistrar"
                                                   class="btn btn-primary">
                                                    <i class="bi bi-plus-circle"></i> Registrar primer repartidor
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
