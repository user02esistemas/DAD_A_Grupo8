package Presentacion.Cliente;

import Control.ClienteControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "SrvClienteEliminar", urlPatterns = {"/SrvClienteEliminar"})
public class SrvClienteEliminar extends HttpServlet {

    ClienteControl CONTROL = new ClienteControl();

    @Override
   protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            CONTROL.eliminar(id);

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("SrvClienteConsultar");

    }

}