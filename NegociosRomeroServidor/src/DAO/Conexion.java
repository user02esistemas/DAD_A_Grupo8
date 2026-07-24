package DAO;

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.ArrayDeque;
import java.util.Deque;

public class Conexion {

    private static final String URL = "jdbc:sqlserver://localhost\\SQLEXPRESS02;databaseName=bd_NegociosRomero;encrypt=true;trustServerCertificate=true;";
    private static final String DRIVER = "com.microsoft.sqlserver.jdbc.SQLServerDriver";
    private static final String USR = "sa";
    private static final String PWD = "dba";
    private static final int MAX_POOL_SIZE = 10;

    private static Conexion instancia;

    private final Deque<Connection> conexionesDisponibles;
    private int conexionesCreadas;

    private Conexion() {
        this.conexionesDisponibles = new ArrayDeque<>();
        this.conexionesCreadas = 0;
        cargarDriver();
    }

    public Connection conectar() throws SQLException {
        synchronized (this) {
            while (conexionesDisponibles.isEmpty() && conexionesCreadas >= MAX_POOL_SIZE) {
                try {
                    wait();
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    throw new SQLException("Interrumpido esperando una conexion disponible.", e);
                }
            }

            Connection conexionReal = obtenerConexionReal();
            return crearConexionDelPool(conexionReal);
        }
    }

    public void desconectar() {
        // Las conexiones se devuelven al pool cuando se ejecuta Connection.close().
        // Este metodo se conserva para mantener compatibilidad con los DAO existentes.
    }

    public synchronized static Conexion getInstancia() {
        if (instancia == null) {
            instancia = new Conexion();
            System.out.println("Pool de conexiones creado.");
        }
        return instancia;
    }

    private void cargarDriver() {
        try {
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("Driver JDBC no encontrado: " + e.getMessage(), e);
        }
    }

    private Connection obtenerConexionReal() throws SQLException {
        while (!conexionesDisponibles.isEmpty()) {
            Connection conn = conexionesDisponibles.removeFirst();
            if (!conn.isClosed() && conn.isValid(2)) {
                return conn;
            }
            conexionesCreadas--;
        }

        conexionesCreadas++;
        try {
            return DriverManager.getConnection(URL, USR, PWD);
        } catch (SQLException e) {
            conexionesCreadas--;
            notifyAll();
            System.err.println("Error de conexion a la BD -> " + e.getMessage());
            throw e;
        }
    }

    private Connection crearConexionDelPool(Connection conexionReal) {
        InvocationHandler handler = new ConexionPoolHandler(this, conexionReal);
        return (Connection) Proxy.newProxyInstance(
                Connection.class.getClassLoader(),
                new Class[]{Connection.class},
                handler
        );
    }

    private synchronized void liberar(Connection conexionReal) throws SQLException {
        if (conexionReal == null || conexionReal.isClosed()) {
            conexionesCreadas--;
        } else {
            limpiarEstado(conexionReal);
            conexionesDisponibles.addLast(conexionReal);
        }
        notifyAll();
    }

    private void limpiarEstado(Connection conn) throws SQLException {
        if (!conn.getAutoCommit()) {
            conn.rollback();
            conn.setAutoCommit(true);
        }
        conn.clearWarnings();
    }

    private static class ConexionPoolHandler implements InvocationHandler {

        private final Conexion pool;
        private final Connection conexionReal;
        private boolean cerrada;

        ConexionPoolHandler(Conexion pool, Connection conexionReal) {
            this.pool = pool;
            this.conexionReal = conexionReal;
            this.cerrada = false;
        }

        @Override
        public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
            String nombreMetodo = method.getName();

            if ("close".equals(nombreMetodo)) {
                if (!cerrada) {
                    cerrada = true;
                    pool.liberar(conexionReal);
                }
                return null;
            }

            if ("isClosed".equals(nombreMetodo)) {
                return cerrada || conexionReal.isClosed();
            }

            if (cerrada) {
                throw new SQLException("La conexion ya fue cerrada y devuelta al pool.");
            }

            try {
                return method.invoke(conexionReal, args);
            } catch (InvocationTargetException e) {
                throw e.getCause();
            }
        }
    }
}
