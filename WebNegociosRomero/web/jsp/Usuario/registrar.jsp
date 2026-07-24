<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.RolDTO"%>

<%
    request.setAttribute("tituloPagina", "Usuarios");
    request.setAttribute("subtituloPagina", "Registro de nuevo usuario");
    request.setAttribute("menuActivo", "usuarios");

    List<RolDTO> listaRolesVista = (List<RolDTO>) request.getAttribute("listaRoles");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Registrar Usuario - Negocios Romero</title>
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
                            <h3>Registrar Usuario</h3>
                            <p>Ingrese las credenciales, correo y rol del nuevo usuario.</p>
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

                <div class="row justify-content-center">

                    <div class="col-xl-9 col-lg-10">

                        <div class="form-panel">

                            <div class="form-panel-header">
                                <h5>Datos del usuario</h5>
                                <p>Complete la información para crear una cuenta de acceso al sistema.</p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/SrvUsuarioRegistrar"
                                      method="POST"
                                      class="row g-3"
                                      autocomplete="off"
                                      onsubmit="return validarContraseniasUsuario();">

                                    <div class="col-md-6">
                                        <label class="form-label">
                                            Nombre de Usuario <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-person-circle"></i>
                                            <input type="text"
                                                   name="txtUsername"
                                                   class="form-control"
                                                   placeholder="Ingrese el nombre de usuario"
                                                   autocomplete="off"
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
                                                   placeholder="correo@empresa.com"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label">
                                            Contraseña <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-lock"></i>
                                            <input type="password"
                                                   name="txtContrasenia"
                                                   id="txtContrasenia"
                                                   class="form-control"
                                                   placeholder="Ingrese la contraseña"
                                                   autocomplete="new-password"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label">
                                            Confirmar Contraseña <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-lock-fill"></i>
                                            <input type="password"
                                                   name="txtConfirmarContrasenia"
                                                   id="txtConfirmarContrasenia"
                                                   class="form-control"
                                                   placeholder="Repita la contraseña"
                                                   autocomplete="new-password"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label">
                                            Rol <span class="text-danger">*</span>
                                        </label>

                                        <select name="cboRol" class="form-select" required>
                                            <option value="">Seleccione un rol...</option>

                                            <%
                                                if (listaRolesVista != null && !listaRolesVista.isEmpty()) {
                                                    for (RolDTO rolItem : listaRolesVista) {
                                            %>
                                                <option value="<%=rolItem.getIdRol()%>">
                                                    <%=rolItem.getNombre()%>
                                                </option>
                                            <%
                                                    }
                                                }
                                            %>
                                        </select>
                                    </div>

                                    <div class="col-12">
                                        <div class="mini-note mt-2">
                                            <i class="bi bi-info-circle"></i>
                                            El usuario se registrará automáticamente como <strong>Activo</strong>.
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <div class="form-actions">

                                            <a href="<%=request.getContextPath()%>/SrvUsuarioConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-x-circle"></i> Cancelar
                                            </a>

                                            <button type="submit" class="btn btn-primary px-4">
                                                <i class="bi bi-save"></i> Guardar Usuario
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

<script>
    function validarContraseniasUsuario() {
        const pass = document.getElementById("txtContrasenia");
        const confirm = document.getElementById("txtConfirmarContrasenia");

        if (!pass || !confirm) {
            return true;
        }

        if (pass.value !== confirm.value) {
            alert("Las contraseñas no coinciden.");
            confirm.focus();
            return false;
        }

        return true;
    }
</script>

</body>
</html>