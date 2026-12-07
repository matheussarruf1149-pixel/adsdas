
package connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexao {

    private static final String URL =
            "jdbc:mysql://localhost:3306/pop_vinyl"
            + "?useSSL=false"
            + "&serverTimezone=America/Sao_Paulo"
            + "&allowPublicKeyRetrieval=true";

    private static final String USUARIO = "root";
    private static final String SENHA = "ladygaga";

    public static Connection conectar() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(
                "Driver MySQL não encontrado. Verifique o mysql-connector-j.",
                e
            );
        }

        return DriverManager.getConnection(URL, USUARIO, SENHA);
    }
}
