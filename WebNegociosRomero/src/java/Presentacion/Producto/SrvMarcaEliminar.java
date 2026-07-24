package Presentacion.Producto;

import Control.MarcaControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvMarcaEliminar", urlPatterns = {"/SrvMarcaEliminar"})
public class SrvMarcaEliminar extends HttpServlet {

    private final MarcaControl control = new MarcaControl();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            control.eliminar(id);
        } catch (Exception e) {
            // Manejo de excepciones o logging si es necesario
        }
        response.sendRedirect(request.getContextPath() + "/SrvMarcaConsultar");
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