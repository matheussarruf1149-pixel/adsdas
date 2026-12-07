package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.Pedido;

public class PedidoDAO {

    private final Connection conexao;

    public PedidoDAO(Connection conexao) {
        this.conexao = conexao;
    }

    public int cadastrar(Pedido pedido) throws SQLException {
        String sql = "INSERT INTO pedidos "
                   + "(id_cliente, valor_total, status, endereco_entrega) "
                   + "VALUES (?, ?, ?, ?)";

        try (PreparedStatement stmt = conexao.prepareStatement(
                sql, Statement.RETURN_GENERATED_KEYS)) {

            stmt.setInt(1, pedido.getIdCliente());
            stmt.setBigDecimal(2, pedido.getValorTotal());
            stmt.setString(3, pedido.getStatus());
            stmt.setString(4, pedido.getEnderecoEntrega());

            stmt.executeUpdate();

            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }

        throw new SQLException("Não foi possível recuperar o ID do pedido.");
    }

    public Pedido buscarPorId(int idPedido) throws SQLException {
        String sql = "SELECT * FROM pedidos WHERE id_pedido = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idPedido);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarPedido(rs);
                }
            }
        }

        return null;
    }

    public List<Pedido> listarPorCliente(int idCliente) throws SQLException {
        List<Pedido> pedidos = new ArrayList<>();

        String sql = "SELECT * FROM pedidos WHERE id_cliente = ? "
                   + "ORDER BY data_pedido DESC";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idCliente);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    pedidos.add(montarPedido(rs));
                }
            }
        }

        return pedidos;
    }

    public List<Pedido> listarTodos() throws SQLException {
        List<Pedido> pedidos = new ArrayList<>();

        String sql = "SELECT * FROM pedidos ORDER BY data_pedido DESC";

        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                pedidos.add(montarPedido(rs));
            }
        }

        return pedidos;
    }

    public boolean atualizarStatus(int idPedido, String status)
            throws SQLException {

        String sql = "UPDATE pedidos SET status = ? WHERE id_pedido = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, idPedido);

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean excluir(int idPedido) throws SQLException {
        String sql = "DELETE FROM pedidos WHERE id_pedido = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idPedido);

            return stmt.executeUpdate() > 0;
        }
    }

    private Pedido montarPedido(ResultSet rs) throws SQLException {
        Pedido pedido = new Pedido();

        pedido.setIdPedido(rs.getInt("id_pedido"));
        pedido.setIdCliente(rs.getInt("id_cliente"));
        pedido.setDataPedido(rs.getTimestamp("data_pedido"));
        pedido.setValorTotal(rs.getBigDecimal("valor_total"));
        pedido.setStatus(rs.getString("status"));
        pedido.setEnderecoEntrega(rs.getString("endereco_entrega"));

        return pedido;
    }
}