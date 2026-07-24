package Presentacion.Cliente;

import Control.ClienteControl;
import Control.PedidoDeliveryControl;
import Control.RepartidorControl;
import Control.VentaControl;
import DTO.ClienteDTO;
import DTO.PedidoDeliveryDTO;
import DTO.RepartidorDTO;
import DTO.VentaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvClienteMisPedidos", urlPatterns = {"/SrvClienteMisPedidos"})
public class SrvClienteMisPedidos extends HttpServlet {

    private final ClienteControl clienteControl = new ClienteControl();
    private final VentaControl ventaControl = new VentaControl();
    private final PedidoDeliveryControl pedidoControl = new PedidoDeliveryControl();
    private final RepartidorControl repartidorControl = new RepartidorControl();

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
                request.getRequestDispatcher("/jsp/Cliente/misPedidos.jsp").forward(request, response);
                return;
            }

            List<VentaDTO> listaVentas = ventaControl.listarPorCliente(cliente.getIdCliente());
            List<PedidoDeliveryDTO> listaPedidos = pedidoControl.listarPorCliente(cliente.getIdCliente(), listaVentas);
            List<RepartidorDTO> listaRepartidores = repartidorControl.listar("");

            session.setAttribute("idCliente", cliente.getIdCliente());
            session.setAttribute("nombreCliente", cliente.getNombre());

            request.setAttribute("cliente", cliente);
            request.setAttribute("listaVentas", listaVentas);
            request.setAttribute("listaPedidos", listaPedidos);
            request.setAttribute("listaRepartidores", listaRepartidores);
            request.getRequestDispatcher("/jsp/Cliente/misPedidos.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "No se pudieron cargar tus pedidos: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Cliente/misPedidos.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
