<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DTO.RepartidorDTO"%>

<%
    request.setAttribute("tituloPagina", "Repartidores");
    request.setAttribute("subtituloPagina", "Actualización de repartidor");
    request.setAttribute("menuActivo", "repartidores");

    RepartidorDTO repartidorEditar = (RepartidorDTO) request.getAttribute("repartidor");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Editar Repartidor - Negocios Romero</title>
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
                            <h3>Editar Repartidor</h3>
                            <p>Actualice los datos personales, movilidad y estado del repartidor.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvRepartidorConsultar"
                       class="btn btn-outline-secondary">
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

                <% if (repartidorEditar == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-exclamation-circle"></i>
                            <h5>No se encontró el repartidor</h5>
                            <p class="mb-3">
                                No fue posible cargar la información del repartidor seleccionado.
                            </p>

                            <a href="<%=request.getContextPath()%>/SrvRepartidorConsultar"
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
                                    <h5>Datos del repartidor</h5>
                                    <p>
                                        Repartidor seleccionado:
                                        <strong>#<%=repartidorEditar.getIdRepartidor()%> - <%=repartidorEditar.getNombre()%></strong>
                                    </p>
                                </div>

                                <div class="form-panel-body">

                                    <form action="<%=request.getContextPath()%>/SrvRepartidorEditar"
                                          method="POST"
                                          class="row g-3"
                                          autocomplete="off">

                                        <input type="hidden"
                                               name="txtIdRepartidor"
                                               value="<%=repartidorEditar.getIdRepartidor()%>">

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                DNI <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-card-text"></i>
                                                <input type="text"
                                                       name="txtDni"
                                                       class="form-control"
                                                       maxlength="8"
                                                       value="<%=repartidorEditar.getDni()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Teléfono
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-telephone"></i>
                                                <input type="text"
                                                       name="txtTelefono"
                                                       class="form-control"
                                                       value="<%=repartidorEditar.getTelefono() != null ? repartidorEditar.getTelefono() : ""%>">
                                            </div>
                                        </div>

                                        <div class="col-md-12">
                                            <label class="form-label">
                                                Nombre Completo <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-person"></i>
                                                <input type="text"
                                                       name="txtNombre"
                                                       class="form-control"
                                                       value="<%=repartidorEditar.getNombre()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Vehículo
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-truck-front"></i>
                                                <input type="text"
                                                       name="txtVehiculo"
                                                       class="form-control"
                                                       value="<%=repartidorEditar.getVehiculo() != null ? repartidorEditar.getVehiculo() : ""%>">
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Placa
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-123"></i>
                                                <input type="text"
                                                       name="txtPlaca"
                                                       class="form-control"
                                                       value="<%=repartidorEditar.getPlaca() != null ? repartidorEditar.getPlaca() : ""%>">
                                            </div>
                                        </div>

                                        <div class="col-md-12">
                                            <div class="form-check mt-2">
                                                <input type="checkbox"
                                                       name="chkActivo"
                                                       class="form-check-input"
                                                       id="chkActivo"
                                                       <%=repartidorEditar.isActivo() ? "checked" : ""%>>

                                                <label class="form-check-label fw-bold" for="chkActivo">
                                                    Repartidor activo
                                                </label>
                                            </div>
                                        </div>

                                        <div class="col-md-12">
                                            <div class="form-check mt-2">
                                                <input type="checkbox"
                                                       name="chkDisponible"
                                                       class="form-check-input"
                                                       id="chkDisponible"
                                                       <%=repartidorEditar.isDisponible() ? "checked" : ""%>>

                                                <label class="form-check-label fw-bold" for="chkDisponible">
                                                    Disponible para recibir pedidos
                                                </label>
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="mini-note mt-2">
                                                <i class="bi bi-info-circle"></i>
                                                Revise los datos antes de actualizar el repartidor.
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="form-actions">

                                                <a href="<%=request.getContextPath()%>/SrvRepartidorConsultar"
                                                   class="btn btn-outline-secondary">
                                                    <i class="bi bi-x-circle"></i> Cancelar
                                                </a>

                                                <button type="submit" class="btn btn-primary px-4">
                                                    <i class="bi bi-arrow-repeat"></i> Actualizar Repartidor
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
