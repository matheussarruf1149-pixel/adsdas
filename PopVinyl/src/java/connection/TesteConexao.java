
package connection;

import java.sql.Connection;
import java.sql.SQLException;

public class TesteConexao {

    public static void main(String[] args) {

        try (Connection conexao = Conexao.conectar()) {

            if (conexao != null && conexao.isValid(5)) {
                System.out.println("Conexão com o banco POP VINYL realizada com sucesso!");
            } else {
                System.out.println("Não foi possível estabelecer a conexão.");
            }

        } catch (SQLException e) {
            System.out.println("Erro ao conectar ao banco de dados:");
            e.printStackTrace();
        }
    }
}
