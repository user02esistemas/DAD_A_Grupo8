package Presentacion.Compra;

import Control.CompraControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(name = "SrvCompraEliminar", urlPatterns = {"/SrvCompraEliminar"})
public class SrvCompraEliminar extends HttpServlet {

    CompraControl CONTROL = new CompraControl();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam != null) {
            int idCompra = Integer.parseInt(idParam);
            try {
                boolean eliminado = CONTROL.eliminar(idCompra);
                if (!eliminado) {
                    System.err.println("No se pudo eliminar la compra con ID: " + idCompra);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        response.sendRedirect("SrvCompraConsultar");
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