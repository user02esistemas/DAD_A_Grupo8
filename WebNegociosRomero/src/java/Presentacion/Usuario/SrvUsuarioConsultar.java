package Presentacion.Usuario;

import Control.UsuarioControl;
import DTO.UsuarioDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvUsuarioConsultar", urlPatterns = {"/SrvUsuarioConsultar"})
public class SrvUsuarioConsultar extends HttpServlet {

    private final UsuarioControl control = new UsuarioControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");
            if (buscar == null) {
                buscar = "";
            }

            List<UsuarioDTO> lista = control.listar(buscar);

            request.setAttribute("listaUsuarios", lista);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/Usuario/consultar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error en conexión RMI de Usuario: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Usuario/consultar.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}