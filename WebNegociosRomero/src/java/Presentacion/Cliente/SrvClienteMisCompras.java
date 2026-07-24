package Presentacion.Cliente;

import Control.ClienteControl;
import Control.PagoControl;
import Control.PedidoDeliveryControl;
import Control.VentaControl;
import DTO.ClienteDTO;
import DTO.PagoDTO;
import DTO.PedidoDeliveryDTO;
import DTO.VentaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "SrvClienteMisCompras", urlPatterns = {"/SrvClienteMisCompras"})
public class SrvClienteMisCompras extends HttpServlet {

    private final ClienteControl clienteControl = new ClienteControl();
    private final VentaControl ventaControl = new VentaControl();
    private final PagoControl pagoControl = new PagoControl();
    private final PedidoDeliveryControl pedidoControl = new PedidoDeliveryControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp?sesion=expirada");
            return;
        }

        try {
            int idUsuario = Integer.parseInt(session.getAttribute("idUsuario").toString());
            String correo = session.getAttribute("correo") != null
                    ? session.getAttribute("correo").toString()
                    : null;

            ClienteDTO cliente = clienteControl.buscarPorUsuarioOCorreo(idUsuario, correo);

            if (cliente == null) {
                request.setAttribute("error", "No se encontro un cliente vinculado a esta cuenta.");
                request.getRequestDispatcher("/jsp/Cliente/misCompras.jsp").forward(request, response);
                return;
            }

            List<VentaDTO> listaVentas = ventaControl.listarPorCliente(cliente.getIdCliente());
            Map<Integer, PagoDTO> pagosPorVenta = new HashMap<>();
            Map<Integer, PedidoDeliveryDTO> pedidosPorVenta = new HashMap<>();

            for (VentaDTO venta : listaVentas) {
                PagoDTO pago = pagoControl.buscarPorVenta(venta.getIdVenta());

                if (pago != null) {
                    pagosPorVenta.put(venta.getIdVenta(), pago);
                }

                if ("Delivery".equalsIgnoreCase(venta.getTipoVenta())) {
                    PedidoDeliveryDTO pedido = pedidoControl.buscarPorVenta(venta.getIdVenta());

                    if (pedido != null) {
                        pedidosPorVenta.put(venta.getIdVenta(), pedido);
                    }
                }
            }

            session.setAttribute("idCliente", cliente.getIdCliente());
            session.setAttribute("nombreCliente", cliente.getNombre());

            request.setAttribute("cliente", cliente);
            request.setAttribute("listaVentas", listaVentas);
            request.setAttribute("pagosPorVenta", pagosPorVenta);
            request.setAttribute("pedidosPorVenta", pedidosPorVenta);
            request.getRequestDispatcher("/jsp/Cliente/misCompras.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "No se pudieron cargar tus compras: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Cliente/misCompras.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
