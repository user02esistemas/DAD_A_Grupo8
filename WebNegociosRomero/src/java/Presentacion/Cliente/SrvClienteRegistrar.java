package Presentacion.Cliente;

import Control.ClienteControl;
import DTO.ClienteDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "SrvClienteRegistrar", urlPatterns = {"/SrvClienteRegistrar"})
public class SrvClienteRegistrar extends HttpServlet {

    ClienteControl CONTROL = new ClienteControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.getRequestDispatcher("/jsp/Cliente/registrar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            ClienteDTO obj = new ClienteDTO();
            obj.setDniRuc(request.getParameter("dniRuc"));
            obj.setNombre(request.getParameter("nombre"));
            obj.setDireccion(request.getParameter("direccion"));
            obj.setTelefono(request.getParameter("telefono"));
            obj.setCorreo(request.getParameter("correo"));

            CONTROL.insertar(obj);
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("SrvClienteConsultar");
    }
}