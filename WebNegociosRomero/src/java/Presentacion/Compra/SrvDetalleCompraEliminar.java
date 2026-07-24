package Presentacion.Compra;

import Control.DetalleCompraControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvDetalleCompraEliminar", urlPatterns = {"/SrvDetalleCompraEliminar"})
public class SrvDetalleCompraEliminar extends HttpServlet {

    DetalleCompraControl CONTROL = new DetalleCompraControl();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idDetalleParam = request.getParameter("idDetalle");
        String idCompraParam = request.getParameter("idCompra");
        
        int idCompra = 0;
        if (idCompraParam != null && !idCompraParam.isEmpty()) {
            idCompra = Integer.parseInt(idCompraParam);
        }

        if (idDetalleParam != null && !idDetalleParam.isEmpty()) {
            int idDetalle = Integer.parseInt(idDetalleParam);
            try {
                // Llamamos al eliminar del detalle
                boolean eliminado = CONTROL.eliminar(idDetalle);
                if (!eliminado) {
                    System.err.println("No se pudo eliminar el detalle de compra con ID: " + idDetalle);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        // Redireccionamos de vuelta a la gestión de detalles de la misma compra
        if (idCompra > 0) {
            response.sendRedirect("SrvDetalleCompraAgregar?idCompra=" + idCompra);
        } else {
            response.sendRedirect("SrvCompraConsultar");
        }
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