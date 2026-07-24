package Presentacion.Pago;

import Control.MetodoPagoControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvMetodoPagoEliminar", urlPatterns = {"/SrvMetodoPagoEliminar"})
public class SrvMetodoPagoEliminar extends HttpServlet {

    private final MetodoPagoControl control = new MetodoPagoControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            control.eliminar(id);
        } catch (Exception e) {
            System.err.println("Error al eliminar: " + e.getMessage());
        }
        response.sendRedirect("SrvMetodoPagoConsultar");
    }
}