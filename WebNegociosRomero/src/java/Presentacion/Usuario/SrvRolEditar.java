package Presentacion.Usuario;

import Control.RolControl;
import DTO.RolDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvRolEditar", urlPatterns = {"/SrvRolEditar"})
public class SrvRolEditar extends HttpServlet {

    private final RolControl control = new RolControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            RolDTO rol = control.buscar(id);

            request.setAttribute("rol", rol);
            request.setAttribute("listaRoles", control.listar(""));

            request.getRequestDispatcher("/jsp/Usuario/rol.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvRolConsultar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        try {
            int idRol = Integer.parseInt(request.getParameter("txtIdRol"));
            String nombre = request.getParameter("txtNombre");
            String descripcion = request.getParameter("txtDescripcion");

            RolDTO rolEditado = new RolDTO(idRol, nombre, descripcion);

            boolean editado = control.editar(rolEditado);

            if (editado) {
                response.sendRedirect(request.getContextPath() + "/SrvRolConsultar");
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvRolConsultar?error=editar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvRolConsultar?error=editar");
        }
    }
}