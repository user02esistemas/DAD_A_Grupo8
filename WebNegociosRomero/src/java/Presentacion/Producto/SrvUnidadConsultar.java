package Presentacion.Producto;

import Control.UnidadMedidaControl;
import DTO.UnidadMedidaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvUnidadMedidaConsultar", urlPatterns = {"/SrvUnidadMedidaConsultar"})
public class SrvUnidadConsultar extends HttpServlet {

    private final UnidadMedidaControl control = new UnidadMedidaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");
            if (buscar == null) {
                buscar = "";
            }

            List<UnidadMedidaDTO> lista = control.listar(buscar);

            request.setAttribute("listaUnidades", lista);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/Producto/unidadMedida.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al conectar con el servidor RMI de Unidad de Medida: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Producto/unidadMedida.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}