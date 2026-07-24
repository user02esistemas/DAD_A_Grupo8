<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.ClienteDTO"%>

<%
    request.setAttribute("tituloPagina", "Clientes");
    request.setAttribute("subtituloPagina", "Gestión de clientes registrados");
    request.setAttribute("menuActivo", "clientes");

    String valorBusqueda = "";

    if (request.getAttribute("valorBusqueda") != null) {
        valorBusqueda = request.getAttribute("valorBusqueda").toString();
    } else if (request.getAttribute("buscar") != null) {
        valorBusqueda = request.getAttribute("buscar").toString();
    }

    List<ClienteDTO> lista = (List<ClienteDTO>) request.getAttribute("listaClientes");
    int idRolVista = 0;

    try {
        Object rolObjVista = session.getAttribute("idRol");
        if (rolObjVista != null) {
            idRolVista = Integer.parseInt(rolObjVista.toString());
        }
    } catch (Exception e) {
        idRolVista = 0;
    }

    boolean esAdminVista = idRolVista == 1;
    boolean esCajeroVista = idRolVista == 2;
    String tituloModulo = esCajeroVista ? "Clientes de caja" : "Mantenimiento de Clientes";
    String descripcionModulo = esCajeroVista
            ? "Consulta clientes y registra datos básicos cuando se necesiten para una venta en tienda."
            : "Consulta, registra, edita y administra la información de los clientes.";
    String textoBotonNuevo = esCajeroVista ? "Registrar cliente para venta" : "Nuevo Cliente";
    String textoListado = esCajeroVista ? "Clientes disponibles para venta" : "Listado de clientes";
    String textoAccionEditar = esCajeroVista ? "Corregir datos básicos" : "Editar cliente";
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Clientes - Negocios Romero</title>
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
                            <h3><%=tituloModulo%></h3>
                            <p><%=descripcionModulo%></p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvClienteRegistrar" class="btn btn-primary">
                        <i class="bi bi-plus-circle"></i> <%=textoBotonNuevo%>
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

                    <form action="<%=request.getContextPath()%>/SrvClienteConsultar" method="GET" class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por DNI/RUC, nombre, teléfono o correo..."
                                       value="<%=valorBusqueda%>">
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
                            <h5><%=textoListado%></h5>
                            <span>
                                <% if (lista != null) { %>
                                    <%=lista.size()%> registro(s) encontrado(s)
                                <% } else { %>
                                    0 registros encontrados
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>DNI / RUC</th>
                                    <th>Nombre / Razón Social</th>
                                    <th>Dirección</th>
                                    <th>Teléfono</th>
                                    <th>Correo</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (lista != null && !lista.isEmpty()) { %>

                                    <% for (ClienteDTO c : lista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%= c.getIdCliente() %>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-card-text"></i>
                                                    <%= c.getDniRuc() %>
                                                </span>
                                            </td>

                                            <td class="fw-bold text-dark">
                                                <%= c.getNombre() %>
                                            </td>

                                            <td>
                                                <%= c.getDireccion() != null ? c.getDireccion() : "Sin dirección" %>
                                            </td>

                                            <td>
                                                <%= c.getTelefono() != null ? c.getTelefono() : "Sin teléfono" %>
                                            </td>

                                            <td>
                                                <%= c.getCorreo() != null ? c.getCorreo() : "Sin correo" %>
                                            </td>

                                           <td>
                                                <div class="action-buttons">

                                                    <% if (esAdminVista || esCajeroVista) { %>
                                                        <a href="<%=request.getContextPath()%>/SrvClienteEditar?id=<%=c.getIdCliente()%>"
                                                           class="btn btn-outline-warning btn-icon"
                                                           title="<%=textoAccionEditar%>">
                                                            <i class="bi bi-pencil-square"></i>
                                                        </a>
                                                    <% } %>

                                                    <% if (esAdminVista) { %>
                                                        <a href="<%=request.getContextPath()%>/SrvClienteEliminar?id=<%=c.getIdCliente()%>"
                                                           class="btn btn-outline-danger btn-icon"
                                                           title="Eliminar cliente"
                                                           onclick="return confirmarEliminacion();">
                                                            <i class="bi bi-trash"></i>
                                                        </a>
                                                    <% } %>

                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="7">
                                            <div class="empty-state">
                                                <i class="bi bi-inbox"></i>
                                                <h5>No se encontraron clientes</h5>
                                                <p class="mb-3">
                                                    No hay registros disponibles o la búsqueda no obtuvo resultados.
                                                </p>

                                                <a href="<%=request.getContextPath()%>/SrvClienteRegistrar" class="btn btn-primary">
                                                    <i class="bi bi-plus-circle"></i> <%=textoBotonNuevo%>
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