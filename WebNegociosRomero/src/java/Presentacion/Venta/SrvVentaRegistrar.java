package Presentacion.Venta;

import Control.VentaControl;
import Control.ClienteControl;
import Control.UsuarioControl;
import Control.ProductoControl;
import Control.MetodoPagoControl;
import Control.RepartidorControl;
import Control.InventarioControl;
import Control.ConfiguracionDeliveryControl;
import DTO.VentaDTO;
import DTO.DetalleVentaDTO;
import DTO.ClienteDTO;
import DTO.UsuarioDTO;
import DTO.ProductoDTO;
import DTO.MetodoPagoDTO;
import DTO.PagoDTO;
import DTO.PedidoDeliveryDTO;
import DTO.RepartidorDTO;
import DTO.InventarioDTO;
import DTO.ConfiguracionDeliveryDTO;
import Util.AuditoriaHelper;
import Util.DeliveryHorarioHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SrvVentaRegistrar", urlPatterns = {"/SrvVentaRegistrar"})
public class SrvVentaRegistrar extends HttpServlet {

    private final VentaControl controlVenta = new VentaControl();
    private final ClienteControl controlCliente = new ClienteControl();
    private final UsuarioControl controlUsuario = new UsuarioControl();
    private final ProductoControl controlProducto = new ProductoControl();
    private final MetodoPagoControl controlMetodoPago = new MetodoPagoControl();
    private final RepartidorControl controlRepartidor = new RepartidorControl();
    private final InventarioControl controlInventario = new InventarioControl();
    private final ConfiguracionDeliveryControl controlConfiguracionDelivery = new ConfiguracionDeliveryControl();

    private void cargarCombos(HttpServletRequest request) throws Exception {
        List<ClienteDTO> listaClientes = controlCliente.listar("");
        List<UsuarioDTO> listaUsuarios = controlUsuario.listar("");
        List<ProductoDTO> listaProductos = controlProducto.listar("");
        List<MetodoPagoDTO> listaMetodosPago = controlMetodoPago.listar("");

        request.setAttribute("listaClientes", listaClientes);
        request.setAttribute("listaUsuarios", listaUsuarios);
        request.setAttribute("listaProductos", listaProductos);
        request.setAttribute("listaMetodosPago", listaMetodosPago);
        request.setAttribute("configuracionDelivery", obtenerConfiguracionDelivery());
    }

    private ConfiguracionDeliveryDTO obtenerConfiguracionDelivery() throws Exception {
        ConfiguracionDeliveryDTO config = controlConfiguracionDelivery.obtenerActiva();

        if (config == null) {
            List<ConfiguracionDeliveryDTO> configuraciones = controlConfiguracionDelivery.listar("");

            if (configuraciones != null) {
                for (ConfiguracionDeliveryDTO item : configuraciones) {
                    if (item.isActivo()) {
                        return item;
                    }
                }
            }
        }

        return config;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            cargarCombos(request);
            request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar datos para registrar venta: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
        }
    }

   @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    request.setCharacterEncoding("UTF-8");

    try {
        String serieComprobante = request.getParameter("txtSerie");
        String numComprobante = request.getParameter("txtNumero");
        String tipoComprobante = request.getParameter("cmbTipoComprobante");
        String tipoVenta = request.getParameter("cmbTipoVenta");
        String estadoVenta = "Delivery".equalsIgnoreCase(tipoVenta) ? "En preparacion" : "Lista";

        int idCliente = Integer.parseInt(request.getParameter("txtIdCliente"));
        int idUsuario = Integer.parseInt(request.getParameter("txtIdUsuario"));

        String[] productos = request.getParameterValues("txtIdProducto");
        String[] cantidades = request.getParameterValues("txtCantidad");
        String[] precios = request.getParameterValues("txtPrecioUnitario");

        if (productos == null || productos.length == 0) {
            cargarCombos(request);
            request.setAttribute("error", "Debe agregar al menos un producto a la venta.");
            request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
            return;
        }

        List<DetalleVentaDTO> listaDetalles = new ArrayList<>();

        double subtotalProductos = 0.00;

        for (int i = 0; i < productos.length; i++) {

            int idProducto = Integer.parseInt(productos[i]);
            int cantidad = Integer.parseInt(cantidades[i]);
            double precioUnitario = Double.parseDouble(precios[i].replace(",", "."));

            if (cantidad <= 0) {
                cargarCombos(request);
                request.setAttribute("error", "La cantidad de los productos debe ser mayor a cero.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            if (precioUnitario <= 0) {
                cargarCombos(request);
                request.setAttribute("error", "El precio de los productos debe ser mayor a cero.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            InventarioDTO inventario = controlInventario.buscarPorProducto(idProducto);

            if (inventario == null) {
                cargarCombos(request);
                request.setAttribute("error", "El producto seleccionado no tiene inventario registrado.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            if (inventario.getStockActual() < cantidad) {
                cargarCombos(request);
                request.setAttribute("error", "Stock insuficiente para el producto ID " + idProducto
                        + ". Disponible: " + inventario.getStockActual());
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            double subtotalDetalle = cantidad * precioUnitario;
            subtotalProductos += subtotalDetalle;

            DetalleVentaDTO detalle = new DetalleVentaDTO(
                    0,
                    cantidad,
                    precioUnitario,
                    subtotalDetalle,
                    idProducto,
                    0
            );

            listaDetalles.add(detalle);
        }

        boolean esDelivery = "DELIVERY".equalsIgnoreCase(tipoVenta);

        double costoDelivery = 0.00;
        PedidoDeliveryDTO pedidoDelivery = null;

        Timestamp fechaActual = new Timestamp(System.currentTimeMillis());

        if (esDelivery) {

            String direccionDelivery = request.getParameter("txtDireccionDelivery");
            String referenciaDelivery = request.getParameter("txtReferenciaDelivery");
            String costoDeliveryParam = request.getParameter("txtCostoDelivery");
            String latitudDelivery = request.getParameter("txtLatitudDelivery");
            String longitudDelivery = request.getParameter("txtLongitudDelivery");
            String distanciaDelivery = request.getParameter("txtDistanciaDelivery");
            String fechaEntregaParam = request.getParameter("txtFechaEntregaProgramada");
            String franjaHoraria = request.getParameter("cboFranjaHoraria");
            ConfiguracionDeliveryDTO configuracion = obtenerConfiguracionDelivery();

            if (configuracion == null || !configuracion.isActivo()) {
                cargarCombos(request);
                request.setAttribute("error", "El delivery no esta configurado o no se encuentra activo.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            if (direccionDelivery == null || direccionDelivery.trim().isEmpty()) {
                cargarCombos(request);
                request.setAttribute("error", "Debe ingresar la dirección de entrega para el delivery.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            if (costoDeliveryParam == null || costoDeliveryParam.trim().isEmpty()) {
                cargarCombos(request);
                request.setAttribute("error", "Debe calcular o ingresar el costo de delivery.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            costoDelivery = Double.parseDouble(costoDeliveryParam.replace(",", "."));
            double latitudEntrega = 0.00;
            double longitudEntrega = 0.00;
            double distanciaKm = 0.00;

            if (latitudDelivery == null || latitudDelivery.trim().isEmpty()
                    || longitudDelivery == null || longitudDelivery.trim().isEmpty()
                    || distanciaDelivery == null || distanciaDelivery.trim().isEmpty()) {
                cargarCombos(request);
                request.setAttribute("error", "Debe seleccionar la ubicación de entrega en el mapa.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            latitudEntrega = Double.parseDouble(latitudDelivery.replace(",", "."));
            longitudEntrega = Double.parseDouble(longitudDelivery.replace(",", "."));
            distanciaKm = Double.parseDouble(distanciaDelivery.replace(",", "."));

            if (distanciaKm > configuracion.getRadioMaximoKm()) {
                cargarCombos(request);
                request.setAttribute("error", "La ubicacion esta fuera de la zona de reparto. Maximo permitido: "
                        + String.format("%.2f", configuracion.getRadioMaximoKm()) + " km.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            if (fechaEntregaParam == null || fechaEntregaParam.trim().isEmpty()) {
                cargarCombos(request);
                request.setAttribute("error", "Debe seleccionar la fecha de entrega.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            if (franjaHoraria == null || franjaHoraria.trim().isEmpty()) {
                cargarCombos(request);
                request.setAttribute("error", "Debe seleccionar la franja horaria de entrega.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            Date fechaEntregaProgramada = Date.valueOf(fechaEntregaParam);
            String errorProgramacion = DeliveryHorarioHelper.validarProgramacion(
                    fechaEntregaProgramada,
                    franjaHoraria,
                    distanciaKm,
                    configuracion.getDiasMaxEntrega()
            );

            if (errorProgramacion != null) {
                cargarCombos(request);
                request.setAttribute("error", errorProgramacion);
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            if (costoDelivery < 0) {
                cargarCombos(request);
                request.setAttribute("error", "El costo de delivery no puede ser negativo.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            RepartidorDTO repartidorAsignado = controlRepartidor.obtenerDisponible();

            if (repartidorAsignado == null) {
                cargarCombos(request);
                request.setAttribute("error", "No hay repartidores activos disponibles para asignar el delivery.");
                request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
                return;
            }

            pedidoDelivery = new PedidoDeliveryDTO();

            pedidoDelivery.setDireccionEntrega(direccionDelivery);
            String referenciaMapa = "Mapa: " + latitudEntrega + ", " + longitudEntrega
                    + " | Distancia: " + String.format("%.2f", distanciaKm) + " km";
            pedidoDelivery.setReferencia(
                    referenciaDelivery != null && !referenciaDelivery.trim().isEmpty()
                            ? referenciaDelivery.trim() + " | " + referenciaMapa
                            : referenciaMapa
            );
            pedidoDelivery.setFechaPedido(fechaActual);
            pedidoDelivery.setEstadoPedido("Asignado");
            pedidoDelivery.setCostoEnvio(costoDelivery);
            pedidoDelivery.setIdVenta(0);
            pedidoDelivery.setIdRepartidor(repartidorAsignado.getIdRepartidor());
            pedidoDelivery.setLatitudEntrega(latitudEntrega);
            pedidoDelivery.setLongitudEntrega(longitudEntrega);
            pedidoDelivery.setDistanciaKm(distanciaKm);
            pedidoDelivery.setFechaEntregaProgramada(fechaEntregaProgramada);
            pedidoDelivery.setFechaEntregaEstimada(DeliveryHorarioHelper.fechaProgramadaComoTimestamp(fechaEntregaProgramada, franjaHoraria));
            pedidoDelivery.setFranjaHoraria(franjaHoraria.trim());
        }

        double igv = subtotalProductos * 0.18;
        double total = subtotalProductos + igv + costoDelivery;

        int idMetodoPago = Integer.parseInt(request.getParameter("cboMetodoPago"));

        String estadoPago = request.getParameter("cboEstadoPago");

        if (estadoPago == null || estadoPago.trim().isEmpty()) {
            estadoPago = "Procesado";
        }

        VentaDTO nuevaVenta = new VentaDTO(
                0,
                serieComprobante,
                numComprobante,
                tipoComprobante,
                tipoVenta,
                fechaActual,
                subtotalProductos,
                igv,
                total,
                idCliente,
                idUsuario,
                "Caja",
                estadoVenta
        );

        PagoDTO nuevoPago = new PagoDTO(
                0,
                total,
                fechaActual,
                estadoPago,
                0,
                idMetodoPago
        );

        boolean registrado;

        if (esDelivery) {

            registrado = controlVenta.registrarVentaCompletaConDelivery(
                    nuevaVenta,
                    listaDetalles,
                    nuevoPago,
                    pedidoDelivery
            );

        } else {

            registrado = controlVenta.registrarVentaConDetalle(
                    nuevaVenta,
                    listaDetalles,
                    nuevoPago
            );
        }

        if (registrado) {

            String accionAuditoria = "Registró una venta";
            if ("Delivery".equalsIgnoreCase(tipoVenta)) {
                accionAuditoria = "Registró una venta con delivery";
            }

            try {
                AuditoriaHelper.registrar(
                        request,
                        accionAuditoria,
                        "Venta"
                );
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            response.sendRedirect(request.getContextPath() + "/SrvVentaConsultar?mensaje=registrado");

        } else {
            cargarCombos(request);
            request.setAttribute("error", "No se pudo registrar la venta.");
            request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
        }

    } catch (Exception e) {
        e.printStackTrace();

        try {
            cargarCombos(request);
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        request.setAttribute("error", "Error al registrar venta: " + e.getMessage());
        request.getRequestDispatcher("/jsp/Venta/registrar.jsp").forward(request, response);
    }
}
}
