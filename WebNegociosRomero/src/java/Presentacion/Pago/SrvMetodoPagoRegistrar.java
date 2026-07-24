package Presentacion.Pago;

import Control.MetodoPagoControl;
import DTO.MetodoPagoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvMetodoPagoRegistrar", urlPatterns = {"/SrvMetodoPagoRegistrar"})
public class SrvMetodoPagoRegistrar extends HttpServlet {

    private final MetodoPagoControl control = new MetodoPagoControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/SrvMetodoPagoConsultar");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String nombre = request.getParameter("txtNombre");
            boolean activo = request.getParameter("chkActivo") != null;

            MetodoPagoDTO dto = new MetodoPagoDTO(0, nombre, activo);

            boolean registrado = control.insertar(dto);

            if (registrado) {
                response.sendRedirect(request.getContextPath() + "/SrvMetodoPagoConsultar");
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvMetodoPagoConsultar?error=registrar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvMetodoPagoConsultar?error=registrar");
        }
    }
}