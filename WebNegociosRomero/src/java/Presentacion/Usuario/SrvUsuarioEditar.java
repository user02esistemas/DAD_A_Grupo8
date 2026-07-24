package Presentacion.Usuario;

import Control.RolControl;
import Control.UsuarioControl;
import DTO.RolDTO;
import DTO.UsuarioDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvUsuarioEditar", urlPatterns = {"/SrvUsuarioEditar"})
public class SrvUsuarioEditar extends HttpServlet {

    private final UsuarioControl controlUsuario = new UsuarioControl();
    private final RolControl controlRol = new RolControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            UsuarioDTO usuario = controlUsuario.buscar(id);
            List<RolDTO> listaRoles = controlRol.listar("");

            if (usuario != null) {
                request.setAttribute("usuario", usuario);
                request.setAttribute("listaRoles", listaRoles);
                request.getRequestDispatcher("/jsp/Usuario/editar.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvUsuarioConsultar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvUsuarioConsultar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        try {
            int idUsuario = Integer.parseInt(request.getParameter("txtIdUsuario"));
            String username = request.getParameter("txtUsername");
            String contrasenia = request.getParameter("txtContrasenia");
            String correo = request.getParameter("txtCorreo");
            int idRol = Integer.parseInt(request.getParameter("cboRol"));
            boolean activo = request.getParameter("chkActivo") != null;

            UsuarioDTO usuarioEditado = new UsuarioDTO(
                    idUsuario,
                    username,
                    contrasenia,
                    correo,
                    activo,
                    idRol
            );

            boolean editado = controlUsuario.editar(usuarioEditado);

            if (editado) {
                response.sendRedirect(request.getContextPath() + "/SrvUsuarioConsultar");
            } else {
                request.setAttribute("usuario", usuarioEditado);
                request.setAttribute("listaRoles", controlRol.listar(""));
                request.setAttribute("error", "No se pudo actualizar el perfil del usuario.");
                request.getRequestDispatcher("/jsp/Usuario/editar.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al guardar los cambios: " + e.getMessage());

            try {
                request.setAttribute("listaRoles", controlRol.listar(""));
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            request.getRequestDispatcher("/jsp/Usuario/editar.jsp").forward(request, response);
        }
    }
}