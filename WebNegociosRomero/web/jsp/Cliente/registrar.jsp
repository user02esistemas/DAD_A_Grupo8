<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    request.setAttribute("tituloPagina", "Clientes");
    request.setAttribute("subtituloPagina", "Registro de nuevo cliente");
    request.setAttribute("menuActivo", "clientes");
    int idRolVista = 0;
    try {
        Object rolObjVista = session.getAttribute("idRol");
        if (rolObjVista != null) {
            idRolVista = Integer.parseInt(rolObjVista.toString());
        }
    } catch (Exception e) {
        idRolVista = 0;
    }
    boolean esCajeroVista = idRolVista == 2;
    String tituloFormulario = esCajeroVista ? "Registrar cliente para venta" : "Registrar Cliente";
    String descripcionFormulario = esCajeroVista
            ? "Guarde los datos básicos del comprador para continuar con la venta en caja."
            : "Complete los datos del cliente para incorporarlo al sistema comercial.";
    String textoGuardar = esCajeroVista ? "Guardar para venta" : "Guardar Cliente";
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Registrar Cliente - Negocios Romero</title>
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
                            <h3><%=tituloFormulario%></h3>
                            <p><%=descripcionFormulario%></p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvClienteConsultar" class="btn btn-outline-secondary">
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
                                <h5>Datos del cliente</h5>
                                <p>Ingrese la información básica de identificación y contacto.</p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/SrvClienteRegistrar"
                                      method="POST"
                                      class="row g-3"
                                      autocomplete="off">

                                    <div class="col-md-6">
                                        <label for="dniRuc" class="form-label">
                                            DNI / RUC <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-card-text"></i>
                                            <input type="text"
                                                   class="form-control"
                                                   id="dniRuc"
                                                   name="dniRuc"
                                                   required
                                                   maxlength="11"
                                                   placeholder="Ej. 10456789123">
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <label for="nombre" class="form-label">
                                            Nombre / Razón Social <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-person"></i>
                                            <input type="text"
                                                   class="form-control"
                                                   id="nombre"
                                                   name="nombre"
                                                   required
                                                   placeholder="Ej. Juan Pérez">
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <label for="direccion" class="form-label">
                                            Dirección fiscal / domicilio
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-geo-alt"></i>
                                            <input type="text"
                                                   class="form-control"
                                                   id="direccion"
                                                   name="direccion"
                                                   placeholder="Ej. Av. Larco 123">
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <label for="telefono" class="form-label">
                                            Teléfono
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-telephone"></i>
                                            <input type="text"
                                                   class="form-control"
                                                   id="telefono"
                                                   name="telefono"
                                                   maxlength="15"
                                                   placeholder="Ej. 987654321">
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <label for="correo" class="form-label">
                                            Correo electrónico
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-envelope"></i>
                                            <input type="email"
                                                   class="form-control"
                                                   id="correo"
                                                   name="correo"
                                                   placeholder="ejemplo@correo.com">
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

                                            <a href="<%=request.getContextPath()%>/SrvClienteConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-x-circle"></i> Cancelar
                                            </a>

                                            <button type="submit" class="btn btn-primary px-4">
                                                <i class="bi bi-save"></i> <%=textoGuardar%>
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