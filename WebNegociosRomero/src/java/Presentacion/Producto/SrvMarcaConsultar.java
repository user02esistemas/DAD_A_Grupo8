package Presentacion.Producto;

import Control.MarcaControl;
import DTO.MarcaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvMarcaConsultar", urlPatterns = {"/SrvMarcaConsultar"})
public class SrvMarcaConsultar extends HttpServlet {

    private final MarcaControl control = new MarcaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");
            if (buscar == null) {
                buscar = "";
            }

            List<MarcaDTO> lista = control.listar(buscar);

            request.setAttribute("listaMarcas", lista);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/Producto/marca.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al conectar con el servidor RMI de Marca: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Producto/marca.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}