package Presentacion.Venta;

import Control.VentaControl;
import Control.ClienteControl;
import Control.UsuarioControl;
import DTO.VentaDTO;
import DTO.ClienteDTO;
import DTO.UsuarioDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvVentaConsultar", urlPatterns = {"/SrvVentaConsultar"})
public class SrvVentaConsultar extends HttpServlet {

    private static final int TAMANIO_PAGINA = 25;

    private final VentaControl control = new VentaControl();
    private final ClienteControl controlCliente = new ClienteControl();
    private final UsuarioControl controlUsuario = new UsuarioControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");

            if (buscar == null) {
                buscar = "";
            }

            int pagina = obtenerPagina(request);
            List<VentaDTO> listaVentas = control.listar(buscar, pagina, TAMANIO_PAGINA);
            int totalRegistros = control.contar(buscar);
            int totalPaginas = Math.max(1, (int) Math.ceil((double) totalRegistros / TAMANIO_PAGINA));
            List<ClienteDTO> listaClientes = controlCliente.listar("");
            List<UsuarioDTO> listaUsuarios = controlUsuario.listar("");

            request.setAttribute("listaVentas", listaVentas);
            request.setAttribute("listaClientes", listaClientes);
            request.setAttribute("listaUsuarios", listaUsuarios);
            request.setAttribute("buscar", buscar);
            request.setAttribute("paginaActual", pagina);
            request.setAttribute("totalPaginas", totalPaginas);
            request.setAttribute("totalRegistros", totalRegistros);

            request.getRequestDispatcher("/jsp/Venta/consultar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al consultar ventas: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Venta/consultar.jsp").forward(request, response);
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
