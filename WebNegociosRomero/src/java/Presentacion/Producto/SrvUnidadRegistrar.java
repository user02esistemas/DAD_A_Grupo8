package Presentacion.Producto;

import Control.UnidadMedidaControl;
import DTO.UnidadMedidaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvUnidadMedidaRegistrar", urlPatterns = {"/SrvUnidadMedidaRegistrar"})
public class SrvUnidadRegistrar extends HttpServlet {

    private final UnidadMedidaControl control = new UnidadMedidaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/SrvUnidadMedidaConsultar");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String nombre = request.getParameter("txtNombre");
            String abreviatura = request.getParameter("txtAbreviatura");

            UnidadMedidaDTO nuevaUnidad = new UnidadMedidaDTO(0, nombre, abreviatura);

            if (control.insertar(nuevaUnidad)) {
                response.sendRedirect(request.getContextPath() + "/SrvUnidadMedidaConsultar");
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvUnidadMedidaConsultar?error=registrar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvUnidadMedidaConsultar?error=registrar");
        }
    }
}