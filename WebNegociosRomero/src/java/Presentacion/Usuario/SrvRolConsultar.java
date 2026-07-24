package Presentacion.Usuario;

import Control.RolControl;
import DTO.RolDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvRolConsultar", urlPatterns = {"/SrvRolConsultar"})
public class SrvRolConsultar extends HttpServlet {

    private final RolControl control = new RolControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");
            if (buscar == null) {
                buscar = "";
            }

            List<RolDTO> lista = control.listar(buscar);

            request.setAttribute("listaRoles", lista);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/Usuario/rol.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error en conexión RMI de Rol: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Usuario/rol.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}