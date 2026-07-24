package Presentacion.Reporte;

import Control.ReporteControl;
import DTO.ReporteDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvReporteConsultar", urlPatterns = {"/SrvReporteConsultar"})
public class SrvReporteConsultar extends HttpServlet {

    private final ReporteControl control = new ReporteControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");

            if (buscar == null) {
                buscar = "";
            }

            List<ReporteDTO> lista = control.listar(buscar);

            request.setAttribute("listaReportes", lista);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/Reporte/consultar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al conectar con el servidor RMI de Reporte: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Reporte/consultar.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}