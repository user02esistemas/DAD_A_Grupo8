<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    request.setAttribute("tituloPagina", "Proveedores");
    request.setAttribute("subtituloPagina", "Registro de nuevo proveedor");
    request.setAttribute("menuActivo", "proveedores");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Registrar proveedor - Negocios Romero</title>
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
                            <h3>Registrar proveedor</h3>
                            <p>Ingrese la información comercial y de contacto del proveedor.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvProveedorConsultar"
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
                                <h5>Datos del proveedor</h5>
                                <p>Complete los datos necesarios para registrar un nuevo proveedor.</p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/SrvProveedorRegistrar"
                                      method="POST"
                                      class="row g-3"
                                      autocomplete="off">

                                    <div class="col-md-6">
                                        <label class="form-label">
                                            RUC <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-card-text"></i>
                                            <input type="text"
                                                   name="txtRuc"
                                                   class="form-control"
                                                   maxlength="11"
                                                   placeholder="Ej. 20123456789"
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
                                            Razón Social <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-building"></i>
                                            <input type="text"
                                                   name="txtRazonSocial"
                                                   class="form-control"
                                                   placeholder="Ej. Distribuidora Romero S.A.C."
                                                   required>
                                        </div>
                                    </div>

                                    <div class="col-md-12">
                                        <label class="form-label">
                                            Dirección
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-geo-alt"></i>
                                            <input type="text"
                                                   name="txtDireccion"
                                                   class="form-control"
                                                   placeholder="Ej. Av. Principal 123">
                                        </div>
                                    </div>

                                    <div class="col-md-12">
                                        <label class="form-label">
                                            Correo
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-envelope"></i>
                                            <input type="email"
                                                   name="txtCorreo"
                                                   class="form-control"
                                                   placeholder="proveedor@correo.com">
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <div class="mini-note mt-2">
                                            <i class="bi bi-info-circle"></i>
                                            Los campos marcados con <strong>*</strong> son obligatorios.
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <div class="form-actions">

                                            <a href="<%=request.getContextPath()%>/SrvProveedorConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-x-circle"></i> Cancelar
                                            </a>

                                            <button type="submit" class="btn btn-primary px-4">
                                                <i class="bi bi-save"></i> Guardar proveedor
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