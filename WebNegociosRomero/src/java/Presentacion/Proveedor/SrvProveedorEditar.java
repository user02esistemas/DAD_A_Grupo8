package Presentacion.Proveedor;

import Control.ProveedorControl;
import DTO.ProveedorDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvProveedorEditar", urlPatterns = {"/SrvProveedorEditar"})
public class SrvProveedorEditar extends HttpServlet {

    private final ProveedorControl control = new ProveedorControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            ProveedorDTO proveedor = control.buscar(id);

            if (proveedor != null) {
                request.setAttribute("proveedor", proveedor);
                request.getRequestDispatcher("/jsp/Proveedor/editar.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvProveedorConsultar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvProveedorConsultar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        try {
            int idProveedor = Integer.parseInt(request.getParameter("txtIdProveedor"));
            String ruc = request.getParameter("txtRuc");
            String razonSocial = request.getParameter("txtRazonSocial");
            String telefono = request.getParameter("txtTelefono");
            String direccion = request.getParameter("txtDireccion");
            String correo = request.getParameter("txtCorreo");

            ProveedorDTO proveedorEditado = new ProveedorDTO(
                    idProveedor,
                    ruc,
                    razonSocial,
                    telefono,
                    direccion,
                    correo
            );

            boolean editado = control.editar(proveedorEditado);

            if (editado) {
                response.sendRedirect(request.getContextPath() + "/SrvProveedorConsultar");
            } else {
                request.setAttribute("proveedor", proveedorEditado);
                request.setAttribute("error", "No se pudieron guardar los cambios del proveedor.");
                request.getRequestDispatcher("/jsp/Proveedor/editar.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error procesando la edición: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Proveedor/editar.jsp").forward(request, response);
        }
    }
}