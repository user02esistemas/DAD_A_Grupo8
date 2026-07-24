<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.MetodoPagoDTO"%>

<%
    request.setAttribute("tituloPagina", "Métodos de Pago");
    request.setAttribute("subtituloPagina", "Administración de métodos disponibles");
    request.setAttribute("menuActivo", "pagos");

    List<MetodoPagoDTO> listaMetodosVista = (List<MetodoPagoDTO>) request.getAttribute("listaMetodos");
    MetodoPagoDTO metodoPagoEditar = (MetodoPagoDTO) request.getAttribute("metodo");

    String buscarMetodo = (String) request.getAttribute("buscar");
    if (buscarMetodo == null) {
        buscarMetodo = "";
    }

    boolean editandoMetodo = metodoPagoEditar != null;
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Métodos de Pago - Negocios Romero</title>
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
                            <i class="bi bi-wallet2"></i>
                        </div>

                        <div>
                            <h3>Métodos de Pago</h3>
                            <p>Registre y administre las formas de pago utilizadas en las ventas.</p>
                        </div>
                    </div>

                    <a href="<%=request.getContextPath()%>/SrvDashboard"
                       class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Volver al panel
                    </a>

                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle"></i>
                        <strong>Error:</strong> <%= request.getAttribute("error") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <% if (request.getParameter("error") != null) { %>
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
                                <h5><%= editandoMetodo ? "Editar método" : "Registrar método" %></h5>
                                <p>
                                    <%= editandoMetodo ? "Actualice el método de pago seleccionado." : "Ingrese una nueva forma de pago." %>
                                </p>
                            </div>

                            <div class="form-panel-body">

                                <form action="<%=request.getContextPath()%>/<%= editandoMetodo ? "SrvMetodoPagoEditar" : "SrvMetodoPagoRegistrar" %>"
                                      method="POST"
                                      autocomplete="off">

                                    <% if (editandoMetodo) { %>
                                        <input type="hidden"
                                               name="txtId"
                                               value="<%=metodoPagoEditar.getIdMetodoPago()%>">
                                    <% } %>

                                    <div class="mb-3">
                                        <label class="form-label">
                                            Nombre del método <span class="text-danger">*</span>
                                        </label>

                                        <div class="login-input-group">
                                            <i class="bi bi-wallet2"></i>
                                            <input type="text"
                                                   name="txtNombre"
                                                   class="form-control"
                                                   placeholder="Ej. Efectivo, Yape, Tarjeta..."
                                                   value="<%= editandoMetodo ? metodoPagoEditar.getNombre() : "" %>"
                                                   required>
                                        </div>
                                    </div>

                                    <div class="form-check mb-3">
                                        <input type="checkbox"
                                               name="chkActivo"
                                               class="form-check-input"
                                               id="chkActivo"
                                               <%= (!editandoMetodo || metodoPagoEditar.isActivo()) ? "checked" : "" %>>

                                        <label class="form-check-label fw-bold" for="chkActivo">
                                            Método activo
                                        </label>
                                    </div>

                                    <div class="mini-note mb-3">
                                        <i class="bi bi-info-circle"></i>
                                        Los métodos activos estarán disponibles para registrar pagos.
                                    </div>

                                    <div class="form-actions">

                                        <% if (editandoMetodo) { %>
                                            <a href="<%=request.getContextPath()%>/SrvMetodoPagoConsultar"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-x-circle"></i> Cancelar
                                            </a>
                                        <% } else { %>
                                            <a href="<%=request.getContextPath()%>/SrvDashboard"
                                               class="btn btn-outline-secondary">
                                                <i class="bi bi-arrow-left"></i> Volver
                                            </a>
                                        <% } %>

                                        <button type="submit" class="btn btn-primary">
                                            <% if (editandoMetodo) { %>
                                                <i class="bi bi-arrow-repeat"></i> Actualizar Método
                                            <% } else { %>
                                                <i class="bi bi-save"></i> Guardar Método
                                            <% } %>
                                        </button>

                                    </div>

                                </form>

                            </div>

                        </div>

                    </div>

                    <div class="col-xl-8 col-lg-7">

                        <div class="internal-toolbar">

                            <form action="<%=request.getContextPath()%>/SrvMetodoPagoConsultar"
                                  method="GET"
                                  class="row g-3 align-items-center">

                                <div class="col-md-9">
                                    <div class="search-box">
                                        <i class="bi bi-search"></i>

                                        <input type="text"
                                               name="txtBuscar"
                                               class="form-control"
                                               placeholder="Buscar método de pago..."
                                               value="<%=buscarMetodo%>">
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
                                    <h5>Listado de métodos</h5>
                                    <span>
                                        <% if (listaMetodosVista != null) { %>
                                            <%=listaMetodosVista.size()%> método(s) encontrado(s)
                                        <% } else { %>
                                            0 métodos encontrados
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
                                            <th>Estado</th>
                                            <th class="text-end">Acciones</th>
                                        </tr>
                                    </thead>

                                    <tbody>

                                        <% if (listaMetodosVista != null && !listaMetodosVista.isEmpty()) { %>

                                            <% for (MetodoPagoDTO metodoItem : listaMetodosVista) { %>

                                                <tr>
                                                    <td class="fw-bold text-muted">
                                                        #<%=metodoItem.getIdMetodoPago()%>
                                                    </td>

                                                    <td class="fw-bold text-dark">
                                                        <span class="status-pill status-info">
                                                            <i class="bi bi-wallet2"></i>
                                                            <%=metodoItem.getNombre()%>
                                                        </span>
                                                    </td>

                                                    <td>
                                                        <% if (metodoItem.isActivo()) { %>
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
                                                        <div class="action-buttons">

                                                            <a href="<%=request.getContextPath()%>/SrvMetodoPagoEditar?id=<%=metodoItem.getIdMetodoPago()%>"
                                                               class="btn btn-outline-warning btn-icon"
                                                               title="Editar método">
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
                                                        <i class="bi bi-wallet2"></i>
                                                        <h5>No se encontraron métodos de pago</h5>
                                                        <p class="mb-0">
                                                            No hay métodos registrados o la búsqueda no obtuvo resultados.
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