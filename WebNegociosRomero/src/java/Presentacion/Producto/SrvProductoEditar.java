package Presentacion.Producto;

import Control.MarcaControl;
import Control.ProductoControl;
import Control.UnidadMedidaControl;
import DTO.ProductoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SrvProductoEditar", urlPatterns = {"/SrvProductoEditar"})
public class SrvProductoEditar extends HttpServlet {

    private final ProductoControl controlProducto = new ProductoControl();
    private final MarcaControl controlMarca = new MarcaControl();
    private final UnidadMedidaControl controlUnidad = new UnidadMedidaControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            ProductoDTO producto = controlProducto.buscar(id);

            if (producto != null) {
                request.setAttribute("producto", producto);
                request.setAttribute("listaMarcas", controlMarca.listar(""));
                request.setAttribute("listaUnidades", controlUnidad.listar(""));

                request.getRequestDispatcher("/jsp/Producto/editar.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/SrvProductoConsultar");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SrvProductoConsultar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            int idProducto = Integer.parseInt(request.getParameter("txtIdProducto"));
            String codigo = request.getParameter("txtCodigo");
            String nombre = request.getParameter("txtNombre");
            String descripcion = request.getParameter("txtDescripcion");
            double precioVenta = Double.parseDouble(request.getParameter("txtPrecioVenta"));
            double precioCompra = Double.parseDouble(request.getParameter("txtPrecioCompra"));
            boolean activo = request.getParameter("chkActivo") != null;

            int idCategoria = Integer.parseInt(request.getParameter("cboCategoria"));
            int idMarca = Integer.parseInt(request.getParameter("cboMarca"));
            int idUnidad = Integer.parseInt(request.getParameter("cboUnidad"));

            ProductoDTO productoEditado = new ProductoDTO(
                    idProducto,
                    codigo,
                    nombre,
                    descripcion,
                    precioVenta,
                    precioCompra,
                    activo,
                    idCategoria,
                    idMarca,
                    idUnidad
            );

            if (controlProducto.editar(productoEditado)) {
                response.sendRedirect(request.getContextPath() + "/SrvProductoConsultar");
            } else {
                request.setAttribute("producto", productoEditado);
                request.setAttribute("error", "No se pudieron actualizar los cambios.");
                request.setAttribute("listaMarcas", controlMarca.listar(""));
                request.setAttribute("listaUnidades", controlUnidad.listar(""));
                request.getRequestDispatcher("/jsp/Producto/editar.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error procesando edición: " + e.getMessage());

            try {
                request.setAttribute("listaMarcas", controlMarca.listar(""));
                request.setAttribute("listaUnidades", controlUnidad.listar(""));
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            request.getRequestDispatcher("/jsp/Producto/editar.jsp").forward(request, response);
        }
    }
}