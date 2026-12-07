
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import model.ItemPedido;

public class ItemPedidoDAO {

    private final Connection conexao;

    public ItemPedidoDAO(Connection conexao) {
        this.conexao = conexao;
    }

    public boolean cadastrar(ItemPedido item) throws SQLException {
        String sql = "INSERT INTO itens_pedido "
                   + "(id_pedido, id_produto, quantidade, preco_unitario) "
                   + "VALUES (?, ?, ?, ?)";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, item.getIdPedido());
            stmt.setInt(2, item.getIdProduto());
            stmt.setInt(3, item.getQuantidade());
            stmt.setBigDecimal(4, item.getPrecoUnitario());

            return stmt.executeUpdate() > 0;
        }
    }

    public ItemPedido buscarPorId(int idItemPedido) throws SQLException {
        String sql = "SELECT * FROM itens_pedido WHERE id_item = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idItemPedido);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarItemPedido(rs);
                }
            }
        }

        return null;
    }

    public List<ItemPedido> listarPorPedido(int idPedido)
            throws SQLException {

        List<ItemPedido> itens = new ArrayList<>();

        String sql = "SELECT * FROM itens_pedido WHERE id_pedido = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idPedido);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    itens.add(montarItemPedido(rs));
                }
            }
        }

        return itens;
    }

    public boolean atualizar(ItemPedido item) throws SQLException {
        String sql = "UPDATE itens_pedido SET "
                   + "id_produto = ?, quantidade = ?, preco_unitario = ? "
                   + "WHERE id_item = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, item.getIdProduto());
            stmt.setInt(2, item.getQuantidade());
            stmt.setBigDecimal(3, item.getPrecoUnitario());
            stmt.setInt(4, item.getIdItemPedido());

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean excluir(int idItemPedido) throws SQLException {
        String sql = "DELETE FROM itens_pedido WHERE id_item = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idItemPedido);

            return stmt.executeUpdate() > 0;
        }
    }

    private ItemPedido montarItemPedido(ResultSet rs)
            throws SQLException {

        ItemPedido item = new ItemPedido();

        item.setIdItemPedido(rs.getInt("id_item"));
        item.setIdPedido(rs.getInt("id_pedido"));
        item.setIdProduto(rs.getInt("id_produto"));
        item.setQuantidade(rs.getInt("quantidade"));

        BigDecimal preco = rs.getBigDecimal("preco_unitario");

        item.setPrecoUnitario(preco);
        item.setSubtotal(
                preco.multiply(BigDecimal.valueOf(item.getQuantidade()))
        );

        return item;
    }
}
