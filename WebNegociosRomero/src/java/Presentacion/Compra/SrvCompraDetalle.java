package Presentacion.Compra;

import Control.CompraControl;
import Control.DetalleCompraControl;
import Control.ProductoControl;
import Control.ProveedorControl;
import Control.UsuarioControl;

import DTO.CompraDTO;
import DTO.DetalleCompraDTO;
import DTO.ProductoDTO;
import DTO.ProveedorDTO;
import DTO.UsuarioDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "SrvCompraDetalle", urlPatterns = {"/SrvCompraDetalle"})
public class SrvCompraDetalle extends HttpServlet {

    private final CompraControl controlCompra = new CompraControl();
    private final DetalleCompraControl controlDetalle = new DetalleCompraControl();
    private final ProductoControl controlProducto = new ProductoControl();
    private final ProveedorControl controlProveedor = new ProveedorControl();
    private final UsuarioControl controlUsuario = new UsuarioControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idCompraParam = request.getParameter("idCompra");

            if (idCompraParam == null || idCompraParam.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/SrvCompraConsultar");
                return;
            }

            int idCompra = Integer.parseInt(idCompraParam);

            CompraDTO compra = controlCompra.buscar(idCompra);

            if (compra == null) {
                request.setAttribute("error", "No se encontró la compra seleccionada.");
                request.getRequestDispatcher("/jsp/Compra/detalle.jsp").forward(request, response);
                return;
            }

            List<DetalleCompraDTO> listaDetalles = controlDetalle.listar(idCompra);
            List<ProductoDTO> listaProductos = controlProducto.listar("");
            List<ProveedorDTO> listaProveedores = controlProveedor.listar("");
            List<UsuarioDTO> listaUsuarios = controlUsuario.listar("");

            request.setAttribute("compra", compra);
            request.setAttribute("listaDetalles", listaDetalles);
            request.setAttribute("listaProductos", listaProductos);
            request.setAttribute("listaProveedores", listaProveedores);
            request.setAttribute("listaUsuarios", listaUsuarios);

            request.getRequestDispatcher("/jsp/Compra/detalleCompra.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("error", "Error al cargar detalle de compra: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Compra/detalleCompra.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}