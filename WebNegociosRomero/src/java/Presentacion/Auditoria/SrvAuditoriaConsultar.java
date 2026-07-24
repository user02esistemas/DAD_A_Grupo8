package Presentacion.Auditoria;

import Control.AuditoriaControl;
import DTO.AuditoriaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvAuditoriaConsultar", urlPatterns = {"/SrvAuditoriaConsultar"})
public class SrvAuditoriaConsultar extends HttpServlet {

    private final AuditoriaControl CONTROL = new AuditoriaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            String buscar = request.getParameter("txtBuscar");

            if (buscar == null) {
                buscar = "";
            }

            List<AuditoriaDTO> lista = CONTROL.listar(buscar);

            request.setAttribute("listaAuditorias", lista);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/Auditoria/consultar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al consultar auditoría: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Auditoria/consultar.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}