package Presentacion.Compra;

import Control.CompraControl;
import Control.DetalleCompraControl;
import DTO.CompraDTO;
import DTO.DetalleCompraDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SrvDetalleCompraAgregar", urlPatterns = {"/SrvDetalleCompraAgregar"})
public class SrvDetalleCompraAgregar extends HttpServlet {

    CompraControl COMPRA_CONTROL = new CompraControl();
    DetalleCompraControl DETALLE_CONTROL = new DetalleCompraControl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idCompraParam = request.getParameter("idCompra");
        if (idCompraParam == null || idCompraParam.isEmpty()) {
            response.sendRedirect("SrvCompraConsultar");
            return;
        }

        int idCompra = Integer.parseInt(idCompraParam);
        CompraDTO compra = null;
        List<DetalleCompraDTO> listaDetalles = new ArrayList<>();

        try {
            compra = COMPRA_CONTROL.buscar(idCompra);
            listaDetalles = DETALLE_CONTROL.listar(idCompra);
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("compra", compra);
        request.setAttribute("listaDetalles", listaDetalles);
        request.setAttribute("idCompra", idCompra);

        request.getRequestDispatcher("/jsp/Compra/detalleCompra.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int idCompra = Integer.parseInt(request.getParameter("txtIdCompra"));
        int idProducto = Integer.parseInt(request.getParameter("txtIdProducto"));
        int cantidad = Integer.parseInt(request.getParameter("txtCantidad"));
        double precio = Double.parseDouble(request.getParameter("txtPrecio"));
        double subtotal = Double.parseDouble(request.getParameter("txtSubtotal"));
        String fechaVecStr = request.getParameter("txtVencimiento");
        
        Date fechaVencimiento = Date.valueOf(fechaVecStr);

        DetalleCompraDTO obj = new DetalleCompraDTO();
        obj.setCantidad(cantidad);
        obj.setPrecioCosto(precio);
        obj.setFechaVencimiento(fechaVencimiento);
        obj.setSubtotal(subtotal);
        obj.setIdProducto(idProducto);
        obj.setIdCompra(idCompra);

        try {
            DETALLE_CONTROL.insertar(obj);
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("SrvDetalleCompraAgregar?idCompra=" + idCompra);
    }
}