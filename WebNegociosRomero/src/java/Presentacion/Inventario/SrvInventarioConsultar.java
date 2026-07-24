package Presentacion.Inventario;

import Control.InventarioControl;
import DTO.InventarioDTO;
import Control.ProductoControl;
import DTO.ProductoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvInventarioConsultar", urlPatterns = {"/SrvInventarioConsultar"})
public class SrvInventarioConsultar extends HttpServlet {

    InventarioControl CONTROL = new InventarioControl();
    private final ProductoControl controlProducto = new ProductoControl();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String buscar = request.getParameter("txtBuscar");
        if (buscar == null) {
            buscar = "";
        }

        List<InventarioDTO> lista = CONTROL.listar(buscar);
        List<ProductoDTO> listaProductos = controlProducto.listar("");
        int unidadesInventario = 0;
        int stockBajo = 0;
        int stockCritico = 0;

        for (InventarioDTO item : lista) {
            unidadesInventario += item.getStockActual();

            if (item.getStockActual() <= 0) {
                stockCritico++;
            } else if (item.getStockActual() <= item.getStockMinimo()) {
                stockBajo++;
            }
        }

        int productosSinInventario = Math.max(0, listaProductos.size() - lista.size());

        request.setAttribute("listaProductos", listaProductos);
        request.setAttribute("lista", lista);
        request.setAttribute("buscar", buscar);
        request.setAttribute("unidadesInventario", unidadesInventario);
        request.setAttribute("stockBajo", stockBajo);
        request.setAttribute("stockCritico", stockCritico);
        request.setAttribute("productosSinInventario", productosSinInventario);

        request.getRequestDispatcher("/jsp/Inventario/consultar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
