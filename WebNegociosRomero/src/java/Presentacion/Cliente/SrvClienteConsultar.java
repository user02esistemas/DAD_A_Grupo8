package Presentacion.Cliente;

import Control.ClienteControl;
import DTO.ClienteDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.rmi.RemoteException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SrvClienteConsultar", urlPatterns = {"/SrvClienteConsultar"})
public class SrvClienteConsultar extends HttpServlet {

    ClienteControl CONTROL = new ClienteControl();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<ClienteDTO> lista = new ArrayList<>();
        String buscar = request.getParameter("txtBuscar") != null ? request.getParameter("txtBuscar") : "";
        String mensajeError = null;

        try {
            lista.addAll(CONTROL.listar(buscar));
        } catch (RemoteException e) {
            mensajeError = e.getMessage();
            if (e.getCause() != null) {
                mensajeError += " -> " + e.getCause().getMessage();
            }
        }

        request.setAttribute("listaClientes", lista);
        request.setAttribute("valorBusqueda", buscar);
        request.setAttribute("error", mensajeError);

        request.getRequestDispatcher("/jsp/Cliente/consultar.jsp").forward(request, response);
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