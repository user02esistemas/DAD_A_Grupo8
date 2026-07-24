package Presentacion.Inventario;

import Control.InventarioControl;
import Control.ProductoControl;
import DTO.InventarioDTO;
import DTO.ProductoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvInventarioRegistrar", urlPatterns = {"/SrvInventarioRegistrar"})
public class SrvInventarioRegistrar extends HttpServlet {

    InventarioControl CONTROL = new InventarioControl();
    private final ProductoControl controlProducto = new ProductoControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("listaProductos", controlProducto.listar(""));
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "No se pudieron cargar productos: " + e.getMessage());
        }

        request.getRequestDispatcher("/jsp/Inventario/registrar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int idProducto = Integer.parseInt(request.getParameter("txtIdProducto"));
            int stockActual = Integer.parseInt(request.getParameter("txtStockActual"));
            int stockMinimo = Integer.parseInt(request.getParameter("txtStockMinimo"));
            String ubicacion = request.getParameter("txtUbicacion");

            if (CONTROL.buscarPorProducto(idProducto) != null) {
                request.setAttribute("error", "Este producto ya tiene inventario registrado. Use editar inventario.");
                doGet(request, response);
                return;
            }

            InventarioDTO obj = new InventarioDTO(0, stockActual, stockMinimo, ubicacion, idProducto);

            CONTROL.insertar(obj);

            response.sendRedirect(request.getContextPath() + "/SrvInventarioConsultar");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvInventarioRegistrar?error=1");
        }
    }
}
