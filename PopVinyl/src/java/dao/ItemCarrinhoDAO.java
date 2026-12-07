
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ItemCarrinho;

public class ItemCarrinhoDAO {

    private final Connection conexao;

    public ItemCarrinhoDAO(Connection conexao) {
        this.conexao = conexao;
    }

    public boolean cadastrar(ItemCarrinho item) throws SQLException {
        String sql = "INSERT INTO itens_carrinho "
                   + "(id_carrinho, id_produto, quantidade) "
                   + "VALUES (?, ?, ?)";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, item.getIdCarrinho());
            stmt.setInt(2, item.getIdProduto());
            stmt.setInt(3, item.getQuantidade());

            return stmt.executeUpdate() > 0;
        }
    }

    public ItemCarrinho buscarPorId(int idItemCarrinho) throws SQLException {
        String sql = "SELECT * FROM itens_carrinho WHERE id_item_carrinho = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idItemCarrinho);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarItem(rs);
                }
            }
        }

        return null;
    }

    public List<ItemCarrinho> listarPorCarrinho(int idCarrinho) throws SQLException {
        List<ItemCarrinho> itens = new ArrayList<>();
        String sql = "SELECT * FROM itens_carrinho WHERE id_carrinho = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idCarrinho);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    itens.add(montarItem(rs));
                }
            }
        }

        return itens;
    }

    public boolean atualizarQuantidade(int idItemCarrinho, int quantidade)
            throws SQLException {
        String sql = "UPDATE itens_carrinho SET quantidade = ? "
                   + "WHERE id_item_carrinho = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, quantidade);
            stmt.setInt(2, idItemCarrinho);

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean remover(int idItemCarrinho) throws SQLException {
        String sql = "DELETE FROM itens_carrinho WHERE id_item_carrinho = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idItemCarrinho);

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean removerTodosDoCarrinho(int idCarrinho) throws SQLException {
        String sql = "DELETE FROM itens_carrinho WHERE id_carrinho = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idCarrinho);

            return stmt.executeUpdate() >= 0;
        }
    }

    private ItemCarrinho montarItem(ResultSet rs) throws SQLException {
        ItemCarrinho item = new ItemCarrinho();

        item.setIdItemCarrinho(rs.getInt("id_item_carrinho"));
        item.setIdCarrinho(rs.getInt("id_carrinho"));
        item.setIdProduto(rs.getInt("id_produto"));
        item.setQuantidade(rs.getInt("quantidade"));

        return item;
    }
}
