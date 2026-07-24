<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.RolDTO"%>

<%
    request.setAttribute("tituloPagina", "Roles");
    request.setAttribute("subtituloPagina", "Administración de perfiles de usuario");
    request.setAttribute("menuActivo", "roles");
    List<RolDTO> listaRolesVista = (List<RolDTO>) request.getAttribute("listaRoles");
    RolDTO rolEditar = (RolDTO) request.getAttribute("rol");

    String buscarRol = (String) request.getAttribute("buscar");

    if (buscarRol == null) {
        buscarRol = "";
    }

    boolean editandoRol = rolEditar != null;
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Roles - Negocios Romero</title>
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
                            <i class="bi bi-people"></i>
                        </div>

                        <div>
                            <h3>Roles de Usuario</h3>
                            <p>Registre y administre los perfiles de acceso del sistema.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvUsuarioConsultar"
                       class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver a Usuarios
                    </a>

                </div>

                <% if (request.getParameter("error") != null || request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> No se pudo completar la operación.
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="row g-4">

                    <div class="col-xl-4 col-lg-5">

                        <div class="form-panel">

                            <div class="form-panel-header">
                                <h5><%= editandoRol ? "Editar rol" : "Registrar rol" %></h5>
                                <p>
                                    <%= editandoRol ? "Actualice el rol seleccionado." : "Ingrese un nuevo perfil para el sistema." %>
                                </p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/<%= editandoRol ? "SrvRolEditar" : "SrvRolRegistrar" %>"
                                      method="POST"
                                      autocomplete="off">

                                    <% if (editandoRol) { %>
                                        <input type="hidden"
                                               name="txtIdRol"
                                               value="<%=rolEditar.getIdRol()%>">
                                    <% } %>

                                    <div class="mb-3">
                                        <label class="form-label">
                                            Nombre del Rol <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-shield-check"></i>
                                            <input type="text"
                                                   name="txtNombre"
                                                   class="form-control"
                                                   placeholder="Ej. Administrador, Cajero..."
                                                   value="<%= editandoRol ? rolEditar.getNombre() : "" %>"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">
                                            Descripción
                                        </label>

                                        <textarea name="txtDescripcion"
                                                  class="form-control"
                                                  rows="4"
                                                  placeholder="Describa las funciones o permisos del rol"><%= editandoRol && rolEditar.getDescripcion() != null ? rolEditar.getDescripcion() : "" %></textarea>
                                    </div>

                                    <div class="mini-note mb-3">
                                        <i class="bi bi-info-circle"></i>
                                        Los roles permiten organizar permisos de acceso por tipo de usuario.
                                    </div>

                                    <div class="form-actions">

                                        <% if (editandoRol) { %>
                                            <a href="<%=request.getContextPath()%>/SrvRolConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-x-circle"></i> Cancelar
                                            </a>
                                        <% } else { %>
                                            <a href="<%=request.getContextPath()%>/SrvUsuarioConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-arrow-left"></i> Volver
                                            </a>
                                        <% } %>

                                        <button type="submit" class="btn btn-primary">
                                            <% if (editandoRol) { %>
                                                <i class="bi bi-arrow-repeat"></i> Actualizar Rol
                                            <% } else { %>
                                                <i class="bi bi-save"></i> Guardar Rol
                                            <% } %>
                                        </button>

                                    </div>

                                </form>

                            </div>

                        </div>

                    </div>

                    <div class="col-xl-8 col-lg-7">

                        <div class="internal-toolbar">

                            <form action="<%=request.getContextPath()%>/SrvRolConsultar"
                                  method="GET"
                                  class="row g-3 align-items-center">

                                <div class="col-md-9">
                                    <div class="search-box">
                                        <i class="bi bi-search"></i>

                                        <input type="text"
                                               name="txtBuscar"
                                               class="form-control"
                                               placeholder="Buscar rol..."
                                               value="<%=buscarRol%>">
                                    </div>
                                </div>

                                <div class="col-md-3 d-grid">
                                    <button type="submit" class="btn btn-dark">
                                        <i class="bi bi-search"></i> Buscar
                                    </button>
                                </div>

                            </form>

                        </div>

                        <div class="data-card">

                            <div class="data-card-header">
                                <div>
                                    <h5>Listado de roles</h5>
                                    <span>
                                        <% if (listaRolesVista != null) { %>
                                            <%=listaRolesVista.size()%> rol(es) encontrado(s)
                                        <% } else { %>
                                            0 roles encontrados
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
                                            <th>Descripción</th>
                                            <th class="text-end">Acciones</th>
                                        </tr>
                                    </thead>

                                    <tbody>

                                        <% if (listaRolesVista != null && !listaRolesVista.isEmpty()) { %>

                                            <% for (RolDTO rolItem : listaRolesVista) { %>

                                                <tr>
                                                    <td class="fw-bold text-muted">
                                                        #<%=rolItem.getIdRol()%>
                                                    </td>

                                                    <td class="fw-bold text-dark">
                                                        <span class="status-pill status-info">
                                                            <i class="bi bi-shield-check"></i>
                                                            <%=rolItem.getNombre()%>
                                                        </span>
                                                    </td>

                                                    <td>
                                                        <%=rolItem.getDescripcion() != null && !rolItem.getDescripcion().trim().isEmpty()
                                                                ? rolItem.getDescripcion()
                                                                : "Sin descripción"%>
                                                    </td>

                                                    <td>
                                                        <div class="action-buttons">

                                                            <a href="<%=request.getContextPath()%>/SrvRolEditar?id=<%=rolItem.getIdRol()%>"
                                                               class="btn btn-outline-warning btn-icon"
                                                               title="Editar rol">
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
                                                        <i class="bi bi-people"></i>
                                                        <h5>No se encontraron roles</h5>
                                                        <p class="mb-0">
                                                            No hay roles registrados o la búsqueda no obtuvo resultados.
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