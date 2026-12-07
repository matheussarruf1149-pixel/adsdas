
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Pagamento;

public class PagamentoDAO {

    private final Connection conexao;

    public PagamentoDAO(Connection conexao) {
        this.conexao = conexao;
    }

    public boolean cadastrar(Pagamento pagamento) throws SQLException {

        String sql = "INSERT INTO pagamentos "
                   + "(id_pedido, metodo, valor, status, "
                   + "data_pagamento, codigo_transacao) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setInt(1, pagamento.getIdPedido());
            stmt.setString(2, pagamento.getMetodo());
            stmt.setBigDecimal(3, pagamento.getValor());
            stmt.setString(4, pagamento.getStatus());
            stmt.setTimestamp(5, pagamento.getDataPagamento());
            stmt.setString(6, pagamento.getCodigoTransacao());

            return stmt.executeUpdate() > 0;
        }
    }

    public Pagamento buscarPorId(int idPagamento) throws SQLException {

        String sql = "SELECT * FROM pagamentos WHERE id_pagamento = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setInt(1, idPagamento);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarPagamento(rs);
                }
            }
        }

        return null;
    }

    public Pagamento buscarPorPedido(int idPedido) throws SQLException {

        String sql = "SELECT * FROM pagamentos WHERE id_pedido = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setInt(1, idPedido);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarPagamento(rs);
                }
            }
        }

        return null;
    }

    public List<Pagamento> listarTodos() throws SQLException {

        List<Pagamento> pagamentos = new ArrayList<>();

        String sql = "SELECT * FROM pagamentos "
                   + "ORDER BY data_pagamento DESC";

        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                pagamentos.add(montarPagamento(rs));
            }
        }

        return pagamentos;
    }

    public boolean atualizarStatus(int idPagamento, String status)
            throws SQLException {

        String sql = "UPDATE pagamentos SET status = ?, "
                   + "data_pagamento = CASE "
                   + "WHEN ? = 'APROVADO' THEN CURRENT_TIMESTAMP "
                   + "ELSE data_pagamento END "
                   + "WHERE id_pagamento = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setString(1, status);
            stmt.setString(2, status);
            stmt.setInt(3, idPagamento);

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean excluir(int idPagamento) throws SQLException {

        String sql = "DELETE FROM pagamentos WHERE id_pagamento = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setInt(1, idPagamento);

            return stmt.executeUpdate() > 0;
        }
    }

    private Pagamento montarPagamento(ResultSet rs) throws SQLException {

        Pagamento pagamento = new Pagamento();

        pagamento.setIdPagamento(rs.getInt("id_pagamento"));
        pagamento.setIdPedido(rs.getInt("id_pedido"));
        pagamento.setMetodo(rs.getString("metodo"));
        pagamento.setValor(rs.getBigDecimal("valor"));
        pagamento.setStatus(rs.getString("status"));
        pagamento.setDataPagamento(rs.getTimestamp("data_pagamento"));
        pagamento.setCodigoTransacao(rs.getString("codigo_transacao"));

        return pagamento;
    }
}
