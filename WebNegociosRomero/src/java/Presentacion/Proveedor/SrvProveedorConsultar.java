package Presentacion.Proveedor;

import Control.ProveedorControl;
import DTO.ProveedorDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvProveedorConsultar", urlPatterns = {"/SrvProveedorConsultar"})
public class SrvProveedorConsultar extends HttpServlet {

    private final ProveedorControl control = new ProveedorControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");
            if (buscar == null) {
                buscar = "";
            }

            List<ProveedorDTO> lista = control.listar(buscar);

            request.setAttribute("listaProveedores", lista);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/Proveedor/consultar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al conectar con el servidor RMI de Proveedor: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Proveedor/consultar.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}