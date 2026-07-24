package Presentacion.Usuario;

import Control.RolControl;
import DTO.RolDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvRolRegistrar", urlPatterns = {"/SrvRolRegistrar"})
public class SrvRolRegistrar extends HttpServlet {

    private final RolControl control = new RolControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/SrvRolConsultar");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        try {
            String nombre = request.getParameter("txtNombre");
            String descripcion = request.getParameter("txtDescripcion");

            RolDTO nuevoRol = new RolDTO(0, nombre, descripcion);

            boolean registrado = control.insertar(nuevoRol);

            if (registrado) {
                response.sendRedirect(request.getContextPath() + "/SrvRolConsultar");
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvRolConsultar?error=registrar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvRolConsultar?error=registrar");
        }
    }
}