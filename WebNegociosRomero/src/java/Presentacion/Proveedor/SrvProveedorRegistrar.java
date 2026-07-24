package Presentacion.Proveedor;

import Control.ProveedorControl;
import DTO.ProveedorDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvProveedorRegistrar", urlPatterns = {"/SrvProveedorRegistrar"})
public class SrvProveedorRegistrar extends HttpServlet {

    private final ProveedorControl control = new ProveedorControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/jsp/Proveedor/registrar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        try {
            String ruc = request.getParameter("txtRuc");
            String razonSocial = request.getParameter("txtRazonSocial");
            String telefono = request.getParameter("txtTelefono");
            String direccion = request.getParameter("txtDireccion");
            String correo = request.getParameter("txtCorreo");

            ProveedorDTO nuevoProveedor = new ProveedorDTO(
                    0,
                    ruc,
                    razonSocial,
                    telefono,
                    direccion,
                    correo
            );

            boolean registrado = control.insertar(nuevoProveedor);

            if (registrado) {
                response.sendRedirect(request.getContextPath() + "/SrvProveedorConsultar");
            } else {
                request.setAttribute("error", "No se pudo registrar el proveedor.");
                request.getRequestDispatcher("/jsp/Proveedor/registrar.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al procesar el registro: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Proveedor/registrar.jsp").forward(request, response);
        }
    }
}