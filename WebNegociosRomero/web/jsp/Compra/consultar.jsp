<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DTO.CompraDTO"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="DTO.ProveedorDTO"%>
<%@page import="DTO.UsuarioDTO"%>
<%
    request.setAttribute("tituloPagina", "Compras");
    request.setAttribute("subtituloPagina", "Historial y gestión de compras");
    request.setAttribute("menuActivo", "compras");

    List<CompraDTO> listaComprasVista = (List<CompraDTO>) request.getAttribute("listaCompras");
    
    List<ProveedorDTO> listaProveedoresVista = (List<ProveedorDTO>) request.getAttribute("listaProveedores");
    List<UsuarioDTO> listaUsuariosVista = (List<UsuarioDTO>) request.getAttribute("listaUsuarios");

    Map<Integer, String> mapaProveedores = new HashMap<>();
    Map<Integer, String> mapaUsuarios = new HashMap<>();

    if (listaProveedoresVista != null) {
        for (ProveedorDTO proveedorItem : listaProveedoresVista) {
            mapaProveedores.put(proveedorItem.getIdProveedor(), proveedorItem.getRazonSocial());
        }
    }

    if (listaUsuariosVista != null) {
        for (UsuarioDTO usuarioItem : listaUsuariosVista) {
            mapaUsuarios.put(usuarioItem.getIdUsuario(), usuarioItem.getUsername());
        }
    }

    String buscarCompra = "";

    if (request.getAttribute("valorBusqueda") != null) {
        buscarCompra = request.getAttribute("valorBusqueda").toString();
    } else if (request.getAttribute("buscar") != null) {
        buscarCompra = request.getAttribute("buscar").toString();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Compras - Negocios Romero</title>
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
                            <i class="bi bi-bag-check"></i>
                        </div>

                        <div>
                            <h3>Historial de Compras</h3>
                            <p>Consulte las compras registradas, comprobantes, montos y entrada al inventario.</p>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%=request.getContextPath()%>/SrvInventarioConsultar" class="btn btn-outline-primary">
                            <i class="bi bi-box-seam"></i> Inventario
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvMovimientoInventarioConsultar" class="btn btn-outline-primary">
                            <i class="bi bi-clipboard-data"></i> Kardex
                        </a>
                        <a href="<%=request.getContextPath()%>/SrvCompraRegistrar" class="btn btn-primary">
                            <i class="bi bi-plus-circle"></i> Nueva Compra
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

                <% if ("registrado".equalsIgnoreCase(request.getParameter("mensaje"))) { %>
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="bi bi-check-circle"></i>
                        Compra registrada correctamente.
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <div class="internal-toolbar">

                    <form action="<%=request.getContextPath()%>/SrvCompraConsultar"
                          method="GET"
                          class="row g-3 align-items-center">

                        <div class="col-lg-9 col-md-8">
                            <div class="search-box">
                                <i class="bi bi-search"></i>

                                <input type="text"
                                       name="txtBuscar"
                                       class="form-control"
                                       placeholder="Buscar por número o serie de comprobante..."
                                       value="<%=buscarCompra%>">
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
                            <h5>Listado de compras</h5>
                            <span>
                                <% if (listaComprasVista != null) { %>
                                    <%=listaComprasVista.size()%> compra(s) encontrada(s)
                                <% } else { %>
                                    0 compras encontradas
                                <% } %>
                            </span>
                        </div>
                    </div>

                    <div class="table-responsive">

                        <table class="table table-professional align-middle">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Comprobante</th>
                                    <th>Fecha Compra</th>
                                    <th class="text-end">Subtotal</th>
                                    <th class="text-end">IGV</th>
                                    <th class="text-end">Total</th>
                                    <th>Proveedor</th>
                                    <th>Usuario</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>

                            <tbody>

                                <% if (listaComprasVista != null && !listaComprasVista.isEmpty()) { %>

                                    <% for (CompraDTO compraItem : listaComprasVista) { %>

                                        <tr>
                                            <td class="fw-bold text-muted">
                                                #<%=compraItem.getIdCompra()%>
                                            </td>

                                            <td class="fw-bold text-dark">
                                                <span class="status-pill status-info">
                                                    <i class="bi bi-receipt"></i>
                                                    <%=compraItem.getSerieComprobante()%> - <%=compraItem.getNumeroComprobante()%>
                                                </span>
                                            </td>

                                            <td>
                                                <%=compraItem.getFechaCompra()%>
                                            </td>

                                            <td class="text-end">
                                                S/. <%=String.format("%.2f", compraItem.getSubtotal())%>
                                            </td>

                                            <td class="text-end">
                                                S/. <%=String.format("%.2f", compraItem.getIgv())%>
                                            </td>

                                            <td class="text-end fw-bold text-success">
                                                S/. <%=String.format("%.2f", compraItem.getTotal())%>
                                            </td>

                                            <td>
                                                <%
                                                    String nombreProveedor = mapaProveedores.get(compraItem.getIdProveedor());

                                                    if (nombreProveedor == null) {
                                                        nombreProveedor = "Proveedor ID " + compraItem.getIdProveedor();
                                                    }
                                                %>

                                                <span class="status-pill status-info">
                                                    <i class="bi bi-truck"></i>
                                                    <%=nombreProveedor%>
                                                </span>
                                            </td>

                                            <td>
                                                <%
                                                    String nombreUsuario = mapaUsuarios.get(compraItem.getIdUsuario());

                                                    if (nombreUsuario == null) {
                                                        nombreUsuario = "Usuario ID " + compraItem.getIdUsuario();
                                                    }
                                                %>

                                                <span class="status-pill status-info">
                                                    <i class="bi bi-person"></i>
                                                    <%=nombreUsuario%>
                                                </span>
                                            </td>

                                            <td>
                                                <div class="action-buttons">

                                                    <a href="<%=request.getContextPath()%>/SrvCompraDetalle?idCompra=<%=compraItem.getIdCompra()%>"
                                                        class="btn btn-outline-primary btn-icon"
                                                        title="Ver detalle de compra">
                                                         <i class="bi bi-eye"></i>
                                                     </a>

                                                    <a href="<%=request.getContextPath()%>/SrvCompraEliminar?id=<%=compraItem.getIdCompra()%>"
                                                       class="btn btn-outline-danger btn-icon"
                                                       title="Eliminar compra"
                                                       onclick="return confirm('¿Está completamente seguro de eliminar esta compra? Se borrará la cabecera.');">
                                                        <i class="bi bi-trash"></i>
                                                    </a>

                                                </div>
                                            </td>
                                        </tr>

                                    <% } %>

                                <% } else { %>

                                    <tr>
                                        <td colspan="9">
                                            <div class="empty-state">
                                                <i class="bi bi-bag-x"></i>
                                                <h5>No se encontraron compras</h5>
                                                <p class="mb-3">
                                                    No hay compras registradas o la búsqueda no obtuvo resultados.
                                                </p>

                                                <a href="<%=request.getContextPath()%>/SrvCompraRegistrar"
                                                   class="btn btn-primary">
                                                    <i class="bi bi-plus-circle"></i> Registrar primera compra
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
