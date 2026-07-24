package Util;

import java.sql.Date;
import java.sql.Timestamp;
import java.text.Normalizer;
import java.util.Calendar;

public final class DeliveryHorarioHelper {

    public static final double DISTANCIA_MAXIMA_MANANA_KM = 5.00;
    public static final double DISTANCIA_MAXIMA_TARDE_KM = 8.00;
    public static final int CIERRE_MANANA_HORA = 9;
    public static final int CIERRE_TARDE_HORA = 14;
    public static final int CIERRE_NOCHE_HORA = 18;

    private DeliveryHorarioHelper() {
    }

    public static Date obtenerFechaMinimaEntrega() {
        Calendar calendar = Calendar.getInstance();
        limpiarHora(calendar);
        return new Date(calendar.getTimeInMillis());
    }

    public static Date obtenerFechaMaximaEntrega(int diasMaxEntrega) {
        Calendar calendar = Calendar.getInstance();
        limpiarHora(calendar);
        calendar.add(Calendar.DAY_OF_MONTH, Math.max(0, diasMaxEntrega));
        return new Date(calendar.getTimeInMillis());
    }

    public static String validarProgramacion(Date fechaEntrega, String franjaHoraria, double distanciaKm, int diasMaxEntrega) {
        if (fechaEntrega == null) {
            return "Selecciona la fecha de entrega.";
        }

        int ordenFranja = ordenFranja(franjaHoraria);

        if (ordenFranja == 0) {
            return "Selecciona una franja horaria valida.";
        }

        Date fechaMinima = obtenerFechaMinimaEntrega();
        Date fechaMaxima = obtenerFechaMaximaEntrega(diasMaxEntrega);

        if (fechaEntrega.before(fechaMinima) || fechaEntrega.after(fechaMaxima)) {
            return "La fecha de entrega debe estar entre " + fechaMinima + " y " + fechaMaxima + ".";
        }

        int franjaMinimaPorDistancia = franjaMinimaPorDistancia(distanciaKm);

        if (ordenFranja < franjaMinimaPorDistancia) {
            return "Por la distancia de entrega, selecciona una franja mas amplia: "
                    + nombreFranja(franjaMinimaPorDistancia) + " o posterior.";
        }

        if (fechaEntrega.equals(fechaMinima)) {
            Calendar ahora = Calendar.getInstance();
            int horaActual = ahora.get(Calendar.HOUR_OF_DAY);

            if (horaActual >= horaCierreFranja(ordenFranja)) {
                return "Por la hora actual, ya no se puede programar delivery para "
                        + nombreFranja(ordenFranja) + " hoy. Elige una franja posterior o una fecha siguiente.";
            }
        }

        return null;
    }

    public static Timestamp fechaProgramadaComoTimestamp(Date fechaProgramada, String franjaHoraria) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(fechaProgramada);
        calendar.set(Calendar.HOUR_OF_DAY, horaEstimadaFranja(ordenFranja(franjaHoraria)));
        calendar.set(Calendar.MINUTE, 0);
        calendar.set(Calendar.SECOND, 0);
        calendar.set(Calendar.MILLISECOND, 0);
        return new Timestamp(calendar.getTimeInMillis());
    }

    private static void limpiarHora(Calendar calendar) {
        calendar.set(Calendar.HOUR_OF_DAY, 0);
        calendar.set(Calendar.MINUTE, 0);
        calendar.set(Calendar.SECOND, 0);
        calendar.set(Calendar.MILLISECOND, 0);
    }

    private static int franjaMinimaPorDistancia(double distanciaKm) {
        if (distanciaKm > DISTANCIA_MAXIMA_TARDE_KM) {
            return 3;
        }

        if (distanciaKm > DISTANCIA_MAXIMA_MANANA_KM) {
            return 2;
        }

        return 1;
    }

    private static int ordenFranja(String franjaHoraria) {
        if (franjaHoraria == null) {
            return 0;
        }

        String texto = Normalizer.normalize(franjaHoraria.trim().toLowerCase(), Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "");

        if (texto.startsWith("ma")) {
            return 1;
        }

        if (texto.startsWith("tar")) {
            return 2;
        }

        if (texto.startsWith("noc")) {
            return 3;
        }

        return 0;
    }

    private static int horaCierreFranja(int ordenFranja) {
        switch (ordenFranja) {
            case 1:
                return CIERRE_MANANA_HORA;
            case 2:
                return CIERRE_TARDE_HORA;
            case 3:
                return CIERRE_NOCHE_HORA;
            default:
                return 0;
        }
    }

    private static int horaEstimadaFranja(int ordenFranja) {
        switch (ordenFranja) {
            case 1:
                return 11;
            case 2:
                return 16;
            case 3:
                return 20;
            default:
                return 12;
        }
    }

    private static String nombreFranja(int ordenFranja) {
        switch (ordenFranja) {
            case 1:
                return "Manana";
            case 2:
                return "Tarde";
            case 3:
                return "Noche";
            default:
                return "la franja seleccionada";
        }
    }
}
