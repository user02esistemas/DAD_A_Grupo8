package Presentacion.Repartidor;

import Control.RepartidorControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvRepartidorEliminar", urlPatterns = {"/SrvRepartidorEliminar"})
public class SrvRepartidorEliminar extends HttpServlet {

    private final RepartidorControl control = new RepartidorControl();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            control.eliminar(id);
        } catch (Exception e) {
            // Manejo silencioso o logger en consola
        }
        response.sendRedirect(request.getContextPath() + "/SrvRepartidorConsultar");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}