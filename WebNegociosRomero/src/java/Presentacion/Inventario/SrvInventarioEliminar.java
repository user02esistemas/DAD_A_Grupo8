package Presentacion.Inventario;

import Control.InventarioControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvInventarioEliminar", urlPatterns = {"/SrvInventarioEliminar"})
public class SrvInventarioEliminar extends HttpServlet {

    InventarioControl CONTROL = new InventarioControl();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            try {
                CONTROL.eliminar(Integer.parseInt(idParam));
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect("SrvInventarioConsultar");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }
}