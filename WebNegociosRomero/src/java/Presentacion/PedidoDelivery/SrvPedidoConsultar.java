package Presentacion.PedidoDelivery;

import Control.PedidoDeliveryControl;
import Control.RepartidorControl;

import DTO.PedidoDeliveryDTO;
import DTO.RepartidorDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvPedidoConsultar", urlPatterns = {"/SrvPedidoConsultar"})
public class SrvPedidoConsultar extends HttpServlet {

    private static final int TAMANIO_PAGINA = 25;

    private final PedidoDeliveryControl controlPedido = new PedidoDeliveryControl();
    private final RepartidorControl controlRepartidor = new RepartidorControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");

            if (buscar == null) {
                buscar = "";
            }

            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("idRol") == null) {
                response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp");
                return;
            }

            int idRol = Integer.parseInt(session.getAttribute("idRol").toString());

            int pagina = obtenerPagina(request);
            int totalRegistros;
            int totalPaginas;
            List<PedidoDeliveryDTO> listaPedidos;

            /*
             * Rol 3 = Repartidor
             * El repartidor solo ve pedidos donde PedidoDelivery.idRepartidor
             * sea igual al idRepartidor guardado en sesión.
             */
            if (idRol == 3) {

                Object idRepartidorObj = session.getAttribute("idRepartidor");

                if (idRepartidorObj == null) {
                    request.setAttribute("error", "No se encontró el repartidor asociado a la sesión.");
                    request.setAttribute("listaPedidos", null);
                    request.setAttribute("listaRepartidores", controlRepartidor.listar(""));
                    request.setAttribute("buscar", buscar);

                    request.getRequestDispatcher("/jsp/PedidoDelivery/consultar.jsp").forward(request, response);
                    return;
                }

                int idRepartidor = Integer.parseInt(idRepartidorObj.toString());

                listaPedidos = controlPedido.listarPorRepartidor(idRepartidor);
                totalRegistros = listaPedidos.size();
                totalPaginas = 1;

            } else {

                /*
                 * Admin / Cajero ven todos.
                 */
                listaPedidos = controlPedido.listar(buscar, pagina, TAMANIO_PAGINA);
                totalRegistros = controlPedido.contar(buscar);
                totalPaginas = Math.max(1, (int) Math.ceil((double) totalRegistros / TAMANIO_PAGINA));
            }

            List<RepartidorDTO> listaRepartidores = controlRepartidor.listar("");

            request.setAttribute("listaPedidos", listaPedidos);
            request.setAttribute("listaRepartidores", listaRepartidores);
            request.setAttribute("buscar", buscar);
            request.setAttribute("paginaActual", pagina);
            request.setAttribute("totalPaginas", totalPaginas);
            request.setAttribute("totalRegistros", totalRegistros);

            request.getRequestDispatcher("/jsp/PedidoDelivery/consultar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("error", "Error al consultar pedidos delivery: " + e.getMessage());

            try {
                List<RepartidorDTO> listaRepartidores = controlRepartidor.listar("");
                request.setAttribute("listaRepartidores", listaRepartidores);
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            request.getRequestDispatcher("/jsp/PedidoDelivery/consultar.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private int obtenerPagina(HttpServletRequest request) {
        try {
            return Math.max(1, Integer.parseInt(request.getParameter("pagina")));
        } catch (Exception e) {
            return 1;
        }
    }
}
