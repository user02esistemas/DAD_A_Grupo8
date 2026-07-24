package Presentacion.PedidoDelivery;

import Control.PedidoDeliveryControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvPedidoEliminar", urlPatterns = {"/SrvPedidoEliminar"})
public class SrvPedidoEliminar extends HttpServlet {

    private final PedidoDeliveryControl control = new PedidoDeliveryControl();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            control.eliminar(id);
        } catch (Exception e) {
            // Se puede capturar el error para enviarlo como parámetro si lo requieres
        }
        response.sendRedirect(request.getContextPath() + "/SrvPedidoConsultar");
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