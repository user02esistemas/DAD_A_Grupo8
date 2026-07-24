package Presentacion.Producto;

import Control.ProductoControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvProductoEliminar", urlPatterns = {"/SrvProductoEliminar"})
public class SrvProductoEliminar extends HttpServlet {

    private final ProductoControl control = new ProductoControl();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            control.eliminar(id);
        } catch (Exception e) {
            // Manejo silencioso o inserción de logs si es necesario
        }
        response.sendRedirect(request.getContextPath() + "/SrvProductoConsultar");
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