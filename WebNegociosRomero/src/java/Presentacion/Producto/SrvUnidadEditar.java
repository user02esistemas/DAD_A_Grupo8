package Presentacion.Producto;

import Control.UnidadMedidaControl;
import DTO.UnidadMedidaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvUnidadMedidaEditar", urlPatterns = {"/SrvUnidadMedidaEditar"})
public class SrvUnidadEditar extends HttpServlet {

    private final UnidadMedidaControl control = new UnidadMedidaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            UnidadMedidaDTO unidad = control.buscar(id);

            request.setAttribute("unidad", unidad);
            request.setAttribute("listaUnidades", control.listar(""));

            request.getRequestDispatcher("/jsp/Producto/unidadMedida.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvUnidadMedidaConsultar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            int idUnidad = Integer.parseInt(request.getParameter("txtIdUnidad"));
            String nombre = request.getParameter("txtNombre");
            String abreviatura = request.getParameter("txtAbreviatura");

            UnidadMedidaDTO unidadEditada = new UnidadMedidaDTO(idUnidad, nombre, abreviatura);

            if (control.editar(unidadEditada)) {
                response.sendRedirect(request.getContextPath() + "/SrvUnidadMedidaConsultar");
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvUnidadMedidaConsultar?error=editar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvUnidadMedidaConsultar?error=editar");
        }
    }
}