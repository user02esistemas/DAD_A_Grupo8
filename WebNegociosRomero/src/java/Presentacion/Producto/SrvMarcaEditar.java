package Presentacion.Producto;

import Control.MarcaControl;
import DTO.MarcaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvMarcaEditar", urlPatterns = {"/SrvMarcaEditar"})
public class SrvMarcaEditar extends HttpServlet {

    private final MarcaControl control = new MarcaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            MarcaDTO marca = control.buscar(id);

            request.setAttribute("marca", marca);
            request.setAttribute("listaMarcas", control.listar(""));

            request.getRequestDispatcher("/jsp/Producto/marca.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvMarcaConsultar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            int idMarca = Integer.parseInt(request.getParameter("txtIdMarca"));
            String nombre = request.getParameter("txtNombre");

            MarcaDTO marcaEditada = new MarcaDTO(idMarca, nombre);

            if (control.editar(marcaEditada)) {
                response.sendRedirect(request.getContextPath() + "/SrvMarcaConsultar");
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvMarcaConsultar?error=editar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvMarcaConsultar?error=editar");
        }
    }
}