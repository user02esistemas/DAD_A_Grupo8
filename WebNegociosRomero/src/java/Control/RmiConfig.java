package Control;

import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;

public final class RmiConfig {

    private static final String DEFAULT_SERVER_ADDRESS = "192.168.18.125";
    private static final int DEFAULT_SERVER_PORT = 3239;

    public static final String SERVER_ADDRESS = obtenerAddress();
    public static final int SERVER_PORT = obtenerPort();

    private RmiConfig() {
    }

    public static Registry getRegistry() throws Exception {
        return LocateRegistry.getRegistry(SERVER_ADDRESS, SERVER_PORT);
    }

    private static String obtenerAddress() {
        String address = System.getProperty("rmi.server.address");

        if (address == null || address.trim().isEmpty()) {
            address = System.getenv("RMI_SERVER_ADDRESS");
        }

        if (address == null || address.trim().isEmpty()) {
            address = DEFAULT_SERVER_ADDRESS;
        }

        return address.trim();
    }

    private static int obtenerPort() {
        String port = System.getProperty("rmi.server.port");

        if (port == null || port.trim().isEmpty()) {
            port = System.getenv("RMI_SERVER_PORT");
        }

        if (port == null || port.trim().isEmpty()) {
            return DEFAULT_SERVER_PORT;
        }

        try {
            return Integer.parseInt(port.trim());
        } catch (NumberFormatException e) {
            return DEFAULT_SERVER_PORT;
        }
    }
}
