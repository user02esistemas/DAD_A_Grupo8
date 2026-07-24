package Presentacion.Cliente;

import Control.ClienteControl;
import Control.UsuarioControl;
import DTO.ClienteDTO;
import DTO.UsuarioDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvClienteRegistroPublico", urlPatterns = {"/SrvClienteRegistroPublico"})
public class SrvClienteRegistroPublico extends HttpServlet {

    private final UsuarioControl controlUsuario = new UsuarioControl();
    private final ClienteControl controlCliente = new ClienteControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/jsp/Cliente/registroPublico.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String dniRuc = limpiar(request.getParameter("dniRuc"));
            String nombre = limpiar(request.getParameter("nombre"));
            String direccion = limpiar(request.getParameter("direccion"));
            String telefono = limpiar(request.getParameter("telefono"));
            String correo = limpiar(request.getParameter("correo"));
            String username = limpiar(request.getParameter("username"));
            String contrasenia = request.getParameter("contrasenia");
            String confirmarContrasenia = request.getParameter("confirmarContrasenia");

            if (dniRuc.isEmpty() || nombre.isEmpty() || direccion.isEmpty()
                    || telefono.isEmpty() || correo.isEmpty() || username.isEmpty()
                    || contrasenia == null || contrasenia.trim().isEmpty()
                    || confirmarContrasenia == null || confirmarContrasenia.trim().isEmpty()) {
                request.setAttribute("error", "Complete todos los campos obligatorios.");
                mantenerDatos(request, dniRuc, nombre, direccion, telefono, correo, username);
                doGet(request, response);
                return;
            }

            if (!contrasenia.equals(confirmarContrasenia)) {
                request.setAttribute("error", "Las contraseñas no coinciden.");
                mantenerDatos(request, dniRuc, nombre, direccion, telefono, correo, username);
                doGet(request, response);
                return;
            }

            if (buscarUsuario(username) != null) {
                request.setAttribute("error", "El nombre de usuario ya existe. Ingrese otro.");
                mantenerDatos(request, dniRuc, nombre, direccion, telefono, correo, username);
                doGet(request, response);
                return;
            }

            if (existeCliente(dniRuc, correo)) {
                request.setAttribute("error", "Ya existe un cliente registrado con ese DNI/RUC o correo.");
                mantenerDatos(request, dniRuc, nombre, direccion, telefono, correo, username);
                doGet(request, response);
                return;
            }

            UsuarioDTO usuario = new UsuarioDTO(0, username, contrasenia, correo, true, 4);

            if (!controlUsuario.insertar(usuario)) {
                request.setAttribute("error", "No se pudo crear el usuario cliente.");
                mantenerDatos(request, dniRuc, nombre, direccion, telefono, correo, username);
                doGet(request, response);
                return;
            }

            UsuarioDTO usuarioCreado = buscarUsuario(username);

            if (usuarioCreado == null) {
                request.setAttribute("error", "Usuario creado, pero no se pudo vincular con el cliente.");
                mantenerDatos(request, dniRuc, nombre, direccion, telefono, correo, username);
                doGet(request, response);
                return;
            }

            ClienteDTO cliente = new ClienteDTO(0, dniRuc, nombre, direccion, telefono, correo, usuarioCreado.getIdUsuario());

            if (!controlCliente.insertar(cliente)) {
                request.setAttribute("error", "No se pudo crear el perfil de cliente.");
                mantenerDatos(request, dniRuc, nombre, direccion, telefono, correo, username);
                doGet(request, response);
                return;
            }

            ClienteDTO clienteCreado = controlCliente.buscarPorUsuarioOCorreo(usuarioCreado.getIdUsuario(), correo);

            HttpSession session = request.getSession(true);
            session.setAttribute("idUsuario", usuarioCreado.getIdUsuario());
            session.setAttribute("usuario", usuarioCreado.getUsername());
            session.setAttribute("correo", usuarioCreado.getCorreo());
            session.setAttribute("idRol", usuarioCreado.getIdRol());

            if (clienteCreado != null) {
                session.setAttribute("idCliente", clienteCreado.getIdCliente());
                session.setAttribute("nombreCliente", clienteCreado.getNombre());
                session.removeAttribute("clienteSinVinculo");
            }

            response.sendRedirect(request.getContextPath() + "/SrvClientePerfil?registro=ok");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "No se pudo completar el registro. Revise los datos ingresados.");
            doGet(request, response);
        }
    }

    private String limpiar(String valor) {
        return valor == null ? "" : valor.trim();
    }

    private void mantenerDatos(HttpServletRequest request, String dniRuc, String nombre, String direccion,
            String telefono, String correo, String username) {
        request.setAttribute("dniRuc", dniRuc);
        request.setAttribute("nombre", nombre);
        request.setAttribute("direccion", direccion);
        request.setAttribute("telefono", telefono);
        request.setAttribute("correo", correo);
        request.setAttribute("username", username);
    }

    private UsuarioDTO buscarUsuario(String username) throws Exception {
        List<UsuarioDTO> usuarios = controlUsuario.listar("");

        if (usuarios != null) {
            for (UsuarioDTO usuario : usuarios) {
                if (usuario.getUsername() != null && usuario.getUsername().equalsIgnoreCase(username)) {
                    return usuario;
                }
            }
        }

        return null;
    }

    private boolean existeCliente(String dniRuc, String correo) throws Exception {
        List<ClienteDTO> clientes = controlCliente.listar("");

        if (clientes != null) {
            for (ClienteDTO cliente : clientes) {
                if (cliente.getDniRuc() != null && cliente.getDniRuc().equalsIgnoreCase(dniRuc)) {
                    return true;
                }

                if (!correo.isEmpty()
                        && cliente.getCorreo() != null
                        && cliente.getCorreo().equalsIgnoreCase(correo)) {
                    return true;
                }
            }
        }

        return false;
    }
}
