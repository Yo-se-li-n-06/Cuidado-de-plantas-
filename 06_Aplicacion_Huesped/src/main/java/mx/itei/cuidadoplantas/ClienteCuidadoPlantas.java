package mx.itei.cuidadoplantas;

import java.math.BigDecimal;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;

public class ClienteCuidadoPlantas {
    private static final String DEFAULT_URL =
            "jdbc:mysql://localhost:3306/cuidado_plantas?serverTimezone=UTC";

    public static void main(String[] args) {
        if (args.length < 3) {
            System.err.println("Uso: java ... <idPlanta> <idTipoCuidado> <idUsuario> [cantidad] [nota]");
            return;
        }
        int idPlanta = Integer.parseInt(args[0]);
        int idTipo = Integer.parseInt(args[1]);
        int idUsuario = Integer.parseInt(args[2]);
        BigDecimal cantidad = args.length >= 4 ? new BigDecimal(args[3]) : null;
        String nota = args.length >= 5 ? args[4] : "Registro desde cliente JDBC";

        String url = System.getenv().getOrDefault("DB_URL", DEFAULT_URL);
        String user = System.getenv("DB_USER");
        String password = System.getenv("DB_PASSWORD");
        if (user == null || password == null) {
            System.err.println("Define DB_USER y DB_PASSWORD como variables de entorno; no los escribas en el código.");
            return;
        }

        try (Connection connection = DriverManager.getConnection(url, user, password)) {
            consultarHistorial(connection, idPlanta);
            registrarCuidado(connection, idPlanta, idTipo, idUsuario, cantidad, nota);
        } catch (SQLException ex) {
            System.err.println("Error JDBC: " + ex.getMessage());
        } catch (NumberFormatException ex) {
            System.err.println("Los IDs y la cantidad deben ser valores numéricos.");
        }
    }

    private static void consultarHistorial(Connection connection, int idPlanta) throws SQLException {
        String sql = "SELECT fecha_cuidado,tipo_cuidado,cantidad,unidad,nota "
                   + "FROM vw_ultimos_cuidados WHERE id_planta=? ORDER BY fecha_cuidado DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, idPlanta);
            try (ResultSet rs = ps.executeQuery()) {
                System.out.println("Historial reciente de planta " + idPlanta + ":");
                while (rs.next()) {
                    System.out.printf("%s | %s | %s %s | %s%n",
                            rs.getTimestamp("fecha_cuidado"), rs.getString("tipo_cuidado"),
                            rs.getBigDecimal("cantidad"), rs.getString("unidad"), rs.getString("nota"));
                }
            }
        }
    }

    private static void registrarCuidado(Connection connection, int idPlanta, int idTipo,
                                         int idUsuario, BigDecimal cantidad, String nota) throws SQLException {
        String call = "{CALL sp_registrar_cuidado(?,?,?,?,?,?)}";
        try (CallableStatement cs = connection.prepareCall(call)) {
            cs.setInt(1, idPlanta);
            cs.setInt(2, idTipo);
            cs.setInt(3, idUsuario);
            if (cantidad == null) cs.setNull(4, Types.DECIMAL); else cs.setBigDecimal(4, cantidad);
            cs.setString(5, nota);
            cs.registerOutParameter(6, Types.VARCHAR);
            cs.execute();
            System.out.println("Respuesta del SGBD: " + cs.getString(6));
        }
    }
}
