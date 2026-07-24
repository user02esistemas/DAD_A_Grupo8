package Presentacion.Repartidor;

import Control.RepartidorControl;
import DTO.RepartidorDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvRepartidorEditar", urlPatterns = {"/SrvRepartidorEditar"})
public class SrvRepartidorEditar extends HttpServlet {

    private final RepartidorControl control = new RepartidorControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            RepartidorDTO repartidor = control.buscar(id);

            if (repartidor != null) {
                request.setAttribute("repartidor", repartidor);
                request.getRequestDispatcher("/jsp/Repartidor/editar.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvRepartidorConsultar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvRepartidorConsultar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        try {
            int idRepartidor = Integer.parseInt(request.getParameter("txtIdRepartidor"));
            String dni = request.getParameter("txtDni");
            String nombre = request.getParameter("txtNombre");
            String telefono = request.getParameter("txtTelefono");
            String vehiculo = request.getParameter("txtVehiculo");
            String placa = request.getParameter("txtPlaca");
            boolean activo = request.getParameter("chkActivo") != null;
            boolean disponible = request.getParameter("chkDisponible") != null;
            RepartidorDTO repartidorActual = control.buscar(idRepartidor);
            Integer idUsuario = repartidorActual != null ? repartidorActual.getIdUsuario() : null;

            RepartidorDTO repartidorEditado = new RepartidorDTO(
                    idRepartidor,
                    dni,
                    nombre,
                    telefono,
                    vehiculo,
                    placa,
                    activo,
                    idUsuario,
                    disponible
            );

            boolean editado = control.editar(repartidorEditado);

            if (editado) {
                response.sendRedirect(request.getContextPath() + "/SrvRepartidorConsultar");
            } else {
                request.setAttribute("repartidor", repartidorEditado);
                request.setAttribute("error", "No se pudieron guardar los cambios.");
                request.getRequestDispatcher("/jsp/Repartidor/editar.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error procesando la edición: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Repartidor/editar.jsp").forward(request, response);
        }
    }
}
