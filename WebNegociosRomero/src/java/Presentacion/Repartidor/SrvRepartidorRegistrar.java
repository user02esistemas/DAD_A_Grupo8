package Presentacion.Repartidor;

import Control.RepartidorControl;
import DTO.RepartidorDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvRepartidorRegistrar", urlPatterns = {"/SrvRepartidorRegistrar"})
public class SrvRepartidorRegistrar extends HttpServlet {

    private final RepartidorControl control = new RepartidorControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/jsp/Repartidor/registrar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        try {
            String dni = request.getParameter("txtDni");
            String nombre = request.getParameter("txtNombre");
            String telefono = request.getParameter("txtTelefono");
            String vehiculo = request.getParameter("txtVehiculo");
            String placa = request.getParameter("txtPlaca");
            boolean disponible = request.getParameter("chkDisponible") != null;

            RepartidorDTO nuevoRepartidor = new RepartidorDTO(
                    0,
                    dni,
                    nombre,
                    telefono,
                    vehiculo,
                    placa,
                    true,
                    null,
                    disponible
            );

            boolean registrado = control.insertar(nuevoRepartidor);

            if (registrado) {
                response.sendRedirect(request.getContextPath() + "/SrvRepartidorConsultar");
            } else {
                request.setAttribute("error", "No se pudo registrar el repartidor.");
                request.getRequestDispatcher("/jsp/Repartidor/registrar.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al procesar el registro: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Repartidor/registrar.jsp").forward(request, response);
        }
    }
}
