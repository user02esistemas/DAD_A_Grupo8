<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>

<%@page import="DTO.VentaDTO"%>
<%@page import="DTO.ClienteDTO"%>
<%@page import="DTO.UsuarioDTO"%>
<%@page import="DTO.DetalleVentaDTO"%>
<%@page import="DTO.ProductoDTO"%>
<%@page import="DTO.PagoDTO"%>
<%@page import="DTO.MetodoPagoDTO"%>
<%@page import="DTO.PedidoDeliveryDTO"%>
<%@page import="DTO.RepartidorDTO"%>

<%
    VentaDTO ventaVista = (VentaDTO) request.getAttribute("venta");
    ClienteDTO clienteVista = (ClienteDTO) request.getAttribute("cliente");
    UsuarioDTO usuarioVista = (UsuarioDTO) request.getAttribute("usuario");

    List<DetalleVentaDTO> listaDetallesVista = (List<DetalleVentaDTO>) request.getAttribute("listaDetalles");
    List<ProductoDTO> listaProductosVista = (List<ProductoDTO>) request.getAttribute("listaProductos");

    PagoDTO pagoVista = (PagoDTO) request.getAttribute("pago");
    MetodoPagoDTO metodoPagoVista = (MetodoPagoDTO) request.getAttribute("metodoPago");

    PedidoDeliveryDTO pedidoDeliveryVista = (PedidoDeliveryDTO) request.getAttribute("pedidoDelivery");
    RepartidorDTO repartidorVista = (RepartidorDTO) request.getAttribute("repartidor");

    Map<Integer, String> mapaProductos = new HashMap<>();

    if (listaProductosVista != null) {
        for (ProductoDTO productoItem : listaProductosVista) {
            mapaProductos.put(productoItem.getIdProducto(), productoItem.getNombre());
        }
    }

    String tipoDocumento = "VOUCHER DE VENTA";

    if (ventaVista != null && ventaVista.getTipoComprobante() != null) {

        String tipo = ventaVista.getTipoComprobante().trim().toUpperCase();

        if (tipo.contains("FACTURA")) {
            tipoDocumento = "FACTURA";
        } else if (tipo.contains("BOLETA")) {
            tipoDocumento = "BOLETA DE VENTA";
        } else if (tipo.contains("TICKET")) {
            tipoDocumento = "TICKET DE VENTA";
        } else {
            tipoDocumento = "VOUCHER DE VENTA";
        }
    }

    String estadoVentaVista = "Registrada";
    String origenVentaVista = "Caja";

    if (ventaVista != null) {
        if (ventaVista.getEstadoVenta() != null && !ventaVista.getEstadoVenta().trim().isEmpty()) {
            estadoVentaVista = ventaVista.getEstadoVenta();
        }

        if (ventaVista.getOrigenVenta() != null && !ventaVista.getOrigenVenta().trim().isEmpty()) {
            origenVentaVista = ventaVista.getOrigenVenta();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><%=tipoDocumento%> - Negocios Romero</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f1f5f9;
            font-family: Arial, sans-serif;
            color: #0f172a;
        }

        .voucher-wrapper {
            max-width: 850px;
            margin: 30px auto;
        }

        .voucher-card {
            background: #ffffff;
            border-radius: 18px;
            border: 1px solid #e5e7eb;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.12);
            overflow: hidden;
        }

        .voucher-header {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            padding: 28px 32px;
            border-bottom: 2px solid #0f172a;
        }

        .company-title {
            font-size: 28px;
            font-weight: 900;
            margin: 0;
            letter-spacing: .5px;
        }

        .company-subtitle {
            color: #64748b;
            margin: 4px 0;
            font-size: 14px;
        }

        .document-box {
            border: 2px solid #0f172a;
            border-radius: 14px;
            padding: 18px 24px;
            text-align: center;
            min-width: 250px;
        }

        .document-box h2 {
            font-size: 22px;
            font-weight: 900;
            margin: 0;
        }

        .document-box .document-number {
            font-size: 17px;
            font-weight: 700;
            margin-top: 8px;
        }

        .voucher-body {
            padding: 28px 32px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 24px;
        }

        .info-item {
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            padding: 12px 14px;
            background: #f8fafc;
        }

        .info-item small {
            display: block;
            color: #64748b;
            font-weight: 800;
            font-size: 11px;
            text-transform: uppercase;
            margin-bottom: 4px;
        }

        .info-item strong {
            font-size: 15px;
        }

        .voucher-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 18px;
        }

        .voucher-table th {
            background: #0f172a;
            color: white;
            padding: 12px;
            font-size: 13px;
            text-align: left;
        }

        .voucher-table td {
            padding: 12px;
            border-bottom: 1px solid #e5e7eb;
            font-size: 14px;
        }

        .voucher-table .text-end {
            text-align: right;
        }

        .voucher-table .text-center {
            text-align: center;
        }

        .totals-box {
            width: 360px;
            margin-left: auto;
            margin-top: 24px;
            border: 1px solid #e5e7eb;
            border-radius: 14px;
            overflow: hidden;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 16px;
            border-bottom: 1px solid #e5e7eb;
        }

        .total-row:last-child {
            border-bottom: none;
        }

        .total-main {
            background: #0f172a;
            color: white;
            font-size: 20px;
            font-weight: 900;
        }

        .delivery-box {
            margin-top: 24px;
            border: 1px dashed #94a3b8;
            border-radius: 14px;
            padding: 16px;
            background: #f8fafc;
        }

        .footer-note {
            text-align: center;
            padding: 20px 32px 28px;
            color: #64748b;
            font-size: 13px;
        }

        .action-bar {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-bottom: 16px;
        }

        @media print {
            body {
                background: white;
            }

            .voucher-wrapper {
                margin: 0;
                max-width: 100%;
            }

            .voucher-card {
                box-shadow: none;
                border: none;
                border-radius: 0;
            }

            .action-bar {
                display: none !important;
            }
        }
    </style>
    <link href="<%=request.getContextPath()%>/css/ui-tienda.css?v=20260717-blue" rel="stylesheet">
</head>

<body>

<div class="voucher-wrapper">

    <div class="action-bar">
        <% if (ventaVista != null) { %>
            <a href="<%=request.getContextPath()%>/SrvVentaDetalle?idVenta=<%=ventaVista.getIdVenta()%>"
               class="btn btn-outline-secondary">
                Volver
            </a>
        <% } else { %>
            <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
               class="btn btn-outline-secondary">
                Volver
            </a>
        <% } %>

        <button type="button" class="btn btn-dark" onclick="window.print();">
            Imprimir / Guardar PDF
        </button>
    </div>

    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger">
            <strong>Error:</strong> <%=request.getAttribute("error")%>
        </div>
    <% } %>

    <% if (ventaVista == null) { %>

        <div class="voucher-card">
            <div class="voucher-body text-center">
                <h3>No se encontró la venta</h3>
                <p>No fue posible generar el comprobante.</p>

                <a href="<%=request.getContextPath()%>/SrvVentaConsultar"
                   class="btn btn-primary">
                    Volver a ventas
                </a>
            </div>
        </div>

    <% } else { %>

        <div class="voucher-card">

            <div class="voucher-header">

                <div>
                    <h1 class="company-title">NEGOCIOS ROMERO</h1>
                    <p class="company-subtitle">Sistema de ventas y gestión comercial</p>
                    <p class="company-subtitle">Chiclayo - Perú</p>
                    <p class="company-subtitle">RUC: 00000000000</p>
                </div>

                <div class="document-box">
                    <h2><%=tipoDocumento%></h2>
                    <div class="document-number">
                        <%=ventaVista.getSerieComprobante()%> - <%=ventaVista.getNumComprobante()%>
                    </div>
                </div>

            </div>

            <div class="voucher-body">

                <div class="info-grid">

                    <div class="info-item">
                        <small>Cliente</small>
                        <strong>
                            <%=clienteVista != null ? clienteVista.getNombre() : "Cliente ID " + ventaVista.getIdCliente()%>
                        </strong>
                    </div>

                    <div class="info-item">
                        <small>Fecha de emisión</small>
                        <strong><%=ventaVista.getFecha()%></strong>
                    </div>

                    <div class="info-item">
                        <small>Vendedor</small>
                        <strong>
                            <%=usuarioVista != null ? usuarioVista.getUsername() : "Usuario ID " + ventaVista.getIdUsuario()%>
                        </strong>
                    </div>

                    <div class="info-item">
                        <small>Tipo de venta</small>
                        <strong><%=ventaVista.getTipoVenta()%></strong>
                    </div>

                    <div class="info-item">
                        <small>Estado venta</small>
                        <strong><%=estadoVentaVista%></strong>
                    </div>

                    <div class="info-item">
                        <small>Origen</small>
                        <strong><%=origenVentaVista%></strong>
                    </div>

                    <div class="info-item">
                        <small>Método de pago</small>
                        <strong>
                            <%=metodoPagoVista != null ? metodoPagoVista.getNombre() : "No registrado"%>
                        </strong>
                    </div>

                    <div class="info-item">
                        <small>Estado pago</small>
                        <strong>
                            <%=pagoVista != null && "Procesado".equalsIgnoreCase(pagoVista.getEstado()) ? "Pagado" : (pagoVista != null ? pagoVista.getEstado() : "No registrado")%>
                        </strong>
                    </div>

                </div>

                <table class="voucher-table">

                    <thead>
                        <tr>
                            <th>Producto</th>
                            <th class="text-center">Cant.</th>
                            <th class="text-end">P. Unit.</th>
                            <th class="text-end">Subtotal</th>
                        </tr>
                    </thead>

                    <tbody>

                        <% if (listaDetallesVista != null && !listaDetallesVista.isEmpty()) { %>

                            <% for (DetalleVentaDTO detalleItem : listaDetallesVista) { %>

                                <%
                                    String nombreProducto = mapaProductos.get(detalleItem.getIdProducto());

                                    if (nombreProducto == null) {
                                        nombreProducto = "Producto ID " + detalleItem.getIdProducto();
                                    }
                                %>

                                <tr>
                                    <td><%=nombreProducto%></td>
                                    <td class="text-center"><%=detalleItem.getCantidad()%></td>
                                    <td class="text-end">S/. <%=String.format("%.2f", detalleItem.getPrecioUnitario())%></td>
                                    <td class="text-end">S/. <%=String.format("%.2f", detalleItem.getSubtotal())%></td>
                                </tr>

                            <% } %>

                        <% } else { %>

                            <tr>
                                <td colspan="4" class="text-center">
                                    No hay productos registrados.
                                </td>
                            </tr>

                        <% } %>

                    </tbody>

                </table>

                <div class="totals-box">

                    <div class="total-row">
                        <span>Subtotal</span>
                        <strong>S/. <%=String.format("%.2f", ventaVista.getSubtotal())%></strong>
                    </div>

                    <div class="total-row">
                        <span>IGV 18%</span>
                        <strong>S/. <%=String.format("%.2f", ventaVista.getIgv())%></strong>
                    </div>

                    <% if (pedidoDeliveryVista != null) { %>
                        <div class="total-row">
                            <span>Delivery</span>
                            <strong>S/. <%=String.format("%.2f", pedidoDeliveryVista.getCostoEnvio())%></strong>
                        </div>
                    <% } %>

                    <div class="total-row total-main">
                        <span>Total</span>
                        <strong>S/. <%=String.format("%.2f", ventaVista.getTotal())%></strong>
                    </div>

                </div>

                <% if (pedidoDeliveryVista != null) { %>

                    <div class="delivery-box">
                        <strong>Datos de delivery</strong>
                        <div class="mt-2">
                            <strong>Dirección:</strong> <%=pedidoDeliveryVista.getDireccionEntrega()%>
                        </div>

                        <div>
                            <strong>Referencia:</strong>
                            <%=pedidoDeliveryVista.getReferencia() != null && !pedidoDeliveryVista.getReferencia().trim().isEmpty()
                                    ? pedidoDeliveryVista.getReferencia()
                                    : "Sin referencia"%>
                        </div>

                        <div>
                            <strong>Repartidor:</strong>
                            <%=repartidorVista != null ? repartidorVista.getNombre() : "Sin asignar"%>
                        </div>

                        <div>
                            <strong>Estado:</strong> <%=pedidoDeliveryVista.getEstadoPedido()%>
                        </div>
                    </div>

                <% } %>

            </div>

            <div class="footer-note">
                Gracias por su compra. Este comprobante fue generado por el sistema Web Negocios Romero.
            </div>

        </div>

    <% } %>

</div>

</body>
</html>
