package Presentacion.Compra;

import Control.CompraControl;
import Control.ProveedorControl;
import Control.ProductoControl;

import DTO.CompraDTO;
import DTO.DetalleCompraDTO;
import DTO.ProveedorDTO;
import DTO.ProductoDTO;
import Util.AuditoriaHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SrvCompraRegistrar", urlPatterns = {"/SrvCompraRegistrar"})
public class SrvCompraRegistrar extends HttpServlet {

    private final CompraControl controlCompra = new CompraControl();
    private final ProveedorControl controlProveedor = new ProveedorControl();
    private final ProductoControl controlProducto = new ProductoControl();

    private void cargarCombos(HttpServletRequest request) throws Exception {
        List<ProveedorDTO> listaProveedores = controlProveedor.listar("");
        List<ProductoDTO> listaProductos = controlProducto.listar("");

        request.setAttribute("listaProveedores", listaProveedores);
        request.setAttribute("listaProductos", listaProductos);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            cargarCombos(request);

            request.getRequestDispatcher("/jsp/Compra/registrar.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("error", "Error al cargar formulario de compra: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Compra/registrar.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String serieComprobante = request.getParameter("txtSerie");
            String numeroComprobante = request.getParameter("txtNumero");

            int idProveedor = Integer.parseInt(request.getParameter("cboProveedor"));

            HttpSession session = request.getSession();

            Object idUsuarioObj = session.getAttribute("idUsuario");

            if (idUsuarioObj == null) {
                cargarCombos(request);
                request.setAttribute("error", "No se encontró el usuario de sesión. Vuelva a iniciar sesión.");
                request.getRequestDispatcher("/jsp/Compra/registrar.jsp").forward(request, response);
                return;
            }

            int idUsuario = Integer.parseInt(idUsuarioObj.toString());

            String[] productos = request.getParameterValues("txtIdProducto");
            String[] cantidades = request.getParameterValues("txtCantidad");
            String[] precios = request.getParameterValues("txtPrecioCosto");
            String[] vencimientos = request.getParameterValues("txtFechaVencimiento");

            if (productos == null || productos.length == 0) {
                cargarCombos(request);
                request.setAttribute("error", "Debe agregar al menos un producto a la compra.");
                request.getRequestDispatcher("/jsp/Compra/registrar.jsp").forward(request, response);
                return;
            }

            List<DetalleCompraDTO> listaDetalles = new ArrayList<>();

            double subtotalCompra = 0.00;

            for (int i = 0; i < productos.length; i++) {

                int idProducto = Integer.parseInt(productos[i]);
                int cantidad = Integer.parseInt(cantidades[i]);
                double precioCosto = Double.parseDouble(precios[i].replace(",", "."));

                if (cantidad <= 0) {
                    cargarCombos(request);
                    request.setAttribute("error", "La cantidad debe ser mayor a cero.");
                    request.getRequestDispatcher("/jsp/Compra/registrar.jsp").forward(request, response);
                    return;
                }

                if (precioCosto <= 0) {
                    cargarCombos(request);
                    request.setAttribute("error", "El precio de costo debe ser mayor a cero.");
                    request.getRequestDispatcher("/jsp/Compra/registrar.jsp").forward(request, response);
                    return;
                }

                Date fechaVencimiento = null;

                if (vencimientos != null
                        && vencimientos.length > i
                        && vencimientos[i] != null
                        && !vencimientos[i].trim().isEmpty()) {

                    fechaVencimiento = Date.valueOf(vencimientos[i]);
                }

                double subtotalDetalle = cantidad * precioCosto;
                subtotalCompra += subtotalDetalle;

                DetalleCompraDTO detalle = new DetalleCompraDTO(
                        0,
                        cantidad,
                        precioCosto,
                        fechaVencimiento,
                        subtotalDetalle,
                        idProducto,
                        0
                );

                listaDetalles.add(detalle);
            }

            double igv = subtotalCompra * 0.18;
            double total = subtotalCompra + igv;

            Timestamp fechaActual = new Timestamp(System.currentTimeMillis());

            CompraDTO nuevaCompra = new CompraDTO(
                    0,
                    serieComprobante,
                    numeroComprobante,
                    fechaActual,
                    subtotalCompra,
                    igv,
                    total,
                    idProveedor,
                    idUsuario
            );

            boolean registrado = controlCompra.registrarCompraCompleta(
                    nuevaCompra,
                    listaDetalles
            );

            if (registrado) {

                try {
                    AuditoriaHelper.registrar(
                            request,
                            "Registró una compra",
                            "Compra"
                    );
                } catch (Exception ex) {
                    ex.printStackTrace();
                }

                response.sendRedirect(request.getContextPath() + "/SrvCompraConsultar?mensaje=registrado");

            } else {
                cargarCombos(request);
                request.setAttribute("error", "No se pudo registrar la compra.");
                request.getRequestDispatcher("/jsp/Compra/registrar.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();

            try {
                cargarCombos(request);
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            request.setAttribute("error", "Error al registrar compra: " + e.getMessage());
            request.getRequestDispatcher("/jsp/Compra/registrar.jsp").forward(request, response);
        }
    }
}