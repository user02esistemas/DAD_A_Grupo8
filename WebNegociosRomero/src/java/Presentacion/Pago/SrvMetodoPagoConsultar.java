package Presentacion.Pago;

import Control.MetodoPagoControl;
import DTO.MetodoPagoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvMetodoPagoConsultar", urlPatterns = {"/SrvMetodoPagoConsultar"})
public class SrvMetodoPagoConsultar extends HttpServlet {

    private final MetodoPagoControl control = new MetodoPagoControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            String buscar = request.getParameter("txtBuscar");
            if (buscar == null) {
                buscar = "";
            }

            List<MetodoPagoDTO> lista = control.listar(buscar);

            request.setAttribute("listaMetodos", lista);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/Pago/metodoPago.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/jsp/Pago/metodoPago.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}