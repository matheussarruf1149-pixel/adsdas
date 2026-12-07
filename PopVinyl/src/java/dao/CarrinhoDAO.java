
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import model.Carrinho;

public class CarrinhoDAO {

    private final Connection conexao;

    public CarrinhoDAO(Connection conexao) {
        this.conexao = conexao;
    }

    public boolean cadastrar(Carrinho carrinho) throws SQLException {
        String sql = "INSERT INTO carrinhos (id_cliente) VALUES (?)";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, carrinho.getIdCliente());

            return stmt.executeUpdate() > 0;
        }
    }

    public Carrinho buscarPorId(int idCarrinho) throws SQLException {
        String sql = "SELECT * FROM carrinhos WHERE id_carrinho = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idCarrinho);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarCarrinho(rs);
                }
            }
        }

        return null;
    }

    public Carrinho buscarPorCliente(int idCliente) throws SQLException {
        String sql = "SELECT * FROM carrinhos WHERE id_cliente = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idCliente);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarCarrinho(rs);
                }
            }
        }

        return null;
    }

    public boolean atualizar(Carrinho carrinho) throws SQLException {
        String sql = "UPDATE carrinhos SET id_cliente = ? "
                   + "WHERE id_carrinho = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, carrinho.getIdCliente());
            stmt.setInt(2, carrinho.getIdCarrinho());

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean excluir(int idCarrinho) throws SQLException {
        String sql = "DELETE FROM carrinhos WHERE id_carrinho = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idCarrinho);

            return stmt.executeUpdate() > 0;
        }
    }

    private Carrinho montarCarrinho(ResultSet rs) throws SQLException {
        Carrinho carrinho = new Carrinho();

        carrinho.setIdCarrinho(rs.getInt("id_carrinho"));
        carrinho.setIdCliente(rs.getInt("id_cliente"));
        carrinho.setAtualizadoEm(rs.getTimestamp("atualizado_em"));

        return carrinho;
    }
}
