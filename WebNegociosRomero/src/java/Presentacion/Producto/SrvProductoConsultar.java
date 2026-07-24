package Presentacion.Producto;

import Control.CategoriaControl;
import Control.MarcaControl;
import Control.UnidadMedidaControl;
import Control.ProductoControl;
import DTO.CategoriaDTO;
import DTO.MarcaDTO;
import DTO.UnidadMedidaDTO;
import DTO.ProductoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvProductoConsultar", urlPatterns = {"/SrvProductoConsultar"})
public class SrvProductoConsultar extends HttpServlet {

    private static final int TAMANIO_PAGINA = 25;

    private final ProductoControl control = new ProductoControl();
    private final CategoriaControl controlCategoria = new CategoriaControl();
private final MarcaControl controlMarca = new MarcaControl();
private final UnidadMedidaControl controlUnidad = new UnidadMedidaControl();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");
            if (buscar == null) {
                buscar = "";
            }

            int pagina = obtenerPagina(request);
            List<ProductoDTO> lista = control.listar(buscar, pagina, TAMANIO_PAGINA);
            int totalRegistros = control.contar(buscar);
            int totalPaginas = Math.max(1, (int) Math.ceil((double) totalRegistros / TAMANIO_PAGINA));
            List<CategoriaDTO> listaCategorias = controlCategoria.listar("");
            List<MarcaDTO> listaMarcas = controlMarca.listar("");
            List<UnidadMedidaDTO> listaUnidades = controlUnidad.listar("");
            
            request.setAttribute("listaProductos", lista);
            request.setAttribute("listaCategorias", listaCategorias);
            request.setAttribute("listaMarcas", listaMarcas);
            request.setAttribute("listaUnidades", listaUnidades);
            request.setAttribute("buscar", buscar);
            request.setAttribute("paginaActual", pagina);
            request.setAttribute("totalPaginas", totalPaginas);
            request.setAttribute("totalRegistros", totalRegistros);

            request.getRequestDispatcher("/jsp/Producto/consultar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al conectar con el servidor RMI: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Producto/consultar.jsp").forward(request, response);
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
