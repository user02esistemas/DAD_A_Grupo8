package Presentacion.Seguridad;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(filterName = "FiltroSesion", urlPatterns = {"/*"})
public class FiltroSesion implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String context = req.getContextPath();
        String path = req.getServletPath();

        boolean recursoPublico =
                path.equals("/jsp/Seguridad/login.jsp") ||
                path.equals("/jsp/Cliente/registroPublico.jsp") ||
                path.equals("/SrvLogin") ||
                path.equals("/SrvClienteRegistroPublico") ||
                path.equals("/index.jsp") ||
                path.equals("/") ||
                path.equals("") ||
                path.startsWith("/css/") ||
                path.startsWith("/js/") ||
                path.startsWith("/images/") ||
                path.startsWith("/assets/") ||
                path.endsWith("favicon.ico");

        HttpSession session = req.getSession(false);
        boolean logueado = session != null && session.getAttribute("usuario") != null;

        if (recursoPublico) {
            chain.doFilter(request, response);
            return;
        }

        if (!logueado) {
            res.sendRedirect(context + "/jsp/Seguridad/login.jsp?sesion=expirada");
            return;
        }

        int idRol = 0;

        try {
            Object rolObj = session.getAttribute("idRol");

            if (rolObj != null) {
                idRol = Integer.parseInt(rolObj.toString());
            }

        } catch (Exception e) {
            idRol = 0;
        }

        if (tienePermiso(path, idRol)) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(context + "/SrvDashboard?permiso=denegado");
        }
    }

    private boolean tienePermiso(String path, int idRol) {

        String p = path.toLowerCase();

        // Permitido para cualquier usuario logueado.
        if (p.contains("dashboard") || p.contains("srvlogout")) {
            return true;
        }

        // 1 = Administrador: controla toda la bodega.
        if (idRol == 1) {
            return true;
        }

        // 2 = Cajero: atencion, ventas, pagos de venta y consulta operativa.
        if (idRol == 2) {
            return p.contains("srvclienteconsultar")
                    || p.contains("srvclienteregistrar")
                    || p.contains("srvclienteeditar")
                    || p.contains("srvproductoconsultar")
                    || p.contains("srvventaconsultar")
                    || p.contains("srvventaregistrar")
                    || p.contains("srvventadetalle")
                    || p.contains("srvventavoucher")
                    || p.contains("srvpedidoverporventa");
        }

        // 3 = Repartidor: solo seguimiento de pedidos y notificaciones.
        if (idRol == 3) {
            return p.contains("srvpedidoconsultar")
                    || p.contains("srvpedidocambiarestado")
                    || p.contains("srvpedidoverporventa")
                    || p.contains("srvnotificacionconsultar");
        }

        // 4 = Cliente: consulta su perfil, compras y pedidos.
        if (idRol == 4) {
            return p.contains("srvclienteperfil")
                    || p.contains("srvclientecomprar")
                    || p.contains("srvclientemiscompras")
                    || p.contains("srvclientemispedidos")
                    || p.contains("srvventadetalle")
                    || p.contains("srvventavoucher")
                    || p.contains("srvpedidoverporventa");
        }

        return false;
    }

    @Override
    public void destroy() {
    }
}
