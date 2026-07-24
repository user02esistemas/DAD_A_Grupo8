package Util;

import Control.AuditoriaControl;
import DTO.AuditoriaDTO;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.sql.Timestamp;

public class AuditoriaHelper {

    public static void registrar(HttpServletRequest request, String accion, String tablaAfectada) {

        try {
            AuditoriaControl control = new AuditoriaControl();

            HttpSession session = request.getSession(false);

            String usuario = "SIN SESIÓN";

            if (session != null && session.getAttribute("usuario") != null) {
                usuario = session.getAttribute("usuario").toString();
            }

            String ip = request.getHeader("X-Forwarded-For");

            if (ip == null || ip.trim().isEmpty()) {
                ip = request.getRemoteAddr();
            }

            AuditoriaDTO auditoria = new AuditoriaDTO(
                    0,
                    usuario,
                    accion,
                    tablaAfectada,
                    new Timestamp(System.currentTimeMillis()),
                    ip
            );

            control.insertar(auditoria);

        } catch (Exception e) {
            System.out.println("No se pudo registrar auditoría: " + e.getMessage());
        }
    }
}