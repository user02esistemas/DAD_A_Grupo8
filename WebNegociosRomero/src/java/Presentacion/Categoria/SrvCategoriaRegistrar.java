package Presentacion.Categoria;

import Control.CategoriaControl;
import DTO.CategoriaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "SrvCategoriaRegistrar", urlPatterns = {"/SrvCategoriaRegistrar"})
public class SrvCategoriaRegistrar extends HttpServlet {

    CategoriaControl CONTROL = new CategoriaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Muestra de forma limpia el formulario de registro vacío
        request.getRequestDispatcher("/jsp/Categoria/registrar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            CategoriaDTO obj = new CategoriaDTO();
            obj.setNombre(request.getParameter("nombre"));
            obj.setDescripcion(request.getParameter("descripcion"));

            CONTROL.insertar(obj);
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("SrvCategoriaConsultar");
    }
}