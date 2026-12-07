package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Produto;

public class ProdutoDAO {

    private final Connection conexao;

    public ProdutoDAO(Connection conexao) {
        this.conexao = conexao;
    }

    public boolean cadastrar(Produto produto) throws SQLException {
        String sql = "INSERT INTO produtos "
                   + "(id_album, codigo, edicao, cor_vinil, preco, estoque, imagem, ativo) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, produto.getIdAlbum());
            stmt.setString(2, produto.getCodigo());
            stmt.setString(3, produto.getEdicao());
            stmt.setString(4, produto.getCorVinil());
            stmt.setBigDecimal(5, produto.getPreco());
            stmt.setInt(6, produto.getEstoque());
            stmt.setString(7, produto.getImagem());
            stmt.setBoolean(8, produto.isAtivo());

            return stmt.executeUpdate() > 0;
        }
    }

    public Produto buscarPorId(int idProduto) throws SQLException {
        String sql = "SELECT * FROM produtos WHERE id_produto = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idProduto);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarProduto(rs);
                }
            }
        }

        return null;
    }

    public Produto buscarPorCodigo(String codigo) throws SQLException {
        String sql = "SELECT * FROM produtos WHERE codigo = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, codigo);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return montarProduto(rs);
                }
            }
        }

        return null;
    }

    public List<Produto> listarTodos() throws SQLException {
        List<Produto> produtos = new ArrayList<>();
        String sql = "SELECT * FROM produtos ORDER BY id_produto DESC";

        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                produtos.add(montarProduto(rs));
            }
        }

        return produtos;
    }

    public List<Produto> listarAtivos() throws SQLException {
        List<Produto> produtos = new ArrayList<>();
        String sql = "SELECT * FROM produtos WHERE ativo = TRUE "
                   + "ORDER BY id_produto DESC";

        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                produtos.add(montarProduto(rs));
            }
        }

        return produtos;
    }

    public List<Produto> listarPorAlbum(int idAlbum) throws SQLException {
        List<Produto> produtos = new ArrayList<>();
        String sql = "SELECT * FROM produtos WHERE id_album = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idAlbum);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    produtos.add(montarProduto(rs));
                }
            }
        }

        return produtos;
    }

    public boolean atualizar(Produto produto) throws SQLException {
        String sql = "UPDATE produtos SET id_album = ?, codigo = ?, "
                   + "edicao = ?, cor_vinil = ?, preco = ?, estoque = ?, "
                   + "imagem = ?, ativo = ? WHERE id_produto = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, produto.getIdAlbum());
            stmt.setString(2, produto.getCodigo());
            stmt.setString(3, produto.getEdicao());
            stmt.setString(4, produto.getCorVinil());
            stmt.setBigDecimal(5, produto.getPreco());
            stmt.setInt(6, produto.getEstoque());
            stmt.setString(7, produto.getImagem());
            stmt.setBoolean(8, produto.isAtivo());
            stmt.setInt(9, produto.getIdProduto());

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean atualizarEstoque(int idProduto, int quantidade)
            throws SQLException {

        String sql = "UPDATE produtos SET estoque = estoque - ? "
                   + "WHERE id_produto = ? AND estoque >= ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, quantidade);
            stmt.setInt(2, idProduto);
            stmt.setInt(3, quantidade);

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean excluir(int idProduto) throws SQLException {
        String sql = "DELETE FROM produtos WHERE id_produto = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, idProduto);
            return stmt.executeUpdate() > 0;
        }
    }

    private Produto montarProduto(ResultSet rs) throws SQLException {
        Produto produto = new Produto();

        produto.setIdProduto(rs.getInt("id_produto"));
        produto.setIdAlbum(rs.getInt("id_album"));
        produto.setCodigo(rs.getString("codigo"));
        produto.setEdicao(rs.getString("edicao"));
        produto.setCorVinil(rs.getString("cor_vinil"));
        produto.setPreco(rs.getBigDecimal("preco"));
        produto.setEstoque(rs.getInt("estoque"));
        produto.setImagem(rs.getString("imagem"));
        produto.setAtivo(rs.getBoolean("ativo"));
        produto.setCriadoEm(rs.getTimestamp("criado_em"));

        return produto;
    }
}