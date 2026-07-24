package Presentacion.Categoria;

import Control.CategoriaControl;
import DTO.CategoriaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;


@WebServlet(name = "SrvCategoriaEditar", urlPatterns = {"/SrvCategoriaEditar"})
public class SrvCategoriaEditar extends HttpServlet {

    CategoriaControl CONTROL = new CategoriaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        CategoriaDTO c = null;

        try {
            c = CONTROL.buscar(id);
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Enviamos el objeto DTO cargado al JSP para rellenar los inputs
        request.setAttribute("categoria", c);
        request.getRequestDispatcher("/jsp/Categoria/editar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            CategoriaDTO obj = new CategoriaDTO();
            obj.setIdCategoria(Integer.parseInt(request.getParameter("id")));
            obj.setNombre(request.getParameter("nombre"));
            obj.setDescripcion(request.getParameter("descripcion"));

            CONTROL.editar(obj);
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("SrvCategoriaConsultar");
    }
}