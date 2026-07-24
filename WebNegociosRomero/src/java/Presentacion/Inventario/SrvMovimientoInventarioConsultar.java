package Presentacion.Inventario;

import Control.MovimientoInventarioControl;
import DTO.MovimientoInventarioDTO;
import Control.ProductoControl;
import DTO.ProductoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvMovimientoInventarioConsultar", urlPatterns = {"/SrvMovimientoInventarioConsultar"})
public class SrvMovimientoInventarioConsultar extends HttpServlet {

    MovimientoInventarioControl CONTROL = new MovimientoInventarioControl();
    private final ProductoControl controlProducto = new ProductoControl();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String buscar = request.getParameter("txtBuscar");
        if (buscar == null) {
            buscar = "";
        }

        List<MovimientoInventarioDTO> lista = CONTROL.listar(buscar);
List<ProductoDTO> listaProductos = controlProducto.listar("");
        request.setAttribute("lista", lista);
        request.setAttribute("listaProductos", listaProductos);
        request.setAttribute("buscar", buscar);

        request.getRequestDispatcher("/jsp/Inventario/movimientos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}