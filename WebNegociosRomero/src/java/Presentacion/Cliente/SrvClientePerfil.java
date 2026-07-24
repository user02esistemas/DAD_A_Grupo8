package Presentacion.Cliente;

import Control.ClienteControl;
import DTO.ClienteDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "SrvClientePerfil", urlPatterns = {"/SrvClientePerfil"})
public class SrvClientePerfil extends HttpServlet {

    private final ClienteControl clienteControl = new ClienteControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/Seguridad/login.jsp?sesion=expirada");
            return;
        }

        try {
            int idUsuario = Integer.parseInt(session.getAttribute("idUsuario").toString());
            String correo = session.getAttribute("correo") != null
                    ? session.getAttribute("correo").toString()
                    : null;

            ClienteDTO cliente = clienteControl.buscarPorUsuarioOCorreo(idUsuario, correo);

            if (cliente != null) {
                session.setAttribute("idCliente", cliente.getIdCliente());
                session.setAttribute("nombreCliente", cliente.getNombre());
            }

            request.setAttribute("cliente", cliente);
            request.getRequestDispatcher("/jsp/Cliente/perfil.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "No se pudo cargar el perfil del cliente: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Cliente/perfil.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
