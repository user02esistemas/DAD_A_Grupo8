package Presentacion.Categoria;

import Control.CategoriaControl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;


@WebServlet(name = "SrvCategoriaEliminar", urlPatterns = {"/SrvCategoriaEliminar"})
public class SrvCategoriaEliminar extends HttpServlet {

    CategoriaControl CONTROL = new CategoriaControl();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            CONTROL.eliminar(id);

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("SrvCategoriaConsultar");

    }

}