<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.UsuarioDTO"%>

<%
    request.setAttribute("tituloPagina", "Usuarios");
    request.setAttribute("subtituloPagina", "Gestión de accesos y roles del sistema");
    request.setAttribute("menuActivo", "usuarios");

    List<UsuarioDTO> listaUsuariosVista = (List<UsuarioDTO>) request.getAttribute("listaUsuarios");
    String buscarUsuario = (String) request.getAttribute("buscar");

    if (buscarUsuario == null) {
        buscarUsuario = "";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Usuarios - Negocios Romero</title>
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
                            <i class="bi bi-shield-lock"></i>
                        </div>

                        <div>
                            <h3>Mantenimiento de Usuarios</h3>
                            <p>Administre usuarios, correos, roles y estado de acceso al sistema.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">

                        <a href="<%=request.getContextPath()%>/SrvRolConsultar"
                           class="btn btn-outline-primary">
                            <i class="bi bi-people"></i> Roles
                        </a>

                        <a href="<%=request.getContextPath()%>/SrvUsuarioRegistrar"
                           class="btn btn-primary">
                            <i class="bi bi-plus-circle"></i> Nuevo Usuario
                        </a>

                    </div>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%=request.getAttribute("error")%>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvUsuarioConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por usuario, correo o rol..."
                                       value="<%=buscarUsuario%>">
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
                            <h5>Listado de usuarios</h5>
                            <span>
                                <% if (listaUsuariosVista != null) { %>
                                    <%=listaUsuariosVista.size()%> usuario(s) encontrado(s)
                                <% } else { %>
                                    0 usuarios encontrados
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Usuario</th>
                                    <th>Correo</th>
                                    <th>Estado</th>
                                    <th>Rol</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaUsuariosVista != null && !listaUsuariosVista.isEmpty()) { %>

                                    <% for (UsuarioDTO usuarioItem : listaUsuariosVista) { %>

                                        <%
                                            String nombreRolVista = "Rol ID " + usuarioItem.getIdRol();

                                            if (usuarioItem.getIdRol() == 1) {
                                                nombreRolVista = "Administrador";
                                            } else if (usuarioItem.getIdRol() == 2) {
                                                nombreRolVista = "Cajero";
                                            } else if (usuarioItem.getIdRol() == 3) {
                                                nombreRolVista = "Repartidor";
                                            }
                                        %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=usuarioItem.getIdUsuario()%>
                                            </td>

                                            <td class="fw-bold text-dark">
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-person-circle"></i>
                                                    <%=usuarioItem.getUsername()%>
                                                </span>
                                            </td>

                                            <td>
                                                <%=usuarioItem.getCorreo()%>
                                            </td>

                                            <td>
                                                <% if (usuarioItem.isActivo()) { %>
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
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-shield-check"></i>
                                                    <%=nombreRolVista%>
                                                </span>
                                            </td>

                                            <td>
                                                <div class="action-buttons">

                                                    <a href="<%=request.getContextPath()%>/SrvUsuarioEditar?id=<%=usuarioItem.getIdUsuario()%>"
                                                       class="btn btn-outline-warning btn-icon"
                                                       title="Editar usuario">
                                                        <i class="bi bi-pencil-square"></i>
                                                    </a>

                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="6">
                                            <div class="empty-state">
                                                <i class="bi bi-person-x"></i>
                                                <h5>No se encontraron usuarios</h5>
                                                <p class="mb-3">
                                                    No hay usuarios registrados o la búsqueda no obtuvo resultados.
                                                </p>

                                                <a href="<%=request.getContextPath()%>/SrvUsuarioRegistrar"
                                                   class="btn btn-primary">
                                                    <i class="bi bi-plus-circle"></i> Registrar primer usuario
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