package Presentacion.Compra;

import Control.CompraControl;
import DTO.CompraDTO;
import Control.ProveedorControl;
import Control.UsuarioControl;
import DTO.ProveedorDTO;
import DTO.UsuarioDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.rmi.RemoteException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SrvCompraConsultar", urlPatterns = {"/SrvCompraConsultar"})
public class SrvCompraConsultar extends HttpServlet {

    CompraControl CONTROL = new CompraControl();
    private final ProveedorControl controlProveedor = new ProveedorControl();
private final UsuarioControl controlUsuario = new UsuarioControl();
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<CompraDTO> lista = new ArrayList<>();
        List<ProveedorDTO> listaProveedores = controlProveedor.listar("");
List<UsuarioDTO> listaUsuarios = controlUsuario.listar("");

request.setAttribute("listaProveedores", listaProveedores);
request.setAttribute("listaUsuarios", listaUsuarios);
        String buscar = request.getParameter("txtBuscar") != null ? request.getParameter("txtBuscar") : "";
        String mensajeError = null;

        try {
            lista.addAll(CONTROL.listar(buscar));
        } catch (RemoteException e) {
            mensajeError = e.getMessage();
        }

        // Enviamos los atributos a la vista JSP
        request.setAttribute("listaCompras", lista);
        request.setAttribute("valorBusqueda", buscar);
        request.setAttribute("error", mensajeError);

        request.getRequestDispatcher("/jsp/Compra/consultar.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}