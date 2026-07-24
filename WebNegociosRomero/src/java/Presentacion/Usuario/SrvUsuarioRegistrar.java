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

@WebServlet(name = "SrvUsuarioRegistrar", urlPatterns = {"/SrvUsuarioRegistrar"})
public class SrvUsuarioRegistrar extends HttpServlet {

    private final UsuarioControl controlUsuario = new UsuarioControl();
    private final RolControl controlRol = new RolControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            List<RolDTO> listaRoles = controlRol.listar("");
            request.setAttribute("listaRoles", listaRoles);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "No se pudieron cargar los roles: " + e.getMessage());
        }

        request.getRequestDispatcher("/jsp/Usuario/registrar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        try {
            String username = request.getParameter("txtUsername");
            String contrasenia = request.getParameter("txtContrasenia");
            String confirmarContrasenia = request.getParameter("txtConfirmarContrasenia");
            String correo = request.getParameter("txtCorreo");
            int idRol = Integer.parseInt(request.getParameter("cboRol"));

            if (username == null || username.trim().isEmpty()
                    || contrasenia == null || contrasenia.trim().isEmpty()
                    || confirmarContrasenia == null || confirmarContrasenia.trim().isEmpty()
                    || correo == null || correo.trim().isEmpty()) {

                request.setAttribute("error", "Debe completar todos los campos obligatorios.");
                doGet(request, response);
                return;
            }

            if (!contrasenia.equals(confirmarContrasenia)) {
                request.setAttribute("error", "Las contraseñas no coinciden.");
                doGet(request, response);
                return;
            }

            UsuarioDTO nuevoUsuario = new UsuarioDTO(
                    0,
                    username,
                    contrasenia,
                    correo,
                    true,
                    idRol
            );

            boolean registrado = controlUsuario.insertar(nuevoUsuario);

            if (registrado) {
                response.sendRedirect(request.getContextPath() + "/SrvUsuarioConsultar");
            } else {
                request.setAttribute("error", "No se pudo crear la cuenta de usuario.");
                doGet(request, response);
            }

        } catch (Exception e) {
    e.printStackTrace();

    String mensaje = e.getMessage();

    if (mensaje != null && (
            mensaje.contains("UNIQUE")
            || mensaje.contains("clave duplicada")
            || mensaje.contains("duplicate")
            || mensaje.contains("duplicada"))) {

        request.setAttribute("error", "El nombre de usuario ya existe. Ingrese otro.");

    } else {
        request.setAttribute("error", "No se pudo registrar el usuario. Revise los datos ingresados.");
    }

    doGet(request, response);
}
    }
}