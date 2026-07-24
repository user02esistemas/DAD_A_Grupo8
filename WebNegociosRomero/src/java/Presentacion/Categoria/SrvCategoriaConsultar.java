package Presentacion.Categoria;

import Control.CategoriaControl;
import DTO.CategoriaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.rmi.RemoteException;
import java.util.ArrayList;
import java.util.List;


@WebServlet(name = "SrvCategoriaConsultar", urlPatterns = {"/SrvCategoriaConsultar"})
public class SrvCategoriaConsultar extends HttpServlet {

    CategoriaControl CONTROL = new CategoriaControl();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<CategoriaDTO> lista = new ArrayList<>();
        String buscar = request.getParameter("txtBuscar") != null ? request.getParameter("txtBuscar") : "";

        try {
            lista.addAll(CONTROL.listar(buscar));
        } catch (RemoteException e) {
            e.printStackTrace();
        }

        // Enviamos la lista y la palabra buscada al JSP
        request.setAttribute("listaCategorias", lista);
        request.setAttribute("valorBusqueda", buscar);
        
        // Redireccionamos a tu nueva ruta limpia en carpetas
        request.getRequestDispatcher("/jsp/Categoria/consultar.jsp").forward(request, response);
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