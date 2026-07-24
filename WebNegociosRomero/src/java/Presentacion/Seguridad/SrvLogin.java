package Presentacion.Seguridad;

import Control.UsuarioControl;
import Control.RepartidorControl;
import Control.ClienteControl;

import DTO.UsuarioDTO;
import DTO.RepartidorDTO;
import DTO.ClienteDTO;
import Util.AuditoriaHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "SrvLogin", urlPatterns = {"/SrvLogin"})
public class SrvLogin extends HttpServlet {

    private final UsuarioControl controlUsuario = new UsuarioControl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            System.out.println("===== ENTRÓ A SrvLogin REAL =====");

            String username = request.getParameter("txtUsuario");
            String contrasenia = request.getParameter("txtContrasenia");

            System.out.println("Usuario recibido: " + username);

            UsuarioDTO usuario = controlUsuario.validarLogin(username, contrasenia);

            if (usuario != null && usuario.isActivo()) {

                HttpSession session = request.getSession();

                session.setAttribute("idUsuario", usuario.getIdUsuario());
                session.setAttribute("usuario", usuario.getUsername());
                session.setAttribute("correo", usuario.getCorreo());
                session.setAttribute("idRol", usuario.getIdRol());

                /*
                 * Rol 3 = Repartidor
                 * Si el usuario logueado es repartidor, buscamos su registro
                 * en la tabla Repartidor mediante idUsuario.
                 */
                if (usuario.getIdRol() == 3) {

                    RepartidorControl repartidorControl = new RepartidorControl();
                    RepartidorDTO repartidor = repartidorControl.buscarPorUsuario(usuario.getIdUsuario());

                    if (repartidor == null) {
                        System.out.println("Usuario repartidor sin vínculo en tabla Repartidor.");

                        session.invalidate();

                        request.setAttribute("error", "Este usuario repartidor no está vinculado a un repartidor registrado.");
                        request.getRequestDispatcher("/jsp/Seguridad/login.jsp").forward(request, response);
                        return;
                    }

                    session.setAttribute("idRepartidor", repartidor.getIdRepartidor());
                    session.setAttribute("nombreRepartidor", repartidor.getNombre());

                    System.out.println("Repartidor vinculado: " + repartidor.getNombre());
                }

                /*
                 * Rol 4 = Cliente
                 * Si el usuario logueado es cliente, buscamos su registro en
                 * la tabla Cliente mediante idUsuario.
                 */
                if (usuario.getIdRol() == 4) {

                    ClienteControl clienteControl = new ClienteControl();
                    ClienteDTO cliente = clienteControl.buscarPorUsuarioOCorreo(
                            usuario.getIdUsuario(),
                            usuario.getCorreo()
                    );

                    if (cliente == null) {
                        System.out.println("Usuario cliente sin vinculo en tabla Cliente.");
                        session.setAttribute("clienteSinVinculo", true);
                    } else {
                        session.setAttribute("idCliente", cliente.getIdCliente());
                        session.setAttribute("nombreCliente", cliente.getNombre());
                        session.removeAttribute("clienteSinVinculo");

                        System.out.println("Cliente vinculado: " + cliente.getNombre());
                    }
                }

                System.out.println("LOGIN REAL CORRECTO");
                try {
                    AuditoriaHelper.registrar(
                            request,
                            "Inició sesión",
                            "Usuario"
                    );
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
                if (usuario.getIdRol() == 4) {
                    response.sendRedirect(request.getContextPath() + "/SrvClientePerfil");
                } else {
                    response.sendRedirect(request.getContextPath() + "/SrvDashboard");
                }
                return;

            } else {

                System.out.println("LOGIN REAL INCORRECTO");
                response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp?error=1");
                return;
            }

        } catch (Exception e) {
            System.out.println("ERROR EN SrvLogin REAL");
            e.printStackTrace();

            response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp?error=1");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp");
    }
}
