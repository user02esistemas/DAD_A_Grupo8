<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    request.setAttribute("tituloPagina", "Repartidores");
    request.setAttribute("subtituloPagina", "Registro de nuevo repartidor");
    request.setAttribute("menuActivo", "repartidores");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Registrar Repartidor - Negocios Romero</title>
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
                            <i class="bi bi-person-plus"></i>
                        </div>

                        <div>
                            <h3>Registrar Repartidor</h3>
                            <p>Ingrese los datos personales y de movilidad del repartidor.</p>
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

                <div class="row justify-content-center">

                    <div class="col-xl-9 col-lg-10">

                        <div class="form-panel">

                            <div class="form-panel-header">
                                <h5>Datos del repartidor</h5>
                                <p>Complete los datos necesarios para registrar al personal de reparto.</p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/SrvRepartidorRegistrar"
                                      method="POST"
                                      class="row g-3"
                                      autocomplete="off">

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
                                                   placeholder="Ej. 76543210"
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
                                                   placeholder="Ej. 987654321">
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
                                                   placeholder="Ej. Carlos Ramírez Pérez"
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
                                                   placeholder="Ej. Moto, Auto, Bicicleta">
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
                                                   placeholder="Ej. M1A-123">
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <div class="mini-note mt-2">
                                            <i class="bi bi-info-circle"></i>
                                            El repartidor se registrará automáticamente como <strong>Activo</strong>.
                                        </div>
                                    </div>

                                    <div class="col-md-12">
                                        <div class="form-check mt-2">
                                            <input type="checkbox"
                                                   name="chkDisponible"
                                                   class="form-check-input"
                                                   id="chkDisponible"
                                                   checked>

                                            <label class="form-check-label fw-bold" for="chkDisponible">
                                                Disponible para recibir pedidos
                                            </label>
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <div class="form-actions">

                                            <a href="<%=request.getContextPath()%>/SrvRepartidorConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-x-circle"></i> Cancelar
                                            </a>

                                            <button type="submit" class="btn btn-primary px-4">
                                                <i class="bi bi-save"></i> Guardar Repartidor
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
