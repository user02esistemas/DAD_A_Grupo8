package Util;

import java.security.SecureRandom;
import java.security.spec.KeySpec;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class HashUtil {

    private static final int ITERACIONES = 65536;
    private static final int LONGITUD_CLAVE = 256;

    public static String generarHash(String contrasenia) throws Exception {
        byte[] salt = new byte[16];
        SecureRandom random = new SecureRandom();
        random.nextBytes(salt);

        KeySpec spec = new PBEKeySpec(
                contrasenia.toCharArray(),
                salt,
                ITERACIONES,
                LONGITUD_CLAVE
        );

        SecretKeyFactory factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");
        byte[] hash = factory.generateSecret(spec).getEncoded();

        String saltBase64 = Base64.getEncoder().encodeToString(salt);
        String hashBase64 = Base64.getEncoder().encodeToString(hash);

        return ITERACIONES + ":" + saltBase64 + ":" + hashBase64;
    }

    public static boolean verificarContrasenia(String contrasenia, String hashGuardado) throws Exception {
        String[] partes = hashGuardado.split(":");

        if (partes.length != 3) {
            return false;
        }

        int iteraciones = Integer.parseInt(partes[0]);
        byte[] salt = Base64.getDecoder().decode(partes[1]);
        byte[] hashOriginal = Base64.getDecoder().decode(partes[2]);

        KeySpec spec = new PBEKeySpec(
                contrasenia.toCharArray(),
                salt,
                iteraciones,
                hashOriginal.length * 8
        );

        SecretKeyFactory factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");
        byte[] hashNuevo = factory.generateSecret(spec).getEncoded();

        if (hashNuevo.length != hashOriginal.length) {
            return false;
        }

        int resultado = 0;
        for (int i = 0; i < hashNuevo.length; i++) {
            resultado |= hashNuevo[i] ^ hashOriginal[i];
        }

        return resultado == 0;
    }

    public static boolean esHash(String texto) {
        if (texto == null) {
            return false;
        }
        return texto.split(":").length == 3;
    }
}