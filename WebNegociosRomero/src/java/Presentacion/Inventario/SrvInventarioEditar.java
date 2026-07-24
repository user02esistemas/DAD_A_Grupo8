package Presentacion.Inventario;

import Control.InventarioControl;
import DTO.InventarioDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvInventarioEditar", urlPatterns = {"/SrvInventarioEditar"})
public class SrvInventarioEditar extends HttpServlet {

    InventarioControl CONTROL = new InventarioControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            InventarioDTO inventario = CONTROL.buscar(id);

            request.setAttribute("inventario", inventario);

            request.getRequestDispatcher("/jsp/Inventario/editar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvInventarioConsultar?error=buscar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int idInventario = Integer.parseInt(request.getParameter("txtIdInventario"));
            int idProducto = Integer.parseInt(request.getParameter("txtIdProducto"));
            int stockActual = Integer.parseInt(request.getParameter("txtStockActual"));
            int stockMinimo = Integer.parseInt(request.getParameter("txtStockMinimo"));
            String ubicacion = request.getParameter("txtUbicacion");

            InventarioDTO obj = new InventarioDTO(
                    idInventario,
                    stockActual,
                    stockMinimo,
                    ubicacion,
                    idProducto
            );

            CONTROL.editar(obj);

            response.sendRedirect(request.getContextPath() + "/SrvInventarioConsultar");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvInventarioConsultar?error=edit");
        }
    }
}