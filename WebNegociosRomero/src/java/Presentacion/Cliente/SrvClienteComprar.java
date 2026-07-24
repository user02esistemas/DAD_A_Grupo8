package Presentacion.Cliente;

import Control.ClienteControl;
import Control.ConfiguracionDeliveryControl;
import Control.InventarioControl;
import Control.MetodoPagoControl;
import Control.PedidoDeliveryControl;
import Control.ProductoControl;
import Control.RepartidorControl;
import Control.VentaControl;
import DTO.ClienteDTO;
import DTO.ConfiguracionDeliveryDTO;
import DTO.DetalleVentaDTO;
import DTO.InventarioDTO;
import DTO.MetodoPagoDTO;
import DTO.PagoDTO;
import DTO.PedidoDeliveryDTO;
import DTO.ProductoDTO;
import DTO.RepartidorDTO;
import DTO.VentaDTO;
import Util.AuditoriaHelper;
import Util.DeliveryHorarioHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.security.SecureRandom;
import java.sql.Date;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SrvClienteComprar", urlPatterns = {"/SrvClienteComprar"})
public class SrvClienteComprar extends HttpServlet {

    private final ClienteControl clienteControl = new ClienteControl();
    private final ProductoControl productoControl = new ProductoControl();
    private final MetodoPagoControl metodoPagoControl = new MetodoPagoControl();
    private final RepartidorControl repartidorControl = new RepartidorControl();
    private final PedidoDeliveryControl pedidoControl = new PedidoDeliveryControl();
    private final ConfiguracionDeliveryControl configuracionDeliveryControl = new ConfiguracionDeliveryControl();
    private final VentaControl ventaControl = new VentaControl();
    private final InventarioControl inventarioControl = new InventarioControl();
    private static final SecureRandom RANDOM = new SecureRandom();

    private ClienteDTO obtenerClienteSesion(HttpSession session) throws Exception {
        int idUsuario = Integer.parseInt(session.getAttribute("idUsuario").toString());
        String correo = session.getAttribute("correo") != null
                ? session.getAttribute("correo").toString()
                : null;

        return clienteControl.buscarPorUsuarioOCorreo(idUsuario, correo);
    }

    private void cargarDatos(HttpServletRequest request) throws Exception {
        List<ProductoDTO> productosActivos = productoControl.listar("");

        List<MetodoPagoDTO> metodosActivos = new ArrayList<>();

        for (MetodoPagoDTO metodo : metodoPagoControl.listar("")) {
            if (metodo.isActivo()) {
                metodosActivos.add(metodo);
            }
        }

        request.setAttribute("listaProductos", productosActivos);
        request.setAttribute("listaMetodosPago", metodosActivos);
        request.setAttribute("listaInventario", inventarioControl.listar(""));
        request.setAttribute("configuracionDelivery", obtenerConfiguracionDelivery());
    }

    private ConfiguracionDeliveryDTO obtenerConfiguracionDelivery() throws Exception {
        ConfiguracionDeliveryDTO config = configuracionDeliveryControl.obtenerActiva();

        if (config == null) {
            List<ConfiguracionDeliveryDTO> configuraciones = configuracionDeliveryControl.listar("");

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

    private RepartidorDTO obtenerRepartidorMenorCarga() throws Exception {
        List<RepartidorDTO> repartidores = repartidorControl.listar("");
        List<PedidoDeliveryDTO> pedidos = pedidoControl.listar("");

        RepartidorDTO seleccionado = null;
        int menorCarga = Integer.MAX_VALUE;

        if (repartidores == null) {
            return null;
        }

        for (RepartidorDTO repartidor : repartidores) {
            if (!repartidor.isActivo() || !repartidor.isDisponible()) {
                continue;
            }

            int carga = 0;

            if (pedidos != null) {
                for (PedidoDeliveryDTO pedido : pedidos) {
                    if (pedido.getIdRepartidor() != null
                            && pedido.getIdRepartidor() == repartidor.getIdRepartidor()
                            && esPedidoActivo(pedido.getEstadoPedido())) {
                        carga++;
                    }
                }
            }

            if (seleccionado == null || carga < menorCarga) {
                seleccionado = repartidor;
                menorCarga = carga;
            }
        }

        return seleccionado;
    }

    private boolean esPedidoActivo(String estado) {
        return "Pendiente".equalsIgnoreCase(estado)
                || "Asignado".equalsIgnoreCase(estado)
                || "En camino".equalsIgnoreCase(estado);
    }

    private String generarCodigoConfirmacion() {
        int codigo = 100000 + RANDOM.nextInt(900000);
        return String.valueOf(codigo);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp?sesion=expirada");
            return;
        }

        try {
            ClienteDTO cliente = obtenerClienteSesion(session);

            if (cliente != null) {
                session.setAttribute("idCliente", cliente.getIdCliente());
                session.setAttribute("nombreCliente", cliente.getNombre());
            }

            cargarDatos(request);
            request.setAttribute("cliente", cliente);
            request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "No se pudo cargar la tienda: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp?sesion=expirada");
            return;
        }

        try {
            ClienteDTO cliente = obtenerClienteSesion(session);

            if (cliente == null) {
                cargarDatos(request);
                request.setAttribute("error", "Tu usuario cliente no esta vinculado a un registro de cliente.");
                request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                return;
            }

            String tipoEntrega = request.getParameter("cmbTipoEntrega");
            boolean esDelivery = "Delivery".equalsIgnoreCase(tipoEntrega);
            String tipoVenta = esDelivery ? "Delivery" : "Tienda";

            String[] productos = request.getParameterValues("txtIdProducto");
            String[] cantidades = request.getParameterValues("txtCantidad");
            String[] precios = request.getParameterValues("txtPrecioUnitario");

            if (productos == null || productos.length == 0) {
                cargarDatos(request);
                request.setAttribute("cliente", cliente);
                request.setAttribute("error", "Agrega al menos un producto para comprar.");
                request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                return;
            }

            List<DetalleVentaDTO> detalles = new ArrayList<>();
            double subtotal = 0.00;

            for (int i = 0; i < productos.length; i++) {
                int idProducto = Integer.parseInt(productos[i]);
                int cantidad = Integer.parseInt(cantidades[i]);
                double precio = Double.parseDouble(precios[i].replace(",", "."));

                if (cantidad <= 0 || precio <= 0) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "Revisa las cantidades y precios de tu compra.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                InventarioDTO inventario = inventarioControl.buscarPorProducto(idProducto);

                if (inventario == null) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "Este producto todavia no tiene stock registrado.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                if (inventario.getStockActual() < cantidad) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "Stock insuficiente. Disponible: " + inventario.getStockActual());
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                double subtotalDetalle = cantidad * precio;
                subtotal += subtotalDetalle;

                detalles.add(new DetalleVentaDTO(0, cantidad, precio, subtotalDetalle, idProducto, 0));
            }

            Timestamp fechaActual = new Timestamp(System.currentTimeMillis());
            double costoDelivery = 0.00;
            PedidoDeliveryDTO pedidoDelivery = null;

            if (esDelivery) {
                ConfiguracionDeliveryDTO configuracion = obtenerConfiguracionDelivery();

                if (configuracion == null || !configuracion.isActivo()) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "El delivery no esta configurado o no se encuentra activo.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                String direccion = request.getParameter("txtDireccionDelivery");
                String referencia = request.getParameter("txtReferenciaDelivery");
                String latitud = request.getParameter("txtLatitudDelivery");
                String longitud = request.getParameter("txtLongitudDelivery");
                String distancia = request.getParameter("txtDistanciaDelivery");
                String fechaEntregaParam = request.getParameter("txtFechaEntregaProgramada");
                String franjaHoraria = request.getParameter("cboFranjaHoraria");

                if (direccion == null || direccion.trim().isEmpty()) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "Ingresa la direccion de entrega.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                if (latitud == null || latitud.trim().isEmpty()
                        || longitud == null || longitud.trim().isEmpty()
                        || distancia == null || distancia.trim().isEmpty()) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "Selecciona tu ubicacion de entrega en el mapa.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                double latitudEntrega = Double.parseDouble(latitud.replace(",", "."));
                double longitudEntrega = Double.parseDouble(longitud.replace(",", "."));
                double distanciaKm = Double.parseDouble(distancia.replace(",", "."));

                if (distanciaKm > configuracion.getRadioMaximoKm()) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "Tu ubicacion esta fuera de la zona de reparto. Maximo permitido: "
                            + String.format("%.2f", configuracion.getRadioMaximoKm()) + " km.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                if (fechaEntregaParam == null || fechaEntregaParam.trim().isEmpty()) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "Selecciona la fecha en la que deseas recibir tu pedido.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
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
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", errorProgramacion);
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                if (franjaHoraria == null || franjaHoraria.trim().isEmpty()) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "Selecciona una franja horaria de entrega.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                costoDelivery = configuracion.getCostoBase() + (distanciaKm * configuracion.getCostoPorKm());

                if (costoDelivery <= 0) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "No se pudo calcular el costo del delivery. Selecciona tu ubicacion en el mapa.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                RepartidorDTO repartidor = obtenerRepartidorMenorCarga();

                if (repartidor == null) {
                    cargarDatos(request);
                    request.setAttribute("cliente", cliente);
                    request.setAttribute("error", "No hay repartidores disponibles en este momento.");
                    request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
                    return;
                }

                pedidoDelivery = new PedidoDeliveryDTO();
                pedidoDelivery.setDireccionEntrega(direccion);
                String referenciaMapa = "Mapa: " + latitudEntrega + ", " + longitudEntrega + " | Distancia: "
                        + String.format("%.2f", distanciaKm) + " km";
                pedidoDelivery.setReferencia(
                        referencia != null && !referencia.trim().isEmpty()
                                ? referencia.trim() + " | " + referenciaMapa
                                : referenciaMapa
                );
                pedidoDelivery.setFechaPedido(fechaActual);
                pedidoDelivery.setEstadoPedido("Asignado");
                pedidoDelivery.setCostoEnvio(costoDelivery);
                pedidoDelivery.setIdVenta(0);
                pedidoDelivery.setIdRepartidor(repartidor.getIdRepartidor());
                pedidoDelivery.setLatitudEntrega(latitudEntrega);
                pedidoDelivery.setLongitudEntrega(longitudEntrega);
                pedidoDelivery.setDistanciaKm(distanciaKm);
                pedidoDelivery.setFechaEntregaProgramada(fechaEntregaProgramada);
                pedidoDelivery.setFechaEntregaEstimada(DeliveryHorarioHelper.fechaProgramadaComoTimestamp(fechaEntregaProgramada, franjaHoraria));
                pedidoDelivery.setFranjaHoraria(franjaHoraria.trim());
                pedidoDelivery.setCodigoConfirmacion(generarCodigoConfirmacion());
            }

            double igv = subtotal * 0.18;
            double total = subtotal + igv + costoDelivery;
            int idUsuarioCliente = Integer.parseInt(session.getAttribute("idUsuario").toString());
            int idMetodoPago = Integer.parseInt(request.getParameter("cboMetodoPago"));

            VentaDTO venta = new VentaDTO(
                    0,
                    "WEB",
                    String.valueOf(System.currentTimeMillis()).substring(5),
                    "Boleta",
                    tipoVenta,
                    fechaActual,
                    subtotal,
                    igv,
                    total,
                    cliente.getIdCliente(),
                    idUsuarioCliente,
                    "ClienteWeb",
                    esDelivery ? "En preparacion" : "Lista"
            );

            PagoDTO pago = new PagoDTO(0, total, fechaActual, "Procesado", 0, idMetodoPago);

            boolean registrado = esDelivery
                    ? ventaControl.registrarVentaCompletaConDelivery(venta, detalles, pago, pedidoDelivery)
                    : ventaControl.registrarVentaConDetalle(venta, detalles, pago);

            if (registrado) {
                try {
                    AuditoriaHelper.registrar(request, "Registro compra cliente web", "Venta");
                } catch (Exception ex) {
                    ex.printStackTrace();
                }

                response.sendRedirect(request.getContextPath() + "/SrvClienteMisCompras?mensaje=compra");
                return;
            }

            cargarDatos(request);
            request.setAttribute("cliente", cliente);
            request.setAttribute("error", "No se pudo registrar tu compra.");
            request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            try {
                cargarDatos(request);
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            request.setAttribute("error", "Error al registrar tu compra: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Cliente/comprar.jsp").forward(request, response);
        }
    }
}
