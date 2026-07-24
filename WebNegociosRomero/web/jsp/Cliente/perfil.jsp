<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DTO.ClienteDTO"%>

<%
    request.setAttribute("tituloPagina", "Mi Perfil");
    request.setAttribute("subtituloPagina", "Datos registrados como cliente");
    request.setAttribute("menuActivo", "cliente-perfil");

    ClienteDTO cliente = (ClienteDTO) request.getAttribute("cliente");
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Mi Perfil - Negocios Romero</title>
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
                            <i class="bi bi-person-circle"></i>
                        </div>
                        <div>
                            <h3>Mi Perfil</h3>
                            <p>Consulta la informacion personal vinculada a tu cuenta.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%=request.getContextPath()%>/SrvDashboard" class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-left"></i> Volver al panel
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvClienteComprar" class="btn btn-outline-primary">
                            <i class="bi bi-basket2"></i> Comprar
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvClienteMisCompras" class="btn btn-primary">
                            <i class="bi bi-bag-check"></i> Ver mis compras
                        </a>
                    </div>
                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle"></i>
                        <%=request.getAttribute("error")%>
                    </div>
                <% } %>

                <% if (cliente == null) { %>
                    <div class="data-card">
                        <div class="empty-state">
                            <i class="bi bi-person-x"></i>
                            <h5>Cuenta sin cliente vinculado</h5>
                            <p>Solicita al administrador que vincule tu usuario con un registro de cliente.</p>
                        </div>
                    </div>
                <% } else { %>
                    <div class="row g-4">
                        <div class="col-xl-4">
                            <div class="data-card h-100">
                                <div class="data-card-header">
                                    <div>
                                        <h5><%=cliente.getNombre()%></h5>
                                        <span>Cliente #<%=cliente.getIdCliente()%></span>
                                    </div>
                                </div>
                                <div class="p-4">
                                    <div class="profile-avatar mb-3">
                                        <i class="bi bi-person"></i>
                                    </div>
                                    <p class="text-muted mb-0">
                                        Esta cuenta permite revisar compras realizadas y el seguimiento de pedidos delivery.
                                    </p>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-8">
                            <div class="data-card h-100">
                                <div class="data-card-header">
                                    <div>
                                        <h5>Datos de contacto</h5>
                                        <span>Informacion registrada en la bodega</span>
                                    </div>
                                </div>

                                <div class="table-responsive">
                                    <table class="table table-professional align-middle">
                                        <tbody>
                                            <tr>
                                                <th>DNI/RUC</th>
                                                <td><%=cliente.getDniRuc()%></td>
                                            </tr>
                                            <tr>
                                                <th>Nombre</th>
                                                <td><%=cliente.getNombre()%></td>
                                            </tr>
                                            <tr>
                                                <th>Direccion</th>
                                                <td><%=cliente.getDireccion()%></td>
                                            </tr>
                                            <tr>
                                                <th>Telefono</th>
                                                <td><%=cliente.getTelefono()%></td>
                                            </tr>
                                            <tr>
                                                <th>Correo</th>
                                                <td><%=cliente.getCorreo() != null ? cliente.getCorreo() : "Sin correo registrado"%></td>
                                            </tr>
                                        </tbody>
                                    </table>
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
