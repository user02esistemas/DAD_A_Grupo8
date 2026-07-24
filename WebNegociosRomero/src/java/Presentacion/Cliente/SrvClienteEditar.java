package Presentacion.Cliente;

import Control.ClienteControl;
import DTO.ClienteDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "SrvClienteEditar", urlPatterns = {"/SrvClienteEditar"})
public class SrvClienteEditar extends HttpServlet {

    ClienteControl CONTROL = new ClienteControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        ClienteDTO c = null;

        try {
            c = CONTROL.buscar(id);
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("cliente", c);
        request.getRequestDispatcher("/jsp/Cliente/editar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            ClienteDTO obj = new ClienteDTO();
            obj.setIdCliente(Integer.parseInt(request.getParameter("id")));
            obj.setDniRuc(request.getParameter("dniRuc"));
            obj.setNombre(request.getParameter("nombre"));
            obj.setDireccion(request.getParameter("direccion"));
            obj.setTelefono(request.getParameter("telefono"));
            obj.setCorreo(request.getParameter("correo"));

            CONTROL.editar(obj);
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("SrvClienteConsultar");
    }
}