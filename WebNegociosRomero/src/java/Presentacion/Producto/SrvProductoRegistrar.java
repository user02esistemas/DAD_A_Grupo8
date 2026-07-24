package Presentacion.Producto;

import Control.MarcaControl;
import Control.InventarioControl;
import Control.ProductoControl;
import Control.UnidadMedidaControl;
import DTO.InventarioDTO;
import DTO.ProductoDTO;
import Control.CategoriaControl;
import DTO.CategoriaDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvProductoRegistrar", urlPatterns = {"/SrvProductoRegistrar"})
public class SrvProductoRegistrar extends HttpServlet {

    private final ProductoControl controlProducto = new ProductoControl();
    private final MarcaControl controlMarca = new MarcaControl();
    private final UnidadMedidaControl controlUnidad = new UnidadMedidaControl();
    private final CategoriaControl controlCategoria = new CategoriaControl();
    private final InventarioControl controlInventario = new InventarioControl();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<CategoriaDTO> listaCategorias = controlCategoria.listar("");

            request.setAttribute("listaCategorias", listaCategorias);
            request.setAttribute("listaMarcas", controlMarca.listar(""));
            request.setAttribute("listaUnidades", controlUnidad.listar(""));

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar categorías, marcas o unidades: " + e.getMessage());
        }

        request.getRequestDispatcher("/jsp/Producto/registrar.jsp").forward(request, response);
    }

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    request.setCharacterEncoding("UTF-8");

    try {
        String codigo = request.getParameter("txtCodigo");
        String nombre = request.getParameter("txtNombre");
        String descripcion = request.getParameter("txtDescripcion");

        double precioVenta = Double.parseDouble(request.getParameter("txtPrecioVenta"));
        double precioCompra = Double.parseDouble(request.getParameter("txtPrecioCompra"));

        boolean activo = request.getParameter("chkActivo") != null;

        int idCategoria = Integer.parseInt(request.getParameter("cboCategoria"));
        int idMarca = Integer.parseInt(request.getParameter("cboMarca"));
        int idUnidad = Integer.parseInt(request.getParameter("cboUnidad"));

        ProductoDTO nuevoProducto = new ProductoDTO(
                0,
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

        if (controlProducto.insertar(nuevoProducto)) {
            ProductoDTO productoRegistrado = controlProducto.buscarPorCodigo(codigo);

            if (productoRegistrado != null) {
                int stockInicial = Integer.parseInt(request.getParameter("txtStockInicial"));
                int stockMinimo = Integer.parseInt(request.getParameter("txtStockMinimo"));
                String ubicacion = request.getParameter("txtUbicacion");

                if (stockInicial < 0 || stockMinimo < 0) {
                    request.setAttribute("error", "El stock inicial y minimo no pueden ser negativos.");
                    doGet(request, response);
                    return;
                }

                InventarioDTO inventario = new InventarioDTO(
                        0,
                        stockInicial,
                        stockMinimo,
                        ubicacion,
                        productoRegistrado.getIdProducto()
                );

                controlInventario.insertar(inventario);
            }

            response.sendRedirect(request.getContextPath() + "/SrvProductoConsultar");
        } else {
            request.setAttribute("error", "No se pudo registrar el producto.");
            doGet(request, response);
        }

    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Error procesando los datos: " + e.getMessage());
        doGet(request, response);
    }
}
}
