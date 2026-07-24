package Presentacion.Pago;

import Control.MetodoPagoControl;
import DTO.MetodoPagoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvMetodoPagoEditar", urlPatterns = {"/SrvMetodoPagoEditar"})
public class SrvMetodoPagoEditar extends HttpServlet {

    private final MetodoPagoControl control = new MetodoPagoControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            MetodoPagoDTO metodo = control.buscar(id);

            request.setAttribute("metodo", metodo);
            request.setAttribute("listaMetodos", control.listar(""));

            request.getRequestDispatcher("/jsp/Pago/metodoPago.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvMetodoPagoConsultar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("txtId"));
            String nombre = request.getParameter("txtNombre");
            boolean activo = request.getParameter("chkActivo") != null;

            MetodoPagoDTO dto = new MetodoPagoDTO(id, nombre, activo);

            boolean editado = control.editar(dto);

            if (editado) {
                response.sendRedirect(request.getContextPath() + "/SrvMetodoPagoConsultar");
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvMetodoPagoConsultar?error=editar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvMetodoPagoConsultar?error=editar");
        }
    }
}