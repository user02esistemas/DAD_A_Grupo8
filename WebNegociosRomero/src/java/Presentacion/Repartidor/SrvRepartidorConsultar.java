package Presentacion.Repartidor;

import Control.RepartidorControl;
import DTO.RepartidorDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvRepartidorConsultar", urlPatterns = {"/SrvRepartidorConsultar"})
public class SrvRepartidorConsultar extends HttpServlet {

    private final RepartidorControl control = new RepartidorControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String buscar = request.getParameter("txtBuscar");
            if (buscar == null) {
                buscar = "";
            }

            List<RepartidorDTO> lista = control.listar(buscar);

            request.setAttribute("listaRepartidores", lista);
            request.setAttribute("buscar", buscar);

            request.getRequestDispatcher("/jsp/Repartidor/consultar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al conectar con el servidor RMI de Repartidor: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Repartidor/consultar.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}