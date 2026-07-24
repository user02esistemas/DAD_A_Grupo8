<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.ReporteDTO"%>

<%
    request.setAttribute("tituloPagina", "Reportes");
    request.setAttribute("subtituloPagina", "Consulta de reportes generados");
    request.setAttribute("menuActivo", "reportes");

    List<ReporteDTO> listaReportesVista = (List<ReporteDTO>) request.getAttribute("listaReportes");
    String buscarReporte = (String) request.getAttribute("buscar");

    if (buscarReporte == null) {
        buscarReporte = "";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Reportes - Negocios Romero</title>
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
                            <i class="bi bi-file-earmark-text"></i>
                        </div>

                        <div>
                            <h3>Consulta de Reportes</h3>
                            <p>Revise los reportes generados, su tipo, fecha y datos principales.</p>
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

                    <form action="<%=request.getContextPath()%>/SrvReporteConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar reporte..."
                                       value="<%=buscarReporte%>">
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
                            <h5>Listado de reportes</h5>
                            <span>
                                <% if (listaReportesVista != null) { %>
                                    <%=listaReportesVista.size()%> reporte(s) encontrado(s)
                                <% } else { %>
                                    0 reportes encontrados
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID Reporte</th>
                                    <th>Tipo Reporte</th>
                                    <th>Fecha Generación</th>
                                    <th>Datos</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaReportesVista != null && !listaReportesVista.isEmpty()) { %>

                                    <% for (ReporteDTO reporteItem : listaReportesVista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=reporteItem.getIdReporte()%>
                                            </td>

                                            <td>
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-file-earmark-bar-graph"></i>
                                                    <%=reporteItem.getTipoReporte()%>
                                                </span>
                                            </td>

                                            <td>
                                                <%=reporteItem.getFechaGeneracion()%>
                                            </td>

                                            <td class="fw-bold text-dark">
                                                <%=reporteItem.getDatos() != null && !reporteItem.getDatos().trim().isEmpty()
                                                        ? reporteItem.getDatos()
                                                        : "Sin datos registrados"%>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="4">
                                            <div class="empty-state">
                                                <i class="bi bi-file-earmark-x"></i>
                                                <h5>No se encontraron reportes</h5>
                                                <p class="mb-0">
                                                    No hay reportes registrados o la búsqueda no obtuvo resultados.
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