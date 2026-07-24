<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.AuditoriaDTO"%>

<%
    request.setAttribute("tituloPagina", "Auditoría");
    request.setAttribute("subtituloPagina", "Historial de acciones del sistema");
    request.setAttribute("menuActivo", "auditoria");

    List<AuditoriaDTO> listaAuditoriasVista = (List<AuditoriaDTO>) request.getAttribute("listaAuditorias");
    String buscarAuditoria = (String) request.getAttribute("buscar");

    if (buscarAuditoria == null) {
        buscarAuditoria = "";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Auditoría - Negocios Romero</title>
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
                            <i class="bi bi-clipboard-data"></i>
                        </div>

                        <div>
                            <h3>Historial de Auditoría</h3>
                            <p>Consulte las acciones realizadas por los usuarios dentro del sistema.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvDashboard"
                       class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver al Dashboard
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%=request.getAttribute("error")%>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvAuditoriaConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por usuario, acción, tabla o IP..."
                                       value="<%=buscarAuditoria%>">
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
                            <h5>Registros de auditoría</h5>
                            <span>
                                <% if (listaAuditoriasVista != null) { %>
                                    <%=listaAuditoriasVista.size()%> registro(s) encontrado(s)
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
                                    <th>Usuario</th>
                                    <th>Acción</th>
                                    <th>Tabla Afectada</th>
                                    <th>Fecha y Hora</th>
                                    <th>IP Terminal</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaAuditoriasVista != null && !listaAuditoriasVista.isEmpty()) { %>

                                    <% for (AuditoriaDTO auditoriaItem : listaAuditoriasVista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=auditoriaItem.getIdAuditoria()%>
                                            </td>

                                            <td class="fw-bold text-dark">
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-person-circle"></i>
                                                    <%=auditoriaItem.getUsuario()%>
                                                </span>
                                            </td>

                                            <td>
                                                <% if ("INSERTAR".equalsIgnoreCase(auditoriaItem.getAccion()) || "REGISTRAR".equalsIgnoreCase(auditoriaItem.getAccion())) { %>
                                                    <span class="status-pill status-active">
                                                        <i class="bi bi-plus-circle"></i>
                                                        <%=auditoriaItem.getAccion()%>
                                                    </span>
                                                <% } else if ("EDITAR".equalsIgnoreCase(auditoriaItem.getAccion()) || "ACTUALIZAR".equalsIgnoreCase(auditoriaItem.getAccion())) { %>
                                                    <span class="status-pill status-info">
                                                        <i class="bi bi-pencil-square"></i>
                                                        <%=auditoriaItem.getAccion()%>
                                                    </span>
                                                <% } else if ("ELIMINAR".equalsIgnoreCase(auditoriaItem.getAccion())) { %>
                                                    <span class="status-pill status-inactive">
                                                        <i class="bi bi-trash"></i>
                                                        <%=auditoriaItem.getAccion()%>
                                                    </span>
                                                <% } else { %>
                                                    <span class="status-pill status-warning">
                                                        <i class="bi bi-info-circle"></i>
                                                        <%=auditoriaItem.getAccion()%>
                                                    </span>
                                                <% } %>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-table"></i>
                                                    <%=auditoriaItem.getTablaAfectada()%>
                                                </span>
                                            </td>

                                            <td>
                                                <%=auditoriaItem.getFechaHora()%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-inactive">
                                                    <i class="bi bi-pc-display"></i>
                                                    <%=auditoriaItem.getIpTerminal()%>
                                                </span>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="6">
                                            <div class="empty-state">
                                                <i class="bi bi-clipboard-x"></i>
                                                <h5>No se encontraron registros de auditoría</h5>
                                                <p class="mb-0">
                                                    No hay acciones registradas o la búsqueda no obtuvo resultados.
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

        </section>

    </main>

</div>

<%@ include file="/WEB-INF/jspf/scripts.jspf" %>

</body>
</html>