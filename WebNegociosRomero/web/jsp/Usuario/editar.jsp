<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.UsuarioDTO"%>
<%@page import="DTO.RolDTO"%>

<%
    request.setAttribute("tituloPagina", "Usuarios");
    request.setAttribute("subtituloPagina", "Actualización de usuario");
    request.setAttribute("menuActivo", "usuarios");

    UsuarioDTO usuarioEditar = (UsuarioDTO) request.getAttribute("usuario");
    List<RolDTO> listaRolesVista = (List<RolDTO>) request.getAttribute("listaRoles");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Editar Usuario - Negocios Romero</title>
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
                            <h3>Editar Usuario</h3>
                            <p>Actualice los datos de acceso, correo, rol y estado del usuario.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvUsuarioConsultar"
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

                <% if (usuarioEditar == null) { %>

                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-exclamation-circle"></i>
                            <h5>No se encontró el usuario</h5>
                            <p class="mb-3">
                                No fue posible cargar la información del usuario seleccionado.
                            </p>

                            <a href="<%=request.getContextPath()%>/SrvUsuarioConsultar"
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
                                    <h5>Datos del usuario</h5>
                                    <p>
                                        Usuario seleccionado:
                                        <strong>#<%=usuarioEditar.getIdUsuario()%> - <%=usuarioEditar.getUsername()%></strong>
                                    </p>
                                </div>

                                <div class="form-panel-body">

                                    <form action="<%=request.getContextPath()%>/SrvUsuarioEditar"
                                          method="POST"
                                          class="row g-3"
                                          autocomplete="off">

                                        <input type="hidden"
                                               name="txtIdUsuario"
                                               value="<%=usuarioEditar.getIdUsuario()%>">

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Nombre de Usuario <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-person-circle"></i>
                                                <input type="text"
                                                       name="txtUsername"
                                                       class="form-control"
                                                       value="<%=usuarioEditar.getUsername()%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Correo <span class="text-danger">*</span>
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-envelope"></i>
                                                <input type="email"
                                                       name="txtCorreo"
                                                       class="form-control"
                                                       value="<%=usuarioEditar.getCorreo() != null ? usuarioEditar.getCorreo() : ""%>"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Contraseña
                                            </label>

                                            <div class="login-input-group">
                                                <i class="bi bi-lock"></i>
                                                <input type="password"
                                                       name="txtContrasenia"
                                                       class="form-control"
                                                       placeholder="Dejar en blanco si no desea cambiarla"
                                                       autocomplete="new-password">
                                            </div>

                                            <small class="text-muted">
                                                Si no desea cambiar la contraseña, deje este campo vacío.
                                            </small>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">
                                                Rol <span class="text-danger">*</span>
                                            </label>

                                            <select name="cboRol" class="form-select" required>
                                                <%
                                                    if (listaRolesVista != null && !listaRolesVista.isEmpty()) {
                                                        for (RolDTO rolItem : listaRolesVista) {
                                                %>
                                                    <option value="<%=rolItem.getIdRol()%>"
                                                            <%= usuarioEditar.getIdRol() == rolItem.getIdRol() ? "selected" : "" %>>
                                                        <%=rolItem.getNombre()%>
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
                                                       <%=usuarioEditar.isActivo() ? "checked" : ""%>>

                                                <label class="form-check-label fw-bold" for="chkActivo">
                                                    Usuario activo
                                                </label>
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="mini-note mt-2">
                                                <i class="bi bi-info-circle"></i>
                                                La contraseña solo cambiará si escribe una nueva.
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="form-actions">

                                                <a href="<%=request.getContextPath()%>/SrvUsuarioConsultar"
                                                   class="btn btn-outline-secondary">
                                                    <i class="bi bi-x-circle"></i> Cancelar
                                                </a>

                                                <button type="submit" class="btn btn-primary px-4">
                                                    <i class="bi bi-arrow-repeat"></i> Actualizar Usuario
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