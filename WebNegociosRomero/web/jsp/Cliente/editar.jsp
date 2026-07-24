<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DTO.ClienteDTO"%>

<%
    request.setAttribute("tituloPagina", "Clientes");
    request.setAttribute("subtituloPagina", "Actualización de datos del cliente");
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
    String tituloFormulario = esCajeroVista ? "Corregir datos del cliente" : "Editar Cliente";
    String descripcionFormulario = esCajeroVista
            ? "Actualice solo los datos necesarios para completar la atención en caja."
            : "Modifique la información registrada del cliente seleccionado.";
    String textoActualizar = esCajeroVista ? "Guardar corrección" : "Actualizar Datos";

    ClienteDTO c = (ClienteDTO) request.getAttribute("cliente");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Editar Cliente - Negocios Romero</title>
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
                            <h3><%=tituloFormulario%></h3>
                            <p>Modifique la información registrada del cliente seleccionado.</p>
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

                <% if (c == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-exclamation-circle"></i>
                            <h5>No se encontró el cliente</h5>
                            <p class="mb-3">
                                No fue posible cargar la información del cliente seleccionado.
                            </p>

                            <a href="<%=request.getContextPath()%>/SrvClienteConsultar" class="btn btn-primary">
                                <i class="bi bi-arrow-left"></i> Volver al listado
                            </a>
                        </div>
                    </div>

                <% } else { %>

                    <div class="row justify-content-center">

                        <div class="col-xl-9 col-lg-10">

                            <div class="form-panel">

                                <div class="form-panel-header">
                                    <h5>Datos del cliente</h5>
                                    <p>
                                        Cliente seleccionado:
                                        <strong>#<%= c.getIdCliente() %> - <%= c.getNombre() %></strong>
                                    </p>
                                </div>

                                <div class="form-panel-body">

                                    <form action="<%=request.getContextPath()%>/SrvClienteEditar"
                                          method="POST"
                                          class="row g-3"
                                          autocomplete="off">

                                        <input type="hidden" name="id" value="<%= c.getIdCliente() %>">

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
                                                       value="<%= c.getDniRuc() %>"
                                                       required
                                                       maxlength="11">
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
                                                       value="<%= c.getNombre() %>"
                                                       required>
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
                                                       value="<%= c.getDireccion() != null ? c.getDireccion() : "" %>">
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
                                                       value="<%= c.getTelefono() != null ? c.getTelefono() : "" %>"
                                                       maxlength="15">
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
                                                       value="<%= c.getCorreo() != null ? c.getCorreo() : "" %>">
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="mini-note mt-2">
                                                <i class="bi bi-info-circle"></i>
                                                Revise los datos antes de actualizar. Los campos marcados con
                                                <strong>*</strong> son obligatorios.
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="form-actions">

                                                <a href="<%=request.getContextPath()%>/SrvClienteConsultar"
                                                   class="btn btn-outline-secondary">
                                                    <i class="bi bi-x-circle"></i> Cancelar
                                                </a>

                                                <button type="submit" class="btn btn-primary px-4">
                                                    <i class="bi bi-arrow-repeat"></i> <%=textoActualizar%>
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