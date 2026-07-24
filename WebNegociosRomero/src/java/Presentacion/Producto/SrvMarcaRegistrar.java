package Presentacion.Producto;

import Control.MarcaControl;
import DTO.MarcaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvMarcaRegistrar", urlPatterns = {"/SrvMarcaRegistrar"})
public class SrvMarcaRegistrar extends HttpServlet {

    private final MarcaControl control = new MarcaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/SrvMarcaConsultar");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String nombre = request.getParameter("txtNombre");

            MarcaDTO nuevaMarca = new MarcaDTO(0, nombre);

            if (control.insertar(nuevaMarca)) {
                response.sendRedirect(request.getContextPath() + "/SrvMarcaConsultar");
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvMarcaConsultar?error=registrar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvMarcaConsultar?error=registrar");
        }
    }
}